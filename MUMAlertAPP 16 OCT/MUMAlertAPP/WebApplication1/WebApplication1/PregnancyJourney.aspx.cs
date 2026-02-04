using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm22 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPregnancyJourney();
            }
        }

        private void LoadPregnancyJourney()
        {
            try
            {
                if (Session["UserID"] != null)
                {
                    int userId = Convert.ToInt32(Session["UserID"]);
                    PregnancyService service = new PregnancyService();
                    int? currentWeek = service.GetWeeksByUserId(userId);

                    if (currentWeek.HasValue)
                    {
                        int week = currentWeek.Value;
                        DisplayWeekInformation(week);
                    }
                    else
                    {
                        Response.Redirect("~/Dashboard.aspx");
                    }
                }
                else
                {
                    Response.Redirect("~/Login.aspx");
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading pregnancy journey: " + ex.Message);
                // Optionally show error to user
                Response.Redirect("~/Dashboard.aspx");
            }
        }

        private void DisplayWeekInformation(int week)
        {
            // Ensure week is within valid range
            week = Math.Max(1, Math.Min(40, week));

            lblCurrentWeek.Text = week.ToString();

            // Calculate progress percentage
            double progress = (week / 40.0) * 100;
            lblProgress.Text = $"{Math.Round(progress)}%";

            // Set trimester
            if (week <= 13)
                lblTrimester.Text = "First Trimester";
            else if (week <= 27)
                lblTrimester.Text = "Second Trimester";
            else
                lblTrimester.Text = "Third Trimester";

            // Get baby info for current week
            var babyInfo = GetBabyInfoByWeek(week);
            lblBabyEmoji.Text = babyInfo.Emoji;
            lblComparisonIcon.Text = babyInfo.ComparisonIcon;
            lblComparison.Text = babyInfo.Comparison;
            lblLength.Text = babyInfo.Length;
            lblWeight.Text = babyInfo.Weight;
            lblDevelopment.Text = babyInfo.Development;

            // Show milestone alerts
            ShowMilestoneAlert(week);

            // Load tips for current week
            LoadWeeklyTips(week);

            // Set progress bar width with proper percentage
            ClientScript.RegisterStartupScript(this.GetType(), "SetProgress",
                $@"document.addEventListener('DOMContentLoaded', function() {{
                    var progressBar = document.getElementById('progressBar');
                    if (progressBar) {{
                        progressBar.style.width = '{Math.Round(progress)}%';
                    }}
                }});", true);
        }

        private void ShowMilestoneAlert(int week)
        {
            string milestone = "";

            switch (week)
            {
                case 12:
                    milestone = "You've completed your first trimester! 🎉";
                    break;
                case 13:
                    milestone = "Welcome to the second trimester! Energy levels often improve now.";
                    break;
                case 20:
                    milestone = "You're halfway there! 🎊";
                    break;
                case 27:
                    milestone = "You've completed your second trimester!";
                    break;
                case 28:
                    milestone = "Welcome to the third trimester! The final stretch!";
                    break;
                case 37:
                    milestone = "Your baby is now full-term! 👶";
                    break;
                case 40:
                    milestone = "You've reached your due date! Baby could arrive any day now! 🎉";
                    break;
            }

            if (!string.IsNullOrEmpty(milestone))
            {
                pnlMilestone.Visible = true;
                lblMilestone.Text = " " + milestone;
            }
            else
            {
                pnlMilestone.Visible = false;
            }
        }

        private BabyInfo GetBabyInfoByWeek(int week)
        {
            var babyData = new Dictionary<int, BabyInfo>
            {
                { 1, new BabyInfo { Emoji = "🤰", ComparisonIcon = "🫘", Comparison = "Preparing for conception", Length = "-", Weight = "-", Development = "Your body is preparing for ovulation. This is the start of your pregnancy journey, even though conception hasn't occurred yet." }},
                { 2, new BabyInfo { Emoji = "🤰", ComparisonIcon = "🫘", Comparison = "Ovulation occurring", Length = "-", Weight = "-", Development = "Ovulation is happening! If conception occurs this week, your pregnancy officially begins." }},
                { 3, new BabyInfo { Emoji = "✨", ComparisonIcon = "🫘", Comparison = "Size of a poppy seed", Length = "0.1 mm", Weight = "< 1 g", Development = "Conception! The fertilized egg travels down the fallopian tube and begins dividing into cells." }},
                { 4, new BabyInfo { Emoji = "🌱", ComparisonIcon = "🫘", Comparison = "Size of a poppy seed", Length = "0.5 mm", Weight = "< 1 g", Development = "The embryo implants into the uterine wall. The placenta begins to form, and your baby's first cells are developing." }},
                { 5, new BabyInfo { Emoji = "🌱", ComparisonIcon = "🍎", Comparison = "Size of an apple seed", Length = "2 mm", Weight = "< 1 g", Development = "The neural tube (which becomes the brain and spinal cord) is starting to develop. The heart begins to form." }},
                { 6, new BabyInfo { Emoji = "🫘", ComparisonIcon = "🫘", Comparison = "Size of a lentil", Length = "4 mm", Weight = "< 1 g", Development = "The heart starts beating! Small buds appear that will become arms and legs. Facial features begin to form." }},
                { 7, new BabyInfo { Emoji = "🫐", ComparisonIcon = "🫐", Comparison = "Size of a blueberry", Length = "1 cm", Weight = "< 1 g", Development = "The brain is developing rapidly. Hands and feet are forming. The umbilical cord is now fully functional." }},
                { 8, new BabyInfo { Emoji = "🫐", ComparisonIcon = "🫐", Comparison = "Size of a raspberry", Length = "1.6 cm", Weight = "1 g", Development = "All major organs are forming. Fingers and toes are webbed. Your baby is constantly moving, though you can't feel it yet." }},
                { 9, new BabyInfo { Emoji = "🍒", ComparisonIcon = "🍒", Comparison = "Size of a cherry", Length = "2.3 cm", Weight = "2 g", Development = "The tail disappears and baby looks more human. Basic facial features are recognizable. The heart has developed into four chambers." }},
                { 10, new BabyInfo { Emoji = "🍓", ComparisonIcon = "🍓", Comparison = "Size of a strawberry", Length = "3.1 cm", Weight = "4 g", Development = "Vital organs are fully formed and beginning to function. Tiny tooth buds appear. Fingernails and hair start developing." }},
                { 11, new BabyInfo { Emoji = "🍈", ComparisonIcon = "🍈", Comparison = "Size of a fig", Length = "4.1 cm", Weight = "7 g", Development = "Baby can now open and close their fists. Hair follicles are forming. The diaphragm is developing for breathing practice." }},
                { 12, new BabyInfo { Emoji = "🍋", ComparisonIcon = "🍋", Comparison = "Size of a lime", Length = "5.4 cm", Weight = "14 g", Development = "Reflexes are developing - baby can curl toes and make sucking motions. The intestines move into the abdomen. Vocal cords form." }},
                { 13, new BabyInfo { Emoji = "🥝", ComparisonIcon = "🥝", Comparison = "Size of a peach", Length = "7.4 cm", Weight = "23 g", Development = "Fingerprints are forming! Baby's head is about half the length of their body. Bones are beginning to harden." }},
                { 14, new BabyInfo { Emoji = "🍑", ComparisonIcon = "🍑", Comparison = "Size of a lemon", Length = "8.7 cm", Weight = "43 g", Development = "Baby can squint, frown, and grimace. The liver and spleen are functioning. The kidneys are producing urine." }},
                { 15, new BabyInfo { Emoji = "🍎", ComparisonIcon = "🍎", Comparison = "Size of an apple", Length = "10.1 cm", Weight = "70 g", Development = "Baby's legs are growing longer than the arms. They can move all their limbs and joints. The ears are almost in final position." }},
                { 16, new BabyInfo { Emoji = "🥑", ComparisonIcon = "🥑", Comparison = "Size of an avocado", Length = "11.6 cm", Weight = "100 g", Development = "The nervous system is functioning. Baby can hear your voice! Tiny bones in the ears have formed. Eyes can slowly move." }},
                { 17, new BabyInfo { Emoji = "🥑", ComparisonIcon = "🥑", Comparison = "Size of a turnip", Length = "13 cm", Weight = "140 g", Development = "Baby's skeleton is changing from soft cartilage to bone. The umbilical cord is growing stronger and thicker. Sweat glands are developing." }},
                { 18, new BabyInfo { Emoji = "🍠", ComparisonIcon = "🍠", Comparison = "Size of a sweet potato", Length = "14.2 cm", Weight = "190 g", Development = "Baby is yawning and hiccupping! Protective myelin is forming around nerves. Genitals are now visible on ultrasound." }},
                { 19, new BabyInfo { Emoji = "🥭", ComparisonIcon = "🥭", Comparison = "Size of a mango", Length = "15.3 cm", Weight = "240 g", Development = "Sensory development is focusing on the five senses. Vernix caseosa (protective coating) covers the skin. Arms and legs are proportional." }},
                { 20, new BabyInfo { Emoji = "🍌", ComparisonIcon = "🍌", Comparison = "Size of a banana", Length = "16.4 cm", Weight = "300 g", Development = "Halfway there! Baby can hear sounds outside the womb. They're swallowing more and producing meconium. You may feel movements!" }},
                { 21, new BabyInfo { Emoji = "🥕", ComparisonIcon = "🥕", Comparison = "Size of a carrot", Length = "26.7 cm", Weight = "360 g", Development = "Baby can now swallow and digest amniotic fluid. Bone marrow is making blood cells. Eyebrows and eyelids are fully developed." }},
                { 22, new BabyInfo { Emoji = "🥥", ComparisonIcon = "🥥", Comparison = "Size of a coconut", Length = "27.8 cm", Weight = "430 g", Development = "Baby looks like a miniature newborn! Lips, eyelids, and eyebrows are more distinct. The pancreas is steadily developing." }},
                { 23, new BabyInfo { Emoji = "🥭", ComparisonIcon = "🥭", Comparison = "Size of a large mango", Length = "28.9 cm", Weight = "501 g", Development = "Baby's hearing is even more developed. They can feel you dancing! The lungs are developing blood vessels. Skin is still wrinkled." }},
                { 24, new BabyInfo { Emoji = "🌽", ComparisonIcon = "🌽", Comparison = "Size of an ear of corn", Length = "30 cm", Weight = "600 g", Development = "Baby is gaining weight and filling out. Their face is fully formed. They're developing sleeping and waking cycles." }},
                { 25, new BabyInfo { Emoji = "🥬", ComparisonIcon = "🥬", Comparison = "Size of a rutabaga", Length = "34.6 cm", Weight = "660 g", Development = "Baby's hands are fully developed and they explore by touch. Hair color and texture are becoming apparent. Lungs are maturing." }},
                { 26, new BabyInfo { Emoji = "🥬", ComparisonIcon = "🥬", Comparison = "Size of a scallion", Length = "35.6 cm", Weight = "760 g", Development = "Baby's eyes begin to open! They can respond to light. The air sacs in the lungs are forming. Brain tissue is developing rapidly." }},
                { 27, new BabyInfo { Emoji = "🥦", ComparisonIcon = "🥦", Comparison = "Size of cauliflower", Length = "36.6 cm", Weight = "875 g", Development = "Baby can recognize your voice! They may even hiccup regularly. The lungs, liver, and immune system are still maturing." }},
                { 28, new BabyInfo { Emoji = "🍆", ComparisonIcon = "🍆", Comparison = "Size of an eggplant", Length = "37.6 cm", Weight = "1 kg", Development = "Third trimester begins! Baby's eyes can blink and produce tears. They're adding more layers of fat. Brain is very active." }},
                { 29, new BabyInfo { Emoji = "🥒", ComparisonIcon = "🥒", Comparison = "Size of butternut squash", Length = "38.6 cm", Weight = "1.2 kg", Development = "Baby's bones are fully developed but still soft. They can control their own temperature somewhat. Muscles and lungs continue maturing." }},
                { 30, new BabyInfo { Emoji = "🥒", ComparisonIcon = "🥒", Comparison = "Size of a cucumber", Length = "39.9 cm", Weight = "1.3 kg", Development = "Baby's brain is developing grooves and indentations. About a pint of amniotic fluid surrounds them. They're getting stronger kicks!" }},
                { 31, new BabyInfo { Emoji = "🥥", ComparisonIcon = "🥥", Comparison = "Size of a coconut", Length = "41.1 cm", Weight = "1.5 kg", Development = "All five senses are now fully functional! Baby can turn their head from side to side. They're moving around less due to cramped quarters." }},
                { 32, new BabyInfo { Emoji = "🎃", ComparisonIcon = "🎃", Comparison = "Size of a squash", Length = "42.4 cm", Weight = "1.7 kg", Development = "Baby practices breathing by inhaling amniotic fluid. Toenails are visible. They're sleeping 90-95% of the day!" }},
                { 33, new BabyInfo { Emoji = "🍍", ComparisonIcon = "🍍", Comparison = "Size of a pineapple", Length = "43.7 cm", Weight = "1.9 kg", Development = "Baby's bones are hardening, except the skull which remains flexible for birth. The immune system is developing. They're gaining about half a pound per week." }},
                { 34, new BabyInfo { Emoji = "🍈", ComparisonIcon = "🍈", Comparison = "Size of a cantaloupe", Length = "45 cm", Weight = "2.1 kg", Development = "Baby's central nervous system is maturing. The lungs are nearly fully developed. Fingernails have reached fingertips." }},
                { 35, new BabyInfo { Emoji = "🍈", ComparisonIcon = "🍈", Comparison = "Size of honeydew melon", Length = "46.2 cm", Weight = "2.4 kg", Development = "Baby doesn't have much room to move. Their kidneys are fully developed. Most physical development is complete - now it's about gaining weight!" }},
                { 36, new BabyInfo { Emoji = "🎃", ComparisonIcon = "🎃", Comparison = "Size of romaine lettuce", Length = "47.4 cm", Weight = "2.6 kg", Development = "Baby is shedding vernix and lanugo. They're getting ready to be born! The digestive system is nearly ready to process breast milk or formula." }},
                { 37, new BabyInfo { Emoji = "🍉", ComparisonIcon = "🍉", Comparison = "Size of Swiss chard", Length = "48.6 cm", Weight = "2.9 kg", Development = "Your baby is now considered full-term! They could be born any day. They're practicing breathing, sucking, and grasping." }},
                { 38, new BabyInfo { Emoji = "🍉", ComparisonIcon = "🍉", Comparison = "Size of a leek", Length = "49.8 cm", Weight = "3.1 kg", Development = "Baby's organs are ready for life outside the womb. They're continuing to gain weight. The brain and lungs continue maturing." }},
                { 39, new BabyInfo { Emoji = "🍉", ComparisonIcon = "🍉", Comparison = "Size of mini watermelon", Length = "50.7 cm", Weight = "3.3 kg", Development = "Baby's brain is still developing rapidly and will continue after birth. The outer layers of skin are sloughing off as new skin forms." }},
                { 40, new BabyInfo { Emoji = "🍉", ComparisonIcon = "🍉", Comparison = "Size of a watermelon", Length = "51.2 cm", Weight = "3.4 kg", Development = "Due date! Baby is ready to meet you. They may have a full head of hair or be bald. Every baby arrives on their own schedule!" }}
            };

            // Return the baby info for the current week, or week 1 as fallback
            return babyData.ContainsKey(week) ? babyData[week] : babyData[1];
        }

        private void LoadWeeklyTips(int week)
        {
            var tips = GetTipsByWeek(week);
            rptTips.DataSource = tips;
            rptTips.DataBind();
        }

        private List<Tip> GetTipsByWeek(int week)
        {
            var tips = new List<Tip>();

            if (week <= 13) // First Trimester
            {
                tips.Add(new Tip { Icon = "💊", Title = "Take Prenatal Vitamins", Description = "Start taking folic acid and prenatal vitamins daily. Folic acid helps prevent neural tube defects." });
                tips.Add(new Tip { Icon = "😴", Title = "Rest When Tired", Description = "Fatigue is common in early pregnancy. Listen to your body and rest when you need to." });
                tips.Add(new Tip { Icon = "🥗", Title = "Eat Small, Frequent Meals", Description = "Combat morning sickness by eating small meals throughout the day. Keep crackers by your bedside." });
                tips.Add(new Tip { Icon = "💧", Title = "Stay Hydrated", Description = "Drink at least 8-10 glasses of water daily. Dehydration can worsen pregnancy symptoms." });
            }
            else if (week <= 27) // Second Trimester
            {
                tips.Add(new Tip { Icon = "🏃‍♀️", Title = "Stay Active", Description = "Gentle exercise like walking or prenatal yoga can help with energy and mood. Always consult your doctor first." });
                tips.Add(new Tip { Icon = "🎵", Title = "Talk to Your Baby", Description = "Your baby can hear your voice now! Talking, singing, or playing music helps with bonding." });
                tips.Add(new Tip { Icon = "🛏️", Title = "Sleep on Your Side", Description = "Try sleeping on your left side to improve blood flow to your baby. Use pillows for support." });
                tips.Add(new Tip { Icon = "📱", Title = "Schedule Prenatal Appointments", Description = "Regular check-ups are important. You may have an anatomy scan around week 20." });
            }
            else // Third Trimester
            {
                tips.Add(new Tip { Icon = "🎒", Title = "Prepare Hospital Bag", Description = "Start packing your hospital bag with essentials for you and baby. Include comfortable clothes and important documents." });
                tips.Add(new Tip { Icon = "📚", Title = "Take Birth Classes", Description = "Consider taking childbirth education classes to prepare for labor and delivery." });
                tips.Add(new Tip { Icon = "🍽️", Title = "Eat Smaller Portions", Description = "As baby grows, your stomach has less room. Eat smaller, more frequent meals to avoid heartburn." });
                tips.Add(new Tip { Icon = "👶", Title = "Baby-Proof Your Home", Description = "Start preparing the nursery and baby-proofing your home. Wash baby clothes and organize supplies." });
                tips.Add(new Tip { Icon = "⚠️", Title = "Know Labor Signs", Description = "Learn the signs of labor: regular contractions, water breaking, bloody show. Know when to call your doctor." });
            }

            return tips;
        }

        public class BabyInfo
        {
            public string Emoji { get; set; }
            public string ComparisonIcon { get; set; }
            public string Comparison { get; set; }
            public string Length { get; set; }
            public string Weight { get; set; }
            public string Development { get; set; }
        }

        public class Tip
        {
            public string Icon { get; set; }
            public string Title { get; set; }
            public string Description { get; set; }
        }
    }
}