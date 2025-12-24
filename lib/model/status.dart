enum Status {
  enquiry,
  confirmed,
  advancePaid,
  completed,
  cancelled,
}

Status statusFromString(String status) {
  switch (status.toLowerCase()) {
    case 'enquiry':
      return Status.enquiry;
    case 'confirmed':
      return Status.confirmed;
    case 'advance paid':
      return Status.advancePaid;
    case 'completed':
      return Status.completed;
    case 'cancelled':
      return Status.cancelled;
    default:
      throw Exception('Invalid status: $status');
  }
}

extension StatusExtension on Status {
  String get name {
    switch (this) {
      case Status.enquiry:
        return 'Enquiry';
      case Status.confirmed:
        return 'Confirmed';
      case Status.advancePaid:
        return 'Advance Paid';
      case Status.completed:
        return 'Completed';
      case Status.cancelled:
        return 'Cancelled';
    }
  }
}
