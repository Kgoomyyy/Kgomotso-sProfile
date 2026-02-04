using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using System.Web.UI;
using System.Web.UI.WebControls;

public class BaseTranslatablePage : Page
{
    protected string UiLang => (string)(Context?.Session?["ui_language"] ?? "en");
    protected virtual string SourceLang => "en";

    protected override void OnPreRender(EventArgs e)
    {
        // schedule async translation into the WebForms pipeline (no deadlocks)
        RegisterAsyncTask(new PageAsyncTask(TranslateAllControlsAsync));
        base.OnPreRender(e);
    }

    private async Task TranslateAllControlsAsync()
    {
        string to = UiLang;
        if (string.Equals(SourceLang, to, StringComparison.OrdinalIgnoreCase)) return;

        var setters = new List<Action<string>>();
        var bucket = new List<string>();

        void Add(string current, Action<string> setter)
        {
            if (string.IsNullOrWhiteSpace(current)) return;
            bucket.Add(current);
            setters.Add(setter);
        }

        RecurseControls(this, Add);
        if (bucket.Count == 0) return;

        using (var cts = new CancellationTokenSource(TimeSpan.FromSeconds(12)))
        {
            var translated = await Translator.TranslateBatchAsync(bucket, SourceLang, to, cts.Token).ConfigureAwait(false);
            for (int i = 0; i < translated.Count; i++)
                setters[i](translated[i]);
        }
    }

    private void RecurseControls(Control root, Action<string, Action<string>> collector)
    {
        if (root is IButtonControl btn)
            collector(btn.Text, v => btn.Text = v);
        else if (root is Label lbl)
            collector(lbl.Text, v => lbl.Text = v);
        else if (root is LinkButton lbtn)
            collector(lbtn.Text, v => lbtn.Text = v);
        else if (root is HyperLink hl)
        {
            collector(hl.Text, v => hl.Text = v);
            if (!string.IsNullOrWhiteSpace(hl.ToolTip))
                collector(hl.ToolTip, v => hl.ToolTip = v);
        }
        else if (root is Literal lit)
            collector(lit.Text, v => lit.Text = v);
        else if (root is BaseValidator val)
        {
            if (!string.IsNullOrWhiteSpace(val.ErrorMessage))
                collector(val.ErrorMessage, v => val.ErrorMessage = v);
            if (!string.IsNullOrWhiteSpace(val.Text))
                collector(val.Text, v => val.Text = v);
        }
        else if (root is ListControl list)
        {
            foreach (ListItem it in list.Items)
                collector(it.Text, v => it.Text = v);
        }
        else if (root is CheckBox cb)
            collector(cb.Text, v => cb.Text = v);
        else if (root is Image img)
        {
            if (!string.IsNullOrWhiteSpace(img.AlternateText))
                collector(img.AlternateText, v => img.AlternateText = v);
            if (!string.IsNullOrWhiteSpace(img.ToolTip))
                collector(img.ToolTip, v => img.ToolTip = v);
        }

        foreach (Control c in root.Controls)
            RecurseControls(c, collector);
    }
}