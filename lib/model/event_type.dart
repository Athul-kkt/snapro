enum EventType {
  wedding,
  saveTheDate,
  birthday,
  engagement,
  houseWarming,
  haldi,
  sangeet,
  reception,
  babyShower,
  vishu,
  onam,
  maternity,
  newborn,
  familyPortrait,
  graduation,
  anniversary,
  corporateEvents
}

EventType eventTypeFromString(String role) {
  switch (role.toLowerCase()) {
    case 'wedding':
      return EventType.wedding;
    case 'wave the date':
      return EventType.saveTheDate;
    case 'birthday':
      return EventType.birthday;
    case 'engagement':
      return EventType.engagement;
    case 'house warming':
      return EventType.houseWarming;
    case 'haldi':
      return EventType.haldi;
    case 'sangeet':
      return EventType.sangeet;
    case 'reception':
      return EventType.reception;
    case 'baby shower':
      return EventType.babyShower;
    case 'vishu':
      return EventType.vishu;
    case 'onam':
      return EventType.onam;
    case 'maternity':
      return EventType.maternity;
    case 'newborn':
      return EventType.newborn;
    case 'family portrait':
      return EventType.familyPortrait;
    case 'graduation':
      return EventType.graduation;
    case 'anniversary':
      return EventType.anniversary;
    case 'corporate events':
      return EventType.corporateEvents;
    default:
      throw Exception('Invalid user role: $role');
  }
}

extension EventTypeExtension on EventType {
  String get name {
    switch (this) {
      case EventType.wedding:
        return 'Wedding';
      case EventType.saveTheDate:
        return 'Save the date';
      case EventType.birthday:
        return 'Birthday';
      case EventType.engagement:
        return 'Engagement';
      case EventType.houseWarming:
        return 'House warming';
      case EventType.haldi:
        return 'Haldi';
      case EventType.sangeet:
        return 'Sangeet';
      case EventType.reception:
        return 'Reception';
      case EventType.babyShower:
        return 'Baby shower';
      case EventType.vishu:
        return 'Vishu';
      case EventType.onam:
        return 'Onam';
      case EventType.maternity:
        return 'Maternity';
      case EventType.newborn:
        return 'Newborn';
      case EventType.familyPortrait:
        return 'Family portrait';
      case EventType.graduation:
        return 'Graduation';
      case EventType.anniversary:
        return 'Anniversary';
      case EventType.corporateEvents:
        return 'Corporate events';
    }
  }
}
