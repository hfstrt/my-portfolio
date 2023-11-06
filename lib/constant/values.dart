import 'package:portfolio/model/EducationModel.dart';
import 'package:portfolio/model/ExprienceModel.dart';
import 'package:portfolio/model/ProjectModel.dart';
import 'package:portfolio/model/forClient.dart';
import 'package:portfolio/model/numberOfProject.dart';
import 'package:portfolio/model/skillModel.dart';

class ValueClass {
// Home section

  static const String name = "ANKIT KUMAR";
  static const String intro = "Hey it's me";
  static const String myPes = "I Am ";
  static const String myFlutter = "A Flutter Developer";
  static const String myAndroid = "An Android Developer";
  static const String myHomePhotoUrl = "An Android Developer";
  static const String curser = "|";
  static const String avaterUrl = 'assets/images/avater.png';

  // home skill

  static List<SkillModel> mainSkill = [
    SkillModel(
      icon: 'assets/icon/android.svg',
      fieldName: "Android",
      fieldDiscrption:
          "Strong understanding of Android SDK and different versions of Android.\nProficiency in Java and/or Kotlin programming languages for Android development.\nExperience in integrating RESTful APIs and third-party libraries into Android applications.",
    ),
    SkillModel(
        icon: 'assets/icon/flutter.svg',
        fieldName: "Flutter",
        fieldDiscrption:
            "Proficient in building cross-platform applications using Flutter framework.\nExperience in designing and implementing UI components in Flutter.\nKnowledge of state management techniques like Provider, Getx or Bloc."),
    SkillModel(
        icon: 'assets/icon/firebase.svg',
        fieldName: "Firebase",
        fieldDiscrption:
            "Knowledge of integrating Firebase services such as Firebase Authentication, Realtime Database, Cloud Firestore, and Cloud Functions into mobile applications."),
  ];

  // About section
  static const String aboutImage = 'assets/images/avater.png';
  static const String myBio =
      "👨‍💻 Android and Flutter Developer with a passion for crafting innovative and efficient mobile applications. 🚀 Committed to delivering high-quality user experiences through clean and maintainable code. 💡 Proficient in leveraging the power of Android and Flutter frameworks to create seamless, cross-platform applications. 🌐 Experienced in developing user-friendly interfaces, integrating APIs, and implementing complex functionalities. 📱 Dedicated to staying updated with the latest trends and technologies in the rapidly evolving world of mobile development. 🎯 Constantly seeking new challenges and opportunities to contribute to the advancement of the digital landscape.";

  static const String myPassion = "A Passionate Developer Who Loves to code";
  static const String myAboutPhotoUrl = "An Android Developer";

// number of skill list
  static List<NumberOfProject> numberOfProject = [
    NumberOfProject(total: "15+", firestTitle: "Android", secondTitle: "Base"),
    NumberOfProject(total: "5+", firestTitle: "Firebase", secondTitle: "Base"),
    NumberOfProject(total: "8+", firestTitle: "SQLite", secondTitle: "Base"),
    NumberOfProject(total: "7+", firestTitle: "Flutter", secondTitle: "Base"),
  ];

  // skill section
  static const String aboutMySkills =
      "I Work Hard To Improve My Skills Regularly";
  static const String aboutMySurvice = "What I Do For My Clients";

  //  education section
  static const String aboutMySomeSkillOrEducation =
      "Hear Is My Education And Experience";

  static final List<EdecuationModel> education = [
    EdecuationModel(
      educationName: "Graduation",
      instutedName: "From Chandigarh University",
      educationDiscrption: "Branch BCA(Bachelor of Computer Applications)",
    ),
    EdecuationModel(
      educationName: "Intermediate",
      instutedName: "From Bhagwan Sri Suriya Narayan Inter College",
      educationDiscrption: "Branch Math with Science",
    ),
  ];

  static final List<ExperienceModel> experience = [
    ExperienceModel(
        fieldName: "Android Developer",
        fieldDiscrption:
            "I've been working with Android since I joined Collage, and my last project of collages is built in Android.",
        fieldExperience: "1 year"),
    ExperienceModel(
        fieldName: "Flutter Developer",
        fieldDiscrption:
            "I've been working with Flutter since I left my Collage.",
        fieldExperience: "6 month"),
  ];

// project section
  static const String project = "Project";
  static const String projectDic =
      "Here is the My Some project build using Android and Flutter.";

