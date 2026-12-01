import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../models/attendee_model.dart';

/// Utility for generating CSV content from attendee lists.
/// No file I/O — returns Strings/bytes for use with share_plus or file_saver.
class CSVExporter {
  static String attendeesToCSV(List<Attendee> attendees) {
    final buffer = StringBuffer();

    // Header row
    buffer.writeln(
      'Ticket Number,Name,Phone,Email,Ticket Type,Seat,Amount Paid (BDT),'
      'Purchase Date,Check-in Status,Check-in Time,VIP,Guest Pass,Notes',
    );

    // Data rows
    for (final attendee in attendees) {
      buffer.writeln(_attendeeToCSVRow(attendee));
    }

    return buffer.toString();
  }

  static String _attendeeToCSVRow(Attendee attendee) {
    return [
      attendee.ticketNumber,
      _escapeCSV(attendee.name),
      attendee.phone,
      attendee.email,
      attendee.ticketType,
      attendee.seatNumber,
      attendee.amountPaid.toStringAsFixed(0),
      DateFormat('yyyy-MM-dd').format(attendee.purchaseDate),
      attendee.checkInStatus == CheckInStatus.checkedIn
          ? 'Checked In'
          : 'Not Checked In',
      attendee.checkInTime != null
          ? DateFormat('yyyy-MM-dd HH:mm').format(attendee.checkInTime!)
          : '',
      attendee.isVIP ? 'Yes' : 'No',
      attendee.isGuestPass ? 'Yes' : 'No',
      _escapeCSV(attendee.notes ?? ''),
    ].join(',');
  }

  static String _escapeCSV(String value) {
    if (value.contains(',') ||
        value.contains('"') ||
        value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  static Uint8List csvToBytes(String csv) {
    return Uint8List.fromList(utf8.encode(csv));
  }

  /// Build a human-readable summary string for snackbar / share sheet.
  static String buildSummary(List<Attendee> attendees) {
    final checkedIn =
        attendees.where((a) => a.checkInStatus == CheckInStatus.checkedIn).length;
    final vip = attendees.where((a) => a.isVIP).length;
    final totalRevenue =
        attendees.fold<double>(0, (sum, a) => sum + a.amountPaid);
    return '${attendees.length} attendees | $checkedIn checked in | $vip VIP | '
        '৳${totalRevenue.toStringAsFixed(0)} total';
  }
}
