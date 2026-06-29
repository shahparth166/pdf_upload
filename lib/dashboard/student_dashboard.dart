import 'package:flutter/material.dart';
import 'package:form_details/dashboard/pdf_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final PdfController pdfController = Get.put(PdfController());
  final DateFormat dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Dashboard')),
      body: Obx(() {
        if (pdfController.pdfs.isEmpty) {
          return const Center(child: Text('No PDFs available.'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: pdfController.pdfs.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final pdf = pdfController.pdfs[index];

            return Card(
              child: ListTile(
                leading: const Icon(Icons.picture_as_pdf),
                title: Text(pdf.title),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'Subject: ${pdf.subject}\n'
                    'Description: ${pdf.description.isEmpty ? 'N/A' : pdf.description}\n'
                    'Upload Date: ${dateFormat.format(pdf.uploadDate)}\n'
                    'Sync Status: ${pdf.syncStatus}',
                  ),
                ),
                isThreeLine: true,
                trailing: const Icon(Icons.open_in_new),
                onTap: () => pdfController.openPdf(pdf),
              ),
            );
          },
        );
      }),
    );
  }
}
