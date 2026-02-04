using System;
using System.Collections.Generic;
using System.Configuration;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading;
using System.Threading.Tasks;
using System.Web.Script.Serialization;
using System.Runtime.Caching;

    public static class Translator
{
    private static readonly string endpoint = ConfigurationManager.AppSettings["Translator:Endpoint"];
    private static readonly string region = ConfigurationManager.AppSettings["Translator:Region"];
    private static readonly string key = ConfigurationManager.AppSettings["Translator:Key"];

    private static readonly MemoryCache cache = MemoryCache.Default;
    private static readonly TimeSpan CacheTTL = TimeSpan.FromDays(14);

    // Reuse HttpClient
    private static readonly HttpClient http = new HttpClient
    {
        Timeout = TimeSpan.FromSeconds(10)
    };

    static Translator()
    {
        http.DefaultRequestHeaders.Add("Ocp-Apim-Subscription-Key", key);
        http.DefaultRequestHeaders.Add("Ocp-Apim-Subscription-Region", region);
        http.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
    }

    private static string CacheKey(string from, string to, string text)
        => $"tr:{from}:{to}:{text}";

    public static async Task<IList<string>> TranslateBatchAsync(IList<string> inputs, string from, string to, CancellationToken ct = default(CancellationToken))
    {
        if (string.Equals(from, to, StringComparison.OrdinalIgnoreCase))
            return new List<string>(inputs);

        var results = new string[inputs.Count];
        var toTranslate = new List<Tuple<int, string>>();

        for (int i = 0; i < inputs.Count; i++)
        {
            var text = inputs[i] ?? string.Empty;
            var ck = CacheKey(from, to, text);
            if (cache.Contains(ck))
                results[i] = (string)cache.Get(ck);
            else
                toTranslate.Add(Tuple.Create(i, text));
        }

        if (toTranslate.Count == 0) return results;

        const int batchSize = 100;
        var serializer = new JavaScriptSerializer();

        for (int start = 0; start < toTranslate.Count; start += batchSize)
        {
            ct.ThrowIfCancellationRequested();

            int count = Math.Min(batchSize, toTranslate.Count - start);
            var slice = toTranslate.GetRange(start, count);

            var url = $"{endpoint}/translate?api-version=3.0&from={from}&to={to}";
            var body = new List<object>(slice.Count);
            foreach (var item in slice) body.Add(new { Text = item.Item2 });

            var json = serializer.Serialize(body);
            using (var content = new StringContent(json))
            {
                content.Headers.ContentType = new MediaTypeHeaderValue("application/json");
                using (var resp = await http.PostAsync(url, content, ct).ConfigureAwait(false))
                {
                    resp.EnsureSuccessStatusCode();

                    var payload = await resp.Content.ReadAsStringAsync().ConfigureAwait(false);
                    dynamic arr = serializer.DeserializeObject(payload);

                    for (int k = 0; k < slice.Count; k++)
                    {
                        int idx = slice[k].Item1;
                        string translated = arr[k]["translations"][0]["text"];
                        results[idx] = translated;

                        var ck = CacheKey(from, to, inputs[idx] ?? string.Empty);
                        cache.Set(ck, translated, DateTimeOffset.UtcNow.Add(CacheTTL));
                    }
                }
            }
        }
        return results;
    }

    public static async Task<string> TranslateAsync(string text, string from, string to, CancellationToken ct = default(CancellationToken))
    {
        var res = await TranslateBatchAsync(new[] { text ?? string.Empty }, from, to, ct).ConfigureAwait(false);
        return res[0];
    }
}