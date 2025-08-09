class Experience {
  final String title;
  final String company;
  final String city;
  final String state;
  final String startDate;
  final String endDate;
  final String description;

  Experience(
      {this.title = "Title",
      this.company = "Company",
      this.city = "City",
      this.state = "State",
      this.startDate = "Start Date",
      this.endDate = "End Date",
      this.description = "Desc"});
}

final List<Experience> expList = [
  Experience(
    title: "Junior Immersive Simulation Technologist",
    company: "Nova Southeastern University (NSU)",
    city: "Davie",
    state: "FL",
    startDate: "Jan 2025",
    endDate: "May 2025",
    description:
        "Assist NSU medical students in the classroom, set up virtual reality headsets, ensure software is up to date, and cataloging equipment.",
  ),
  Experience(
    title: "Data Analyst",
    company: "Hewlett Packard Enterprise (HPE)",
    city: "Remote",
    state: "Remote",
    startDate: "Apr 2024",
    endDate: "Jun 2024",
    description:
        "Created and presented detailed reports and visualizations of large datasets using Python, Jupyter Notebook, Numpy, Pandas, Matplotlib and Seaborn.",
  ),
  Experience(
    title: "Tire Service Technician",
    company: "Discount Tire",
    city: "Davie",
    state: "FL",
    startDate: "Jan 2023",
    endDate: "Mar 2024",
    description:
        "Installed and performed maintenance on tires and wheels including rotations, balancing, repairs, and cleaning.",
  ),
  Experience(
    title: "Student",
    company: "Miami Dade College (MDC)",
    city: "Miami",
    state: "FL",
    startDate: "Jan 2020",
    endDate: "May 2022",
    description:
        "Studied programming and game design under the Miami Animation and Gaming International Complex (MAGIC) program at MDC Wolfson campus.",
  ),
  Experience(
    title: "Jet Engine Mechanic",
    company: "United States Marine Corps",
    city: "Yuma",
    state: "AZ",
    startDate: "Feb 2015",
    endDate: "Dec 2019",
    description:
        "Inspected, maintained, and repaired the F402B engine, while conducting the duties of an enlisted service member.",
  ),
];
