class Skill {
  final String name;
  final String imagePath;
  late bool observed;

  Skill(this.name, this.imagePath) {
    observed = false;
  }

  bool getObserved() {
    return observed;
  }

  void setObserved() {
    observed = !observed;
  }
}

final List<Skill> skillList = [
  Skill('Python', 'assets/skills/python.png'),
  Skill('Java', 'assets/skills/java.png'),
  Skill('C#', 'assets/skills/c-sharp.png'),
  Skill('C++', 'assets/skills/c-.png'),
  Skill('Git', 'assets/skills/git_icon.png'),
  Skill('HTML', 'assets/skills/html.png'),
  Skill('CSS', 'assets/skills/css.png'),
  Skill('PostgreSQL', 'assets/skills/postgre.png'),
  Skill('SQL', 'assets/skills/sql_icon.png'),
  Skill('Visual Studio', 'assets/skills/visual-basic.png'),
  Skill('Unity', 'assets/skills/unity.png'),
  Skill('Ren\'Py', 'assets/skills/renpy.png'),
  Skill('Flutter', 'assets/skills/flutter.png'),
  Skill('Dart', 'assets/skills/dart.png'),
];
