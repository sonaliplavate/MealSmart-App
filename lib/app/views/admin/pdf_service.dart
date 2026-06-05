import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future generateBillPDF(List data) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Column(
          children: [
            pw.Text(
              "MealSmart Monthly Report",
              style: pw.TextStyle(fontSize: 24),
            ),

            pw.SizedBox(height: 20),

            pw.Table.fromTextArray(
              headers: ["Name", "Breakfast", "Lunch", "Dinner", "Total"],

              data: data
                  .map(
                    (e) => [
                      e['name'],
                      e['breakfast'].toString(),
                      e['lunch'].toString(),
                      e['dinner'].toString(),
                      e['total'].toString(),
                    ],
                  )
                  .toList(),
            ),
          ],
        );
      },
    ),
  );

  await Printing.layoutPdf(onLayout: (format) async => pdf.save());
}
