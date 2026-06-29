import 'package:flutter/material.dart';
import 'package:form_details/dashboard/pdf_controller.dart';
import 'package:form_details/model/pdf_sync_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  final PdfController pdfController = Get.put(PdfController());
  final TextEditingController titleController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final DateFormat dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  void dispose() {
    titleController.dispose();
    subjectController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _savePdf() {
    final saved = pdfController.addPdf(
      title: titleController.text,
      subject: subjectController.text,
      description: descriptionController.text,
    );

    if (saved) {
      titleController.clear();
      subjectController.clear();
      descriptionController.clear();
    }
  }

  void _showEditTitleDialog(PdfSyncModel pdf) {
    final editController = TextEditingController(text: pdf.title);
    Get.dialog(
      AlertDialog(
        title: const Text('Edit PDF Title'),
        content: TextField(
          controller: editController,
          decoration: const InputDecoration(
            labelText: 'PDF Title',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              pdfController.updateTitle(pdf.id, editController.text);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'PDF Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: subjectController,
            decoration: const InputDecoration(
              labelText: 'Subject',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description (Optional)',
              border: OutlineInputBorder(),
            ),
            minLines: 2,
            maxLines: 4,
          ),
          const SizedBox(height: 12),
          Obx(
            () => OutlinedButton.icon(
              onPressed: pdfController.pickPdf,
              icon: const Icon(Icons.picture_as_pdf),
              label: Text(
                pdfController.selectedPdfPath.value.isEmpty
                    ? 'Select PDF'
                    : 'PDF Selected',
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _savePdf,
            icon: const Icon(Icons.upload_file),
            label: const Text('Upload PDF Details'),
          ),
          const SizedBox(height: 24),
          Text('Uploaded PDFs', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Obx(() {
            if (pdfController.pdfs.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: Text('No PDFs uploaded yet.')),
              );
            }

            return Column(
              children: pdfController.pdfs.map((pdf) {
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.picture_as_pdf),
                    title: Text(pdf.title),
                    subtitle: Text(
                      '${pdf.subject}\n'
                      '${dateFormat.format(pdf.uploadDate)} | ${pdf.syncStatus}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      tooltip: 'Edit title',
                      onPressed: () => _showEditTitleDialog(pdf),
                    ),
                    onTap: () => pdfController.openPdf(pdf),
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}
