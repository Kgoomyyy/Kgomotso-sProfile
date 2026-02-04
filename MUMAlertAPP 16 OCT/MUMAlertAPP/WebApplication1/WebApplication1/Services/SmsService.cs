using Twilio;
using Twilio.Rest.Verify.V2.Service;
using Twilio.Exceptions;
using System;

namespace WebApplication1.Services
{
    public static class SmsService
    {
        // ⚠️ REPLACE THESE WITH YOUR ACTUAL CREDENTIALS 
        private const string AccountSid = "AC3b0fba80015de264f13073d843583410";
        private const string AuthToken = "74df8afa3d717220ba54899fd58b20c8"; // Must be your actual Auth Token!
        private const string VerifyServiceSid = "VA895d1643ab0bc98816aaf8fe169ccc70";

        /// <summary>
        /// Sends a verification code via SMS.
        /// </summary>
        public static bool StartVerification(string recipientPhoneNumber)
        {
            try
            {
                TwilioClient.Init(AccountSid, AuthToken);

                var verification = VerificationResource.Create(
                    to: recipientPhoneNumber,
                    channel: "sms", // Hardcoded to SMS
                    pathServiceSid: VerifyServiceSid
                );

                return verification.Status == "pending";
            }
            catch (ApiException ex)
            {
                System.Diagnostics.Debug.WriteLine($"Twilio API Error during StartVerification: {ex.Message}");
                return false;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"General Error during StartVerification: {ex.Message}");
                return false;
            }
        }

        /// <summary>
        /// Checks the validity of the entered code using Twilio Verify.
        /// </summary>
        public static bool CheckVerification(string recipientPhoneNumber, string code)
        {
            try
            {
                TwilioClient.Init(AccountSid, AuthToken);

                var verificationCheck = VerificationCheckResource.Create(
                    to: recipientPhoneNumber,
                    code: code,
                    pathServiceSid: VerifyServiceSid
                );

                return verificationCheck.Status == "approved";
            }
            catch (ApiException ex)
            {
                System.Diagnostics.Debug.WriteLine($"Twilio API Error during CheckVerification: {ex.Message}");
                return false;
            }
        }
    }
}