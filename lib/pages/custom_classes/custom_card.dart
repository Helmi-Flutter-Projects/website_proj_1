class CustomCard {
  final String name;
  final String description;
  // final String imgPath;
  late bool observed;

  // CustomCard(this.name, this.imgPath) {
  CustomCard(this.name, this.description) {
    observed = false;
  }

  bool getObserved() {
    return observed;
  }

  String getName() {
    return name;
  }

  String getDescription() {
    return description;
  }

  // String getImgPath() {
  //   return imgPath;
  // }

  void setObserved() {
    observed = !observed;
  }
}

final List<CustomCard> projectList = [
  CustomCard(
    'Flutter/Dart - Frontend Development',
    "This website! Made the entire thing using Flutter and Dart.",
  ),
  CustomCard(
    'Unity - Custom Character Controller',
    "A custom character controller made using the Unity engine. It implements a state machine, verlet integration, and walking on surfaces.",
  ),
  CustomCard(
    'Ren\'Py Games',
    "Some games I made using the Ren'Py game engine, which focuses on creating visual novels.",
  ),
];
