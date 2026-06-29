import 'package:form_details/model/pdf_sync_model.dart';
import 'package:form_details/model/user_model.dart';
import 'package:hive/hive.dart';

class LocalStorage {
  static const String loginBoxName = 'loginBox';
  static const String pdfBoxName = 'pdfBox';
  static const String _pdfListKey = 'pdfs';
  static const String _currentUserKey = 'currentUser';

  Box get _loginBox => Hive.box(loginBoxName);
  Box get _pdfBox => Hive.box(pdfBoxName);

  void saveUser(UserModel user) {
    _loginBox.put(_currentUserKey, user.toJson());
  }

  List<PdfSyncModel> getPdfList() {
    final rawData = _pdfBox.get(_pdfListKey);
    if (rawData == null) {
      return [];
    }
    return (rawData as List)
        .map((item) => PdfSyncModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  void savePdfList(List<PdfSyncModel> pdfs) {
    final List<Map<String, dynamic>> data = pdfs
        .map((pdf) => pdf.toJson())
        .toList();
    _pdfBox.put(_pdfListKey, data);
  }
}
