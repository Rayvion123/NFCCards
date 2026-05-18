import 'dart:io';
import 'dart:typed_data';
import 'package:digital_business_card/constants/string_constants.dart';
import 'package:digital_business_card/helpers/extensions.dart';
import 'package:digital_business_card/helpers/toast_helper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nfc_manager/ndef_record.dart';
import 'package:pdf/pdf.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:universal_html/html.dart' as html;
import '../services/nfc_write_service.dart';
import '../view/read_write_nfc_view.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/widgets.dart' as pw;

class CommonFunction {
  static Future<Uint8List> generateVenuePdf({
    required String programName,
    required String venueName,
    required String address,
    required String mobile,
    required String email,
    required String website,
    required String insta,
    required String tiktok,
    required String facebook,
    required String map,
    required String imageUrl,
  }) async {
    final pdf = pw.Document();

    // download image
    final response = await http.get(Uri.parse(imageUrl));
    final imageBytes = response.bodyBytes;

    final image = pw.MemoryImage(imageBytes);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              /// IMAGE
              pw.Center(
                child: pw.Container(
                  height: 150,
                  child: pw.Image(image, fit: pw.BoxFit.cover),
                ),
              ),

              pw.SizedBox(height: 20),

              pw.Text(
                "Event Information",
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 20),

              pw.Text("Program: $programName"),
              pw.Text("Venue: $venueName"),
              pw.Text("Address: $address"),

              pw.SizedBox(height: 20),

              pw.Text(
                "Contact",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.Text("Phone: $mobile"),
              pw.Text("Email: $email"),

              pw.SizedBox(height: 20),

              pw.Text(
                "Links",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.Text("Website: $website"),
              pw.Text("Instagram: $insta"),
              pw.Text("TikTok: $tiktok"),
              pw.Text("Facebook: $facebook"),

              pw.SizedBox(height: 20),

              pw.Text(
                "Map Location",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.Text(map),

              pw.SizedBox(height: 32),

              pw.Center(
                child: pw.UrlLink(
                  destination: StringConstants.companyWebsite,
                  child: pw.Text(
                    'powered_by'.tr(),
                    style: pw.TextStyle(
                      color: PdfColors.blue,
                      decoration: pw.TextDecoration.underline,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  static Future<Uint8List> generateEventPdf({
    required String eventName,
    required String venueName,
    required DateTime dateTime,
    required String about,
    required String highlights,
    required String address,
    required String mobile,
    required String email,
    required String website,
    required String ticketLink,
    required String instaLink,
    required String fbLink,
    required String twitterLink,
    required String imageUrl,
  }) async {
    final pdf = pw.Document();

    /// download image
    final response = await http.get(Uri.parse(imageUrl));
    final image = pw.MemoryImage(response.bodyBytes);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              /// EVENT IMAGE
              pw.Center(
                child: pw.Container(
                  height: 180,
                  child: pw.Image(image, fit: pw.BoxFit.cover),
                ),
              ),

              pw.SizedBox(height: 20),

              /// EVENT NAME
              pw.Text(
                eventName,
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 10),

              pw.Text("Venue: $venueName"),
              pw.Text("Address: $address"),

              pw.Text(
                "Date: ${dateTime.day}-${dateTime.month}-${dateTime.year}",
              ),

              pw.Text("Time: ${DateFormat('hh:mm a').format(dateTime)}"),

              pw.SizedBox(height: 20),

              /// ABOUT
              pw.Text(
                "About Event",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 5),
              pw.Text(about),

              pw.SizedBox(height: 20),

              /// HIGHLIGHTS
              pw.Text(
                "Highlights",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.Text(highlights),

              pw.SizedBox(height: 20),

              /// CONTACT
              pw.Text(
                "Contact",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.Text("Phone: $mobile"),
              pw.Text("Email: $email"),

              pw.SizedBox(height: 20),

              /// LINKS
              pw.Text(
                "Links",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.Text("Website: $website"),
              pw.Text("Tickets: $ticketLink"),
              pw.Text("Instagram: $instaLink"),
              pw.Text("Facebook: $fbLink"),
              pw.Text("Twitter: $twitterLink"),

              pw.SizedBox(height: 32),

              pw.Center(
                child: pw.UrlLink(
                  destination: StringConstants.companyWebsite,
                  child: pw.Text(
                    'powered_by'.tr(),
                    style: pw.TextStyle(
                      color: PdfColors.blue,
                      decoration: pw.TextDecoration.underline,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  static void downloadPdf(Uint8List bytes, String fileName) {
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", fileName)
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  static Future<String> generateVcf({
    required String name,
    required String phone,
    required String email,
    required String company,
    required String photoUrl,
  }) async {
    final response = await http.get(Uri.parse(photoUrl));
    final base64Image = base64Encode(response.bodyBytes);

    return '''
BEGIN:VCARD
VERSION:3.0
FN:$name
ORG:$company
TEL:$phone
EMAIL:$email
PHOTO;ENCODING=b;TYPE=JPEG:$base64Image
END:VCARD
''';
  }

  static void downloadVcfWeb(String vcfContent, String fileName) {
    final bytes = utf8.encode(vcfContent);
    final blob = html.Blob([bytes], 'text/vcard');
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "$fileName.vcf")
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  static DateTime? combineDateAndTime(DateTime? date, TimeOfDay? time) {
    if (date == null || time == null) return null;

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  static String format(DateTime? date, {String pattern = 'MMM dd, yyyy'}) {
    if (date == null) return '';
    return DateFormat(pattern).format(date);
  }

  static String formatTime(BuildContext context, TimeOfDay? time) {
    if (time == null) return "";

    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    return TimeOfDay.fromDateTime(dateTime).format(context);
  }

  static Future<void> openUrl(String url, {LaunchMode? launchMode}) async {
    final uri = Uri.tryParse(
      url.trim().startsWith('http') ? url.trim() : 'https://${url.trim()}',
    );

    if (uri == null || uri.host.isEmpty) {
      throw Exception('Invalid URL');
    }

    final success = await launchUrl(
      uri,
      mode: launchMode ?? LaunchMode.externalApplication,
    );

    if (!success) {
      throw Exception('Could not launch $url');
    }
  }

  static Future<void> openCall(String? phone) async {
    if (phone == null || phone.trim().isEmpty) return;

    final Uri callUri = Uri(scheme: 'tel', path: phone);

    await launchUrl(callUri, mode: LaunchMode.externalApplication);
  }

  static Future<void> openEmail(String? email) async {
    if (email == null || email.isEmpty) return;

    final Uri emailUri = Uri(scheme: 'mailto', path: email);

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw Exception('Could not launch email');
    }
  }

  static String extractLastIdFromUrl(String url) {
    if (url.contains('?')) {
      return url.split('?').last; // everything after '?'
    } else {
      Uri uri = Uri.parse('https://$url'); // add scheme to parse
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '';
    }
  }

  /// BUILD URI MESSAGE (NFC Forum compliant)
  static NdefMessage buildUriMessage(String url) {
    final record = NdefRecord(
      typeNameFormat: TypeNameFormat.wellKnown,
      type: Uint8List.fromList('U'.codeUnits),
      identifier: Uint8List(0),
      payload: Uint8List.fromList([0x00, ...url.codeUnits]),
    );

    return NdefMessage(records: [record]);
  }

  static Future<void> writeUrl({
    required BuildContext context,
    required String url,
  }) async {
    context.hideKeyboard();
    if (Platform.isAndroid) {
      await NfcWriteService.writeUrl(
        context: context,
        url: url,
        androidBottomSheet: ReadWriteNfcView(url: url),
        onSuccess: () {
          ToastHelper.showMessage('Write successful');
          context.pop();
          context.pop();
        },
        onError: (error) {
          ToastHelper.showErrorMessage(error);
        },
      );
    } else {
      await NfcWriteService.writeOniOS(
        url: url,
        onSuccess: () {
          {
            ToastHelper.showMessage('Write successful');
            context.pop();
            context.pop();
          }
        },
        onError: (error) {
          ToastHelper.showErrorMessage(error);
        },
      );
    }
  }

  static Future<DateTime?> pickDate(
    BuildContext context, {
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    final DateTime now = DateTime.now();

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
    );

    return picked;
  }

  static Future<TimeOfDay?> pickTime(
    BuildContext context, {
    TimeOfDay? initialTime,
  }) async {
    final TimeOfDay now = TimeOfDay.now();

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime ?? now,
    );

    return picked;
  }

  static String formatNumber(int number) {
    if (number >= 1000000000) {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    } else if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }

  static Future<void> openInstagram(String username) async {
    final webUrl = Uri.parse("https://instagram.com/$username");
    final appUrl = Uri.parse("instagram://user?username=$username");

    if (kIsWeb) {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    } else {
      if (await canLaunchUrl(appUrl)) {
        await launchUrl(appUrl);
      } else {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    }
  }

  static Future<void> openTikTok(String username) async {
    final webUrl = Uri.parse("https://www.tiktok.com/@$username");
    final appUrl = Uri.parse("snssdk1128://user/profile/$username");

    if (kIsWeb) {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    } else {
      if (await canLaunchUrl(appUrl)) {
        await launchUrl(appUrl);
      } else {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    }
  }

  static Future<void> openYoutube(String username) async {
    final webUrl = Uri.parse("https://www.youtube.com/$username");

    if (kIsWeb) {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openFacebook(String username) async {
    final webUrl = Uri.parse("https://www.facebook.com/$username");
    final appUrl = Uri.parse(
      "fb://facewebmodal/f?href=https://www.facebook.com/$username",
    );

    if (kIsWeb) {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    } else {
      if (await canLaunchUrl(appUrl)) {
        await launchUrl(appUrl);
      } else {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    }
  }
}
