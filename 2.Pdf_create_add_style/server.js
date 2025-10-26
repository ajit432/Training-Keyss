const express = require("express"); // Import Express framework
const PDFDocument = require("pdfkit"); // Import pdfkit for generating PDFs
const fs = require("fs"); // Import fs module to handle file operations

const app = express(); // Create an Express application
const port = 3000; // Define the port where the server will run

//! When a client (frontend, Postman, mobile app, etc.) sends JSON data in a request, Express does not automatically parse it. Without express.json(), req.body would be undefined.
//!.use() – A method to add middleware (functions that modify requests before reaching the route).
app.use(express.json()); // Middleware to parse JSON request bodies
// Route to generate a PDF from user data
app.post("/generate-pdf", (req, res) => {
    const { name, phone, email } = req.body; // Extract user details from request body

    if (!name || !phone || !email) {
        return res.status(400).json({ message: "All fields are required!" });
    }

// PDFDocument is a class from the pdfkit package.
// new PDFDocument() creates a new, blank PDF file in memory.
// doc is the variable that stores this PDF document so we can add text, images, or other content to it.
// ?const doc = new PDFDocument(); // Create a new PDF document
const doc = new PDFDocument({ size: "A4", margin: 50 }); // Create a new A4 PDF document

// const pdfPath = – Defines a variable named pdfPath that stores the file path.
// `./output/user_${Date.now()}.pdf` – A template string that dynamically generates the filename.
// ./output/ – The folder where the PDF will be saved.
// user_ – A prefix for the filename (e.g., "user_").
// ${Date.now()} – Inserts the current timestamp (milliseconds since 1970).
// .pdf – The file extension, meaning it's a PDF file.

const pdfPath = `./output_pdf/user_${Date.now()}.pdf`; // Define the PDF file path

// Create a writable stream to save the PDF file
const stream = fs.createWriteStream(pdfPath);
// doc.pipe(stream) connects the PDF document (doc) to the writable file (stream).
doc.pipe(stream);

// Draw border around the page
//! rect(x, y, width, height): This method defines a rectangle's position and dimensions.
//! .stroke(): This method renders the outline of the rectangle using the current stroke color and line width settings
doc.rect(20, 20, 555, 800).stroke(); // (x, y, width, height)

// Title
doc
.fontSize(22)
.font("Helvetica-Bold")
.text("User Details Report", { align: "center" })
.moveDown(0.5); // Adds space below

    // Underline for the title
    const titleWidth = doc.widthOfString("User Details Report");
    const titleX = (doc.page.width - titleWidth) / 2;
    doc.moveTo(titleX, 80).lineTo(titleX + titleWidth, 80).stroke();


    doc.moveDown(2); // Move down before table
    // Table Header
    const tableTop = 120;
    const column1X = 50;
    const column2X = 250;
    const column3X = 450;


    doc
        .fontSize(14)
        .font("Helvetica-Bold")
        .text("Name", column1X, tableTop)
        .text("Email", column2X, tableTop)
        .text("Phone No.", column3X, tableTop);





 // Draw line under header
 doc
 .moveTo(50, tableTop + 20)
 .lineTo(550, tableTop + 20)
 .stroke();





  // Table Data
  doc
  .fontSize(12)
  .font("Helvetica")
  .text(name, column1X, tableTop + 30)
  .text(email, column2X, tableTop + 30)
  .text(phone, column3X, tableTop + 30);


  

  doc.end(); // Finalize the PDF


  
    // Send response when the PDF is successfully saved
    stream.on("finish", () => {
        res.status(200).json({ message: "PDF created successfully", pdfPath });
    });

    stream.on("error", (err) => {
        res.status(500).json({ message: "Error generating PDF", error: err.message });
    });
});

// Start the Express server
app.listen(port, () => {
    console.log(`Server running at http://localhost:${port}`);
});