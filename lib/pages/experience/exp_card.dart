import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';
import 'package:website_proj_1/pages/experience/content/exp_company.dart';
import 'package:website_proj_1/pages/experience/content/exp_dates.dart';
import 'package:website_proj_1/pages/experience/content/exp_description.dart';
import 'package:website_proj_1/pages/experience/content/exp_location.dart';
import 'package:website_proj_1/pages/experience/content/exp_title.dart';
import 'package:website_proj_1/pages/experience/exp_class.dart';

class ExperienceCard extends StatelessWidget {
  final Experience myExp;
  const ExperienceCard({super.key, required this.myExp});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      decoration: expBackground,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 36,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // spacing: 12,
                  spacing: (currentWidth < mobileWidth) ? 6 : 12,
                  children: [
                    // Title
                    ExpTitle(title: myExp.title),
                    // Company
                    ExpCompany(company: myExp.company),
                    (currentWidth < mobileWidth)
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 6,
                            children: [
                              // Location
                              ExpLocation(city: myExp.city, state: myExp.state),
                              // Dates
                              ExpDates(
                                  startDate: myExp.startDate,
                                  endDate: myExp.endDate)
                            ],
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Location
                              ExpLocation(city: myExp.city, state: myExp.state),
                              // Dates
                              ExpDates(
                                  startDate: myExp.startDate,
                                  endDate: myExp.endDate)
                            ],
                          )
                  ],
                ),
                // Description
                ExpDescription(description: myExp.description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
