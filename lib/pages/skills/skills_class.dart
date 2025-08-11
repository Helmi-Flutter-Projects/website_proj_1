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

final List<Skill> progLangList = [
  Skill('Python', 'assets/skills/python.png'),
  Skill('Java', 'assets/skills/java.png'),
  Skill('C#', 'assets/skills/c-sharp.png'),
  Skill('C++', 'assets/skills/c-.png'),
  Skill('Dart', 'assets/skills/dart.png'),
];

final List<Skill> webAppsList = [
  Skill('Flutter', 'assets/skills/flutter.png'),
  Skill('Figma', 'assets/skills/figma.png'),
  Skill('HTML', 'assets/skills/html.png'),
  Skill('CSS', 'assets/skills/css.png'),
];

final List<Skill> gameDesList = [
  Skill('Unity', 'assets/skills/unity.png'),
  Skill('Ren\'Py', 'assets/skills/renpy.png'),
  Skill('Blender', 'assets/skills/blender.png'),
  Skill('Krita', 'assets/skills/krita.png'),
];

final List<Skill> otherSkillsList = [
  Skill('Git', 'assets/skills/git_icon.png'),
  Skill('GitHub', 'assets/skills/github.png'),
  Skill('SQL', 'assets/skills/sql_icon.png'),
  Skill('PostgreSQL', 'assets/skills/postgre.png'),
];
