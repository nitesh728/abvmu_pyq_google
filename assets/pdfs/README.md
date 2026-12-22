# Offline PDF Assets

Organize question paper PDFs under the subject folders created below:

```
assets/pdfs/
  first_year/
    anatomy/anatomy_2024.pdf
    physiology/physiology_2024.pdf
    biochemistry/biochemistry_2024.pdf
  second_year/
    pathology/
    pharmacology/
    microbiology/
  third_year/
    community_medicine/
    forensic_medicine/
    ophthalmology/
    ent/
  final_year/
    general_medicine/
    general_surgery/
    obstetrics_gynaecology/
    paediatrics/
```

Once a PDF file is added, update its corresponding `pdfAssetPath` entry inside `lib/data/paper_data.dart`.
The app will automatically open the PDF offline using `PdfViewerScreen` instead of showing the `Coming Soon!` dialog.
