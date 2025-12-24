class ProjectUtils {
  final String image;
  final String title;
  final String subtitle;
  final String? androidLink;
  final String? iosLink;
  final String? webLink;

  ProjectUtils({
    required this.image,
    required this.title,
    required this.subtitle,
    this.androidLink,
    this.iosLink,
    this.webLink,
  });
}

// HOBBY PROJECTS
List<ProjectUtils> hobbyProjectUtils = [
  ProjectUtils(
    image: 'assets/projects/1.png',
    title: 'English Learning App',
    subtitle:
        'This is a comprehensive English learning app for practicing and competing with each other.',
    androidLink: '',
  ),
  ProjectUtils(
    image: 'assets/projects/02.png',
    title: 'English Dictionary App',
    subtitle:
        'This is a dictionary application for English learners to easily look up word definitions.',
    androidLink: '',
    iosLink: "",
  ),
  ProjectUtils(
      image: 'assets/projects/03.png',
      title: 'Pocket Dictionary',
      subtitle:
          'This is a word memorising app to save and play your own words as quizes',
      androidLink: '',
      iosLink: ''),
  ProjectUtils(
    image: 'assets/projects/04.png',
    title: 'Tasbeeh Counter',
    subtitle:
        'This is a simple dzikr counter app for muslims with persistent storage',
    androidLink: '',
  ),
  ProjectUtils(
    image: 'assets/projects/05.png',
    title: 'Todo App',
    subtitle: 'This is a simple task management app with persistent storage',
    androidLink: '',
    iosLink: "",
  ),
  ProjectUtils(
    image: 'assets/projects/06.png',
    title: 'NotePad App',
    subtitle: 'This is a note taking app for MacOS and Android',
    androidLink: '',
    iosLink: '',
  ),
];

// WORK PROJECTS
List<ProjectUtils> workProjectUtils = [
  ProjectUtils(
    image: 'assets/projects/w01.png',
    title: 'English Brain Craft',
    subtitle:
        'This is an English learning app for students to learn English through various methods.',
    androidLink: '',
    iosLink: "",
  ),
  ProjectUtils(
    image: 'assets/projects/w02.png',
    title: 'Online Shop Web App',
    subtitle:
        'This is a responsive online shop web application for car engine oil.',
    webLink: '',
  ),
  ProjectUtils(
    image: 'assets/projects/w03.jpeg',
    title: 'Advertisement Management System',
    subtitle:
        'This is an Advertisement Management System to buy, sell, and manage.',
    webLink: '',
  ),
];
