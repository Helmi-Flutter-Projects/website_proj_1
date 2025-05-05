import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class SkillsTab extends StatelessWidget {
  SkillsTab({super.key});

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
                        child: Image.asset(skillList[index].imagePath))));
          },
        ),
      ),
    );
  }
}

class Skill {
  final String name;
  final String imagePath;

  Skill(this.name, this.imagePath);
}
