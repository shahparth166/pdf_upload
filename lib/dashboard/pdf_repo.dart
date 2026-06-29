import 'package:form_details/model/pdf_sync_model.dart';

import 'local_storage.dart';

class PdfRepo {
  final LocalStorage localStorage;

  PdfRepo([LocalStorage? localStorage])
    : localStorage = localStorage ?? LocalStorage();

  List<PdfSyncModel> getAllPdf() {
    return localStorage.getPdfList();
  }

  void addPdf(PdfSyncModel pdf) {
    final pdfs = getAllPdf();
    pdfs.add(pdf);
    localStorage.savePdfList(pdfs);
  }

  void updatePdfTitle(String id, String title) {
    final updatedPdfs = getAllPdf().map((pdf) {
      if (pdf.id == id) {
        return pdf.copyWith(title: title);
      }
      return pdf;
    }).toList();
    localStorage.savePdfList(updatedPdfs);
  }
}