  static final List<ProjectModel> projectList = [
    ProjectModel(
        projectName: "News App",
        projectImage: 'assets/images/news.jpg',
        projectDiscription:
            "The objective of this assignment is to build an Android app that allows users to search and browse news articles from different sources.",
        projectGitUrl: "https://github.com/ankit3r/News-App",
        projectVideoUrl:
            "https://drive.google.com/file/d/1c-aazruAFd6et7SBKBqoA-xuHyaUp-Jr/view?usp=drive_link"),
    ProjectModel(
        projectName: "Movie App",
        projectImage: 'assets/images/movie.jpg',
        projectDiscription:
            "This is an Android application built using Kotlin programming language to display popular movies and TV shows from The Movie Database (TMDb) API.",
        projectGitUrl: "https://github.com/ankit3r/MyMovie",
        projectVideoUrl:
            "https://drive.google.com/file/d/1c-aazruAFd6et7SBKBqoA-xuHyaUp-Jr/view?usp=drive_link"),
    ProjectModel(
      projectName: "shop manager App",
      projectImage: 'assets/images/shop.jpg',
      projectDiscription:
          "My Shop Manager is an Android application designed to help shop owners manage their inventory easily. The app uses a Room database to store and manage shop item lists. Users can also convert the Room database data into a PDF format. Additionally, the app keeps track of the item history and displays the available items. Users can also search for specific items using the app's search functionality.",
      projectGitUrl: "https://github.com/ankit3r/my-shop-manager",
    ),
    ProjectModel(
      projectName: "Reflexionai Assignment",
      projectImage: 'assets/images/re.jpg',
      projectDiscription:
          "This assignment given by Reflexion.Ai\nThis is an Android application created using Kotlin which has three fragments. The first fragment displays data from an API using Retrofit and stores it in the RoomDB. On scrolling at the end of the list, the second API is called and its data is displayed. Each card will have a delete and favorite button. The second fragment will show only your favorite data cards. The third fragment will have a static user profile.",
      projectGitUrl: "https://github.com/ankit3r/reflexionai_assignment",
    ),
    ProjectModel(
        projectName: "Ren a Bike",
        projectImage: 'assets/images/rent.png',
        projectDiscription:
            "The Rent-a-Bike app is a mobile application built using the Flutter framework. It allows users to rent bikes and manage their rentals conveniently.",
        projectGitUrl: "https://github.com/ankit3r/rent_a_bike",
        projectVideoUrl:
            "https://drive.google.com/file/d/1cAB9e427xKFq8F08MPOn6BNpb1aE6fLM/view?usp=drive_link"),
  ];

  // Contact section

  static const String contact = "Contact";
  static const String contactDis = "You can contact me through these contacts.";

  // copyrite section
  static const String copyrite = "Copyright © 2023 Ankit Kumar";

  // For my Client

  static List<ForMyClient> myClientList = [
    ForMyClient(
      title: 'Custom Mobile App',
      discription:
          'Develop custom, high-quality Flutter and Android applications tailored to your client\'s specific requirements and business needs.',
      icon: 'assets/icon/phone.svg',
    ),
    ForMyClient(
      title: 'Cross-Platform Development',
      discription:
          'Utilize Flutter to build cross-platform applications that work seamlessly on both Android and iOS devices, saving time and resources for your clients.',
      icon: 'assets/icon/cross.svg',
    ),
    ForMyClient(
      title: 'UI/UX Design Services',
      discription:
          'Offer UI/UX design services to create visually appealing and user-friendly interfaces for mobile applications, ensuring a positive user experience.',
      icon: 'assets/icon/ui.svg',
    ),
    ForMyClient(
      title: 'Backend Integration',
      discription:
          'Assist clients in integrating backend services, APIs, and databases to ensure smooth data management and synchronization between the mobile app and server.',
      icon: 'assets/icon/backend.svg',
    ),
    ForMyClient(
      title: 'Maintenance and Support',
      discription:
          'Offer ongoing maintenance and support services to address any issues, implement updates, and ensure the smooth operation of the applications over time.',
      icon: 'assets/icon/support.svg',
    ),
  ];

  // social media svg
  static const String linkdin = 'assets/icon/linkdin.svg';
  static const String git = 'assets/icon/github.svg';
  static const String instra = 'assets/icon/instra.svg';

  // social media link
  static const String linkdinUrl =
      'https://www.linkedin.com/in/ankit-kumar-9465541b5/';
  static const String gitUrl = 'https://github.com/ankit3r';
  static const String instraUrl = 'https://www.instagram.com/lover.ankit.sid/';

  // resume folder link
  static const String resumeFolder =
      "https://drive.google.com/drive/folders/1dF_w3lgoj80bVq5O5jrlRIppOwck0bQW?usp=sharing";
}
