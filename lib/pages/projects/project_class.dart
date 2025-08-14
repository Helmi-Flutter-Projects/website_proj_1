class Project {
  final String? title;
  final String? description;
  final List<String>? used;
  final String? scheme;
  final String? host;
  final String? path;

  Project({
    this.title = "Project Name",
    this.description = "Description",
    this.used = const ["Used tech"],
    this.scheme = "scheme",
    this.host = "host",
    this.path = "path",
  });
}

final List<Project> projList = [
  Project(
    title: "Character Controller",
    description:
        "Created a custom character controller in the Unity engine. Uses a state machine to allow for easier debugging and better organization. Player can walk, run, sprint, jump, and walk on wall surfaces.",
    used: [
      "C#",
      "Unity",
      "Git",
      "GitHub",
    ],
    scheme: "https",
    host: "alerio.itch.io",
    path: "/custom-controller-1",
  ),
  Project(
    title: "Inventory System",
    description:
        "Developed an inventory system that allows switching items between different inventories. \nUses scriptable objects in Unity.",
    used: [
      "C#",
      "Unity",
      "Git",
      "GitHub",
    ],
    scheme: "https",
    host: "alerio.itch.io",
    path: "/inventory-system-1",
  ),
  Project(
    title: "Portfolio Website",
    description:
        "This website is also a project. Made to familiarize myself with Dart, Flutter and Figma. It is being hosted on GitHub Pages.",
    used: [
      "Dart",
      "Flutter",
      "Figma",
      "Git",
      "GitHub",
    ],
    scheme: "https",
    host: "helmidh1.github.io",
    path: "/",
  ),
];
