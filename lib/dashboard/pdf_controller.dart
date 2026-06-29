import 'package:file_picker/file_picker.dart';
import 'package:form_details/model/pdf_sync_model.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';

import 'pdf_repo.dart';

class PdfController extends GetxController {
  final PdfRepo pdfRepo = PdfRepo();
  final pdfs = <PdfSyncModel>[].obs;
  final selectedPdfPath = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadPdfs();
  }

  void loadPdfs() {
    pdfs.assignAll(pdfRepo.getAllPdf());
  }

  Future<void> pickPdf() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null || result.files.single.path == null) {
      return;
    }

    selectedPdfPath.value = result.files.single.path!;
  }

  bool addPdf({
    required String title,
    required String subject,
    required String description,
  }) {
    final trimmedTitle = title.trim();
    final trimmedSubject = subject.trim();

    if (trimmedTitle.isEmpty ||
        trimmedSubject.isEmpty ||
        selectedPdfPath.value.isEmpty) {
      Get.snackbar(
        'Missing details',
        'Please select a PDF and enter title and subject.',
      );
      return false;
    }

    final pdf = PdfSyncModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: trimmedTitle,
      subject: trimmedSubject,
      description: description.trim(),
      filePath: selectedPdfPath.value,
      uploadDate: DateTime.now(),
      syncStatus: 'Pending',
    );

    pdfRepo.addPdf(pdf);
    selectedPdfPath.value = '';
    loadPdfs();
    Get.snackbar('Saved', 'PDF details saved locally.');
    return true;
  }

  void updateTitle(String id, String title) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      Get.snackbar('Missing title', 'Please enter a PDF title.');
      return;
    }

    pdfRepo.updatePdfTitle(id, trimmedTitle);
    loadPdfs();
    Get.back();
    Get.snackbar('Updated', 'PDF title updated.');
  }

  Future<void> openPdf(PdfSyncModel pdf) async {
    final result = await OpenFile.open(pdf.filePath);
    if (result.type != ResultType.done) {
      Get.snackbar('Unable to open PDF', result.message);
    }
  }
}
