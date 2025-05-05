import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class SkillsTab extends StatefulWidget {
  const SkillsTab({super.key});

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  bool isHoveringLeft = false;
  bool isHoveringRight = false;

  final List<Skill> skillList = [
    Skill('python', 'assets/skills/python.png'),
    Skill('Java', 'assets/skills/java.png'),
    Skill('C++', 'assets/skills/c-.png'),
    Skill('C#', 'assets/skills/c-sharp.png'),
    Skill('HTML', 'assets/skills/html.png'),
    Skill('CSS', 'assets/skills/css.png'),
    Skill('PostgreSQL', 'assets/skills/postgre.png'),
    Skill('SQL', 'assets/skills/sql.png'),
    Skill('Unity', 'assets/skills/unity.png'),
    Skill('Visual Studio', 'assets/skills/visual-basic.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimationLimiter(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 1,
            crossAxisCount: 4,
            crossAxisSpacing: 50,
            mainAxisSpacing: 50,
          ),
          itemCount: skillList.length,
          padding: const EdgeInsets.all(50),
          physics: BouncingScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            // return Image.asset(skillList[index].imagePath);
            return AnimationConfiguration.staggeredGrid(
                position: index,
                columnCount: 4,
                child: SlideAnimation(
                    delay: Duration(milliseconds: 200),
                    duration: Duration(milliseconds: 500),
                    child: FadeInAnimation(
                        delay: Duration(milliseconds: 200),
                        duration: Duration(milliseconds: 500),
                        child: MouseRegion(
                            cursor: SystemMouseCursors.basic,
                            onEnter: (event) => {
                                  setState(() {
                                    skillList[index].setObserved();
                                  })
                                },
                            onExit: (event) => {
                                  setState(() {
                                    skillList[index].setObserved();
                                  })
                                },
                            child: Stack(
                              alignment: Alignment(0, 2.75),
                              // alignment: skillList[index].observed
                              //     ? Alignment(0, 1.5)
                              //     : Alignment(0, 2.75),
                              clipBehavior: Clip.antiAliasWithSaveLayer,
                              children: <Widget>[
                                Image.asset(skillList[index].imagePath),
                                AnimatedPositioned(
                                  duration: Duration(milliseconds: 200),
                                  bottom:
                                      skillList[index].getObserved() ? 0 : -100,
                                  child: Container(
                                    height: 80,
                                    width: 300,
                                    color: Colors.blue,
                                  ),
                                )
                              ],
                            )))));
            // child: Image.asset(skillList[index].imagePath)))));
          },
        ),
      ),
    );
  }
}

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
