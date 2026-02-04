using System;
using System.IO;
using System.Linq;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.pdf.draw;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm12 : System.Web.UI.Page
    {
        private readonly DownloadService _downloadService = new DownloadService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                hfCurrentTrimester.Value = "FirstTrimester";
            }
        }

        protected void btnDownloadPDF_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string trimester = ddlTrimester.SelectedValue;

            string folderPath = Server.MapPath("~/UserDownloads/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);

            string fileName = $"TrimesterTips_{trimester}_{DateTime.Now:yyyyMMddHHmmss}.pdf";
            string fullPath = Path.Combine(folderPath, fileName);

            GenerateTrimesterPDF(trimester, fullPath);
            _downloadService.InsertDownload(userId, trimester, fileName, fullPath);

            Response.ContentType = "application/pdf";
            Response.AppendHeader("Content-Disposition", $"attachment; filename={fileName}");
            Response.TransmitFile(fullPath);
            Response.End();
        }

        private void GenerateTrimesterPDF(string trimester, string filePath)
        {
            ContentService contentService = new ContentService();
            var tips = contentService.GetAllContent()
                                     .Where(t => t.ContentType == "HealthTip"
                                              && t.Category == trimester
                                              && t.IsPublished)
                                     .OrderByDescending(t => t.PublishedDate)
                                     .ToList();

            using (FileStream fs = new FileStream(filePath, FileMode.Create))
            {
                Document doc = new Document(PageSize.A4, 50, 50, 60, 60);
                PdfWriter writer = PdfWriter.GetInstance(doc, fs);

                writer.PageEvent = new PdfPageEvents();

                doc.Open();

                // Color Palette from Dashboard
                BaseColor tealGreen = new BaseColor(0, 102, 102);        // Dark teal for titles
                BaseColor hotPink = new BaseColor(219, 39, 119);         // #DB2777 - Main pink
                BaseColor skyBlue = new BaseColor(186, 230, 253);        // #BAE6FD - Light blue
                BaseColor softPurple = new BaseColor(233, 213, 255);     // #E9D5FF - Light purple
                BaseColor paleBlue = new BaseColor(224, 242, 254);       // #E0F2FE - Very light blue
                BaseColor darkText = new BaseColor(31, 41, 55);          // #1F2937 - Dark gray

                // Clean, Readable Fonts
                var mainTitleFont = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 26, tealGreen);
                var subtitleFont = FontFactory.GetFont(FontFactory.HELVETICA, 15, hotPink);
                var sectionTitleFont = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 15, tealGreen);
                var bodyFont = FontFactory.GetFont(FontFactory.HELVETICA, 12, darkText);
                var tipNumberFont = FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 14, BaseColor.WHITE);

                // Header Section with colored background
                PdfPTable headerTable = new PdfPTable(1);
                headerTable.WidthPercentage = 100;
                headerTable.SpacingAfter = 20f;

                PdfPCell headerCell = new PdfPCell();
                headerCell.BackgroundColor = paleBlue;
                headerCell.Border = Rectangle.NO_BORDER;
                headerCell.Padding = 25f;

                // Main Title
                Paragraph mainTitle = new Paragraph("Pregnancy Health Tips", mainTitleFont);
                mainTitle.Alignment = Element.ALIGN_CENTER;
                mainTitle.SpacingAfter = 8f;
                headerCell.AddElement(mainTitle);

                // Trimester Subtitle
                string trimesterDisplay = trimester.Replace("First", "First ")
                                                   .Replace("Second", "Second ")
                                                   .Replace("Third", "Third ");
                Paragraph subtitle = new Paragraph(trimesterDisplay, subtitleFont);
                subtitle.Alignment = Element.ALIGN_CENTER;
                headerCell.AddElement(subtitle);

                headerTable.AddCell(headerCell);
                doc.Add(headerTable);

                // Decorative line
                LineSeparator separator = new LineSeparator(2f, 100f, hotPink, Element.ALIGN_CENTER, -5);
                doc.Add(new Chunk(separator));
                doc.Add(new Paragraph(" ", FontFactory.GetFont(FontFactory.HELVETICA, 12)));

                // Introduction Box
                PdfPTable introTable = new PdfPTable(1);
                introTable.WidthPercentage = 100;
                introTable.SpacingAfter = 20f;

                PdfPCell introCell = new PdfPCell();
                introCell.BackgroundColor = softPurple;
                introCell.Border = Rectangle.NO_BORDER;
                introCell.BorderWidth = 0f;
                introCell.Padding = 18f;

                Paragraph introPara = new Paragraph(
                    "Essential health tips curated for your pregnancy journey. " +
                    "Always consult with your healthcare provider for personalized advice.",
                    FontFactory.GetFont(FontFactory.HELVETICA, 11, darkText)
                );
                introPara.Alignment = Element.ALIGN_CENTER;
                introCell.AddElement(introPara);

                introTable.AddCell(introCell);
                doc.Add(introTable);

                // Tips Section
                if (!tips.Any())
                {
                    PdfPTable noTipsTable = new PdfPTable(1);
                    noTipsTable.WidthPercentage = 100;
                    PdfPCell noTipsCell = new PdfPCell();
                    noTipsCell.BackgroundColor = paleBlue;
                    noTipsCell.Border = Rectangle.NO_BORDER;
                    noTipsCell.Padding = 30f;

                    Paragraph noTips = new Paragraph(
                        "No health tips available for this trimester at the moment.",
                        bodyFont
                    );
                    noTips.Alignment = Element.ALIGN_CENTER;
                    noTipsCell.AddElement(noTips);
                    noTipsTable.AddCell(noTipsCell);
                    doc.Add(noTipsTable);
                }
                else
                {
                    int tipCounter = 1;
                    foreach (var tip in tips)
                    {
                        // Create a table for each tip with colored number badge
                        PdfPTable tipTable = new PdfPTable(new float[] { 0.08f, 0.92f });
                        tipTable.WidthPercentage = 100;
                        tipTable.SpacingBefore = 15f;

                        // Number Badge Cell
                        PdfPCell numberCell = new PdfPCell();
                        numberCell.BackgroundColor = hotPink;
                        numberCell.Border = Rectangle.NO_BORDER;
                        numberCell.VerticalAlignment = Element.ALIGN_MIDDLE;
                        numberCell.HorizontalAlignment = Element.ALIGN_CENTER;
                        numberCell.Padding = 10f;
                        numberCell.PaddingTop = 18f;

                        Paragraph tipNumber = new Paragraph(tipCounter.ToString(), tipNumberFont);
                        numberCell.AddElement(tipNumber);

                        // Content Cell
                        PdfPCell contentCell = new PdfPCell();
                        contentCell.BackgroundColor = BaseColor.WHITE;
                        contentCell.Border = Rectangle.BOX;
                        contentCell.BorderColor = skyBlue;
                        contentCell.BorderWidth = 2f;
                        contentCell.Padding = 18f;

                        // Tip Title
                        Paragraph tipTitle = new Paragraph(tip.Title, sectionTitleFont);
                        tipTitle.SpacingAfter = 8f;
                        contentCell.AddElement(tipTitle);

                        // Small decorative line
                        LineSeparator smallSep = new LineSeparator(1f, 100f, skyBlue, Element.ALIGN_LEFT, -2);
                        Chunk sepChunk = new Chunk(smallSep);
                        Paragraph sepPara = new Paragraph(sepChunk);
                        sepPara.SpacingAfter = 10f;
                        contentCell.AddElement(sepPara);

                        // Tip Content
                        Paragraph tipContent = new Paragraph(tip.ContentText, bodyFont);
                        tipContent.Leading = 18f;
                        tipContent.Alignment = Element.ALIGN_LEFT;
                        contentCell.AddElement(tipContent);

                        tipTable.AddCell(numberCell);
                        tipTable.AddCell(contentCell);

                        doc.Add(tipTable);

                        tipCounter++;
                    }
                }

                // Footer Note
                doc.Add(new Paragraph(" ", FontFactory.GetFont(FontFactory.HELVETICA, 20)));

                PdfPTable footerTable = new PdfPTable(1);
                footerTable.WidthPercentage = 100;
                footerTable.SpacingBefore = 30f;

                PdfPCell footerCell = new PdfPCell();
                footerCell.BackgroundColor = paleBlue;
                footerCell.Border = Rectangle.ALIGN_TOP;
                footerCell.BorderColor = hotPink;
                footerCell.BorderWidth = 3f;
                footerCell.Padding = 18f;

                Paragraph footerText = new Paragraph(
                    "💜 Wishing you a healthy and happy pregnancy journey! 💜",
                    FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 12, hotPink)
                );
                footerText.Alignment = Element.ALIGN_CENTER;
                footerCell.AddElement(footerText);

                footerTable.AddCell(footerCell);
                doc.Add(footerTable);

                doc.Close();
            }
        }

        public class PdfPageEvents : PdfPageEventHelper
        {
            private BaseColor hotPink = new BaseColor(219, 39, 119);

            public override void OnEndPage(PdfWriter writer, Document document)
            {
                // Page number with colored background
                PdfPTable table = new PdfPTable(1);
                table.TotalWidth = 70f;

                PdfPCell cell = new PdfPCell(
                    new Phrase($"Page {writer.PageNumber}",
                    FontFactory.GetFont(FontFactory.HELVETICA, 10, BaseColor.WHITE))
                );
                cell.BackgroundColor = hotPink;
                cell.Border = Rectangle.NO_BORDER;
                cell.HorizontalAlignment = Element.ALIGN_CENTER;
                cell.Padding = 6f;
                table.AddCell(cell);

                float xPos = (document.PageSize.Width - table.TotalWidth) / 2;
                table.WriteSelectedRows(0, -1, xPos, document.BottomMargin - 10, writer.DirectContent);
            }
        }
    }
}