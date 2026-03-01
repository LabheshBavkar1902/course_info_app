import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const CourseApp());
}

class CourseApp extends StatelessWidget {
  const CourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ContactScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Courses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_phone),
            label: "Contact",
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "Cybersecurity",
      "icon": Icons.security,
      "color": Colors.blue,
      "description":
"Cybersecurity & Ethical Hacking Master Program\n\n"
"This course is designed to make you job-ready in the field of cybersecurity.\n\n"
"Core Modules:\n"
"- Networking Fundamentals\n"
"- Linux & Kali Linux\n"
"- Ethical Hacking\n"
"- Vulnerability Assessment\n"
"- Penetration Testing\n"
"- Web & Network Security\n"
"- Cyber Crime Investigation\n\n"
"Practical Training with Live Projects\n"
"Industry Recognized Certificate\n"
"100% Placement Assistance\n\n"
"Duration: 3 Months\n"
"Mode: Online / Offline",
    },
    {
      "title": "Data Science",
      "icon": Icons.bar_chart,
      "color": Colors.orange,
      "description":
"Data Science Professional Program\n\n"
"Become a data-driven professional by learning how to analyze, visualize, and interpret data.\n\n"
"Core Modules:\n"
"- Python Programming\n"
"- Data Analysis with Pandas & NumPy\n"
"- Data Visualization\n"
"- Statistics for Data Science\n"
"- Machine Learning Basics\n"
"- Real-World Case Studies\n\n"
"Tools Covered:\n"
"- Python\n"
"- Jupyter Notebook\n"
"- Excel\n"
"- Power BI (Basics)\n\n"
"Hands-on Projects & Capstone Assignment\n"
"Industry Certification\n"
"Placement Assistance Available\n\n"
"Duration: 4 Months\n"
"Mode: Online / Offline",
    },
    {
      "title": "Artificial Intelligence",
      "icon": Icons.psychology,
      "color": Colors.purple,
      "description":
"Artificial Intelligence & Deep Learning Program\n\n"
"Learn how intelligent systems are built using AI and deep learning technologies.\n\n"
"Core Modules:\n"
"- Introduction to AI\n"
"- Machine Learning Algorithms\n"
"- Neural Networks\n"
"- Deep Learning\n"
"- Natural Language Processing\n"
"- Computer Vision Basics\n\n"
"Tools & Frameworks:\n"
"- Python\n"
"- TensorFlow\n"
"- Keras\n"
"- Scikit-Learn\n\n"
"Real AI Projects & Model Building\n"
"Certification Included\n"
"Placement Support Provided\n\n"
"Duration: 4 Months\n"
"Mode: Online / Offline",
    },
    {
      "title": "Full Stack",
      "icon": Icons.web,
      "color": Colors.green,
      "description":
"Full Stack Web Development Program\n\n"
"Learn to build complete web applications from frontend to backend.\n\n"
"Frontend Modules:\n"
"- HTML5\n"
"- CSS3\n"
"- JavaScript\n"
"- Responsive Design\n\n"
"Backend Modules:\n"
"- Node.js / Python\n"
"- Database (MySQL / MongoDB)\n"
"- REST APIs\n"
"- Authentication & Deployment\n\n"
"Build Live Projects & Portfolio Website\n"
"Industry Certification\n"
"Placement Assistance Available\n\n"
"Duration: 5 Months\n"
"Mode: Online / Offline",
    },
    {
      "title": "Generative AI",
      "icon": Icons.auto_awesome,
      "color": Colors.red,
      "description":
        "Generative AI & Automation Program\n\n"
        "Learn how modern AI tools generate text, images, and automation workflows.\n\n"
        "Core Modules:\n"
        "- Introduction to Generative AI\n"
        "- Prompt Engineering\n"
        "- ChatGPT & AI Tools Usage\n"
        "- AI Content Creation\n"
        "- Automation with AI\n"
        "- AI for Business & Marketing\n\n"
        "Practical Applications:\n"
        "- AI Resume Building\n"
        "- AI Image Generation\n"
        "- AI Video Creation\n"
        "- Workflow Automation\n\n"
        "Certification Provided\n"
        "Placement & Career Guidance\n\n"
        "Duration: 2 Months\n"
        "Mode: Online / Offline",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            CircleAvatar(
              backgroundImage: AssetImage("assets/logo.png"),
              radius: 16,
            ),
            SizedBox(width: 10),
            Text("LB Academy"),
          ],
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];

          return TweenAnimationBuilder(
            duration: Duration(milliseconds: 500 + (index * 100)),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, double value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 50 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: course["color"],
                  child: Icon(course["icon"], color: Colors.white),
                ),
                title: Text(course["title"],
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(
                        title: course["title"],
                        description: course["description"],
                        color: course["color"],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final Color color;

  const DetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: color),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(description, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  final String phone = "8976695898";

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Us"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.phone),
              label: const Text("Call Now"),
              onPressed: () => _launchURL("tel:$phone"),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.message),
              label: const Text("WhatsApp"),
              onPressed: () => _launchURL(
                  "https://wa.me/91$phone"),
            ),
          ],
        ),
      ),
    );
  }
}