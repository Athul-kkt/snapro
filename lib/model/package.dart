class Package {
  final String eventName;
  final String price;
  final String description;
  final String mainImageUrl;
  final List<String> subImageUrls;
  final Map<String, List<String>> deliverables;
  final List<Map<String, Map<String, String>>> included;
  final List<Map<String, Map<String, String>>> addOn;

  Package({
    required this.eventName,
    required this.price,
    required this.description,
    required this.mainImageUrl,
    required this.subImageUrls,
    required this.deliverables,
    required this.included,
    required this.addOn,
  });
}

List<Package> packages = [
  Package(
    eventName: 'Basic Wedding Package',
    price: '30,000',
    description:
        "This comprehensive package includes a complimentary 'Save the Date' service, with additional charges applicable if needed. The photography deliverables are designed to beautifully capture every aspect of your wedding celebrations. You will receive both raw and edited high-resolution images of your wedding ceremony, along with photos from the pre-wedding reception and wedding eve party function.",
    deliverables: {
      'Photography Output': [
        'Wedding Photos',
        'Wedding Eve Party Function Photos (Raw and Edited)',
        'Candid Photos',
        '40 Leaf Wedding Album (1)',
        'Mini Album',
        'Album Bag',
        'Calendar',
        'Photo Frame',
        'Reel Video (Optional)',
        'Live Photo Sharing (Depending on Network Availability)'
      ],
      'Terms and Conditions': [
        'Additional charges will apply for any additional services or requirements.',
        '⁠Advance payment is required to confirm the booking and avoid last-minute rush.',
        '⁠Advance Payment: Any amount is accepted as advance to secure the booking.',
        '⁠Album Creation: Design will be provided after selection of photos within a maximum of 20 days.',
        '⁠Album Selection Process: Must be completed within 6 months to avoid loss of files and other accidental issues',
        '⁠Delivery Timeline: Final videos and album will be delivered togather. ',
        '⁠Quality and Style: AKHIL KKT reserves the right to maintain its artistic style and quality standards.',
        'Equipment Failure: In case of equipment failure, AKHIL KKT will make reasonable efforts to replace or repair equipment.',
        'Force Majeure: AKHIL KKT is not liable for unforeseen circumstances beyond its control.'
      ]
    },
    mainImageUrl:
        'https://drive.google.com/file/d/1z32VCA8M2GjTmfFo5OOZRNC_mzeGno4b/view?usp=drive_link',
    subImageUrls: [
      'https://drive.google.com/file/d/1z32VCA8M2GjTmfFo5OOZRNC_mzeGno4b/view?usp=drive_link',
      'https://drive.google.com/file/d/1z32VCA8M2GjTmfFo5OOZRNC_mzeGno4b/view?usp=drive_link',
      'https://drive.google.com/file/d/1z32VCA8M2GjTmfFo5OOZRNC_mzeGno4b/view?usp=drive_link'
    ],
    included: [
      {
        'Venue': {
          'imageUrl': 'https://example.com/venue.jpg',
          'description': 'A beautiful seaside venue with stunning views.',
        }
      },
      {
        'Catering': {
          'imageUrl': 'https://example.com/catering.jpg',
          'description': 'Gourmet catering with a variety of menu options.',
        }
      },
      {
        'Photography': {
          'imageUrl': 'https://example.com/photography.jpg',
          'description': 'Professional photography capturing every moment.',
        }
      },
    ],
    addOn: [
      {
        'Live Band': {
          'imageUrl': 'https://example.com/liveband.jpg',
          'description':
              'A live band to entertain your guests throughout the event.',
        }
      },
      {
        'Fireworks Display': {
          'imageUrl': 'https://example.com/fireworks.jpg',
          'description': 'A spectacular fireworks display to end the night.',
        }
      },
    ],
  ),
  Package(
    eventName: 'Wedding combo package',
    price: '45,000',
    description:
        "This package includes a complimentary 'Save the Date' service, with additional charges applicable if necessary.\nFor each key event, a dedicated photographer will be present: one photographer for the pre-wedding event, two photographers for the wedding ceremony, and one photographer for the reception.",
    deliverables: {
      'Photography Output': [
        'Wedding Photos',
        'Wedding Eve Party Function Photos (Raw and Edited)',
        'Candid Photos',
        '40 Leaf Wedding Album (1)',
        'Mini Album',
        'Album Bag',
        'Calendar',
        'Photo Frame',
        'Reel Video (Optional)',
        'Live Photo Sharing (Depending on Network Availability)'
      ],
      'Terms and Conditions': [
        'Additional charges will apply for any additional services or requirements.',
        '⁠Advance payment is required to confirm the booking and avoid last-minute rush.',
        '⁠Advance Payment: Any amount is accepted as advance to secure the booking.',
        '⁠Album Creation: Design will be provided after selection of photos within a maximum of 20 days.',
        '⁠Album Selection Process: Must be completed within 6 months to avoid loss of files and other accidental issues',
        '⁠Delivery Timeline: Final videos and album will be delivered togather. ',
        '⁠Quality and Style: AKHIL KKT reserves the right to maintain its artistic style and quality standards.',
        'Equipment Failure: In case of equipment failure, AKHIL KKT will make reasonable efforts to replace or repair equipment.',
        'Force Majeure: AKHIL KKT is not liable for unforeseen circumstances beyond its control.'
      ]
    },
    mainImageUrl:
        'https://drive.google.com/file/d/1qs-AYEVO53Ia7GOYB2XbqyiC-Xjbay6B/view?usp=drive_link',
    subImageUrls: [
      'https://drive.google.com/file/d/1qs-AYEVO53Ia7GOYB2XbqyiC-Xjbay6B/view?usp=drive_link',
      'https://drive.google.com/file/d/1qs-AYEVO53Ia7GOYB2XbqyiC-Xjbay6B/view?usp=drive_link',
      'https://drive.google.com/file/d/1qs-AYEVO53Ia7GOYB2XbqyiC-Xjbay6B/view?usp=drive_link'
    ],
    included: [
      {
        'Conference Room': {
          'imageUrl': 'https://example.com/conferenceroom.jpg',
          'description': 'A state-of-the-art conference room for meetings.',
        }
      },
      {
        'Accommodation': {
          'imageUrl': 'https://example.com/accommodation.jpg',
          'description': 'Luxury accommodation for all attendees.',
        }
      },
      {
        'Team Building Activities': {
          'imageUrl': 'https://example.com/teambuilding.jpg',
          'description': 'Fun and engaging team building activities.',
        }
      },
    ],
    addOn: [
      {
        'Golf Session': {
          'imageUrl': 'https://example.com/golf.jpg',
          'description': 'An exclusive golf session at a nearby course.',
        }
      },
      {
        'Spa Treatment': {
          'imageUrl': 'https://example.com/spa.jpg',
          'description': 'Relaxing spa treatments to rejuvenate the team.',
        }
      },
    ],
  ),
  Package(
    eventName: 'Birthday Party Package',
    price: '5,000',
    description: "",
    deliverables: {
      'Photography Output': [
        'Wedding Photos',
        'Wedding Eve Party Function Photos (Raw and Edited)',
        'Candid Photos',
        '40 Leaf Wedding Album (1)',
        'Mini Album',
        'Album Bag',
        'Calendar',
        'Photo Frame',
        'Reel Video (Optional)',
        'Live Photo Sharing (Depending on Network Availability)'
      ],
      'Terms and Conditions': [
        'Additional charges will apply for any additional services or requirements.',
        '⁠Advance payment is required to confirm the booking and avoid last-minute rush.',
        '⁠Advance Payment: Any amount is accepted as advance to secure the booking.',
        '⁠Album Creation: Design will be provided after selection of photos within a maximum of 20 days.',
        '⁠Album Selection Process: Must be completed within 6 months to avoid loss of files and other accidental issues',
        '⁠Delivery Timeline: Final videos and album will be delivered togather. ',
        '⁠Quality and Style: AKHIL KKT reserves the right to maintain its artistic style and quality standards.',
        'Equipment Failure: In case of equipment failure, AKHIL KKT will make reasonable efforts to replace or repair equipment.',
        'Force Majeure: AKHIL KKT is not liable for unforeseen circumstances beyond its control.'
      ]
    },
    mainImageUrl:
        'https://drive.google.com/file/d/1wYSd4WzxipnFd5D9z6Rpt5weqkWvycPM/view?usp=drive_link',
    subImageUrls: [
      'https://drive.google.com/file/d/1wYSd4WzxipnFd5D9z6Rpt5weqkWvycPM/view?usp=drive_link',
      'https://drive.google.com/file/d/1wYSd4WzxipnFd5D9z6Rpt5weqkWvycPM/view?usp=drive_link',
      'https://drive.google.com/file/d/1wYSd4WzxipnFd5D9z6Rpt5weqkWvycPM/view?usp=drive_link'
    ],
    included: [
      {
        'Party Hall': {
          'imageUrl': 'https://example.com/partyhall.jpg',
          'description': 'A vibrant party hall with decorations and lighting.',
        }
      },
      {
        'Cake': {
          'imageUrl': 'https://example.com/cake.jpg',
          'description': 'A custom-designed cake to match your theme.',
        }
      },
      {
        'DJ Services': {
          'imageUrl': 'https://example.com/dj.jpg',
          'description': 'A professional DJ to keep the party lively.',
        }
      },
    ],
    addOn: [
      {
        'Photo Booth': {
          'imageUrl': 'https://example.com/photobooth.jpg',
          'description': 'A fun photo booth with props and instant prints.',
        }
      },
      {
        'Magician': {
          'imageUrl': 'https://example.com/magician.jpg',
          'description':
              'A magician to entertain guests with tricks and illusions.',
        }
      },
    ],
  ),
];
