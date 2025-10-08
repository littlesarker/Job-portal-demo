// class Job {
//   final int id;
//   final String title;
//   final String company;
//   final String location;
//   final String salary;
//   final String description;
//
//
//   Job({
//     required this.id,
//     required this.title,
//     required this.company,
//     required this.location,
//     required this.salary,
//     required this.description,
//   });
//
//
//   factory Job.fromJson(Map<String, dynamic> json) {
//     return Job(
//       id: json['id'] as int,
//       title: json['title']?.toString() ?? '',
//       company: json['company']?.toString() ?? json['brand']?.toString() ?? 'Company',
//       location: json['location']?.toString() ?? 'Unknown',
//       salary: json['salary']?.toString() ?? 'Negotiable',
//       description: json['description']?.toString() ?? '',
//     );
//   }
//
//
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'title': title,
//       'company': company,
//       'location': location,
//       'salary': salary,
//       'description': description,
//     };
//   }
// }



class Job {
  final String id;
  final String title;
  final String description;
  final String company;
  final String location;
  final int salaryFrom;
  final int salaryTo;
  final String employmentType;
  final String applicationDeadline;
  final String contact;
  final String jobCategory;

  Job({
    required this.id,
    required this.title,
    required this.description,
    required this.company,
    required this.location,
    required this.salaryFrom,
    required this.salaryTo,
    required this.employmentType,
    required this.applicationDeadline,
    required this.contact,
    required this.jobCategory,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      company: json['company'] ?? '',
      location: json['location'] ?? '',
      salaryFrom: json['salary_from'] ?? 0,
      salaryTo: json['salary_to'] ?? 0,
      employmentType: json['employment_type'] ?? '',
      applicationDeadline: json['application_deadline'] ?? '',
      contact: json['contact'] ?? '',
      jobCategory: json['job_category'] ?? '',
    );
  }

  String get salary => "\$${salaryFrom.toString()} - \$${salaryTo.toString()}";

  /// ✅ Convert Job to Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'company': company,
      'location': location,
      'salary': salary,
      'description': description,
    };
  }

  /// ✅ Convert Map from SQLite to Job
  factory Job.fromMap(Map<String, dynamic> map) {
    return Job(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      company: map['company'] ?? '',
      location: map['location'] ?? '',
      salaryFrom: 0, // optional: you can parse salaryFrom from salary string
      salaryTo: 0,
      description: map['description'] ?? '',
      employmentType: '',
      applicationDeadline: '',
      contact: '',
      jobCategory: '',
    );
  }
}

