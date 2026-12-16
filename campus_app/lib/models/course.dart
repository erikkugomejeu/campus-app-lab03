class Course {
  final String id;
  final String code;
  final String title;
  final String instructor;
  final String description;

  const Course({
    required this.id,
    required this.code,
    required this.title,
    required this.instructor,
    required this.description,
  });
}

const sampleCourses = <Course>[
  Course(
    id: 'mobprog',
    code: 'CS-301',
    title: 'Mobile App Development',
    instructor: 'Prof. Santos',
    description: 'Build cross-platform mobile apps with Flutter, forms, and routing.',
  ),
  Course(
    id: 'dbms',
    code: 'CS-204',
    title: 'Database Systems',
    instructor: 'Prof. Reyes',
    description: 'Relational schemas, normalization, indexing, and SQL queries.',
  ),
  Course(
    id: 'netsec',
    code: 'IT-302',
    title: 'Computer Networks & Security',
    instructor: 'Prof. Lim',
    description: 'TCP/IP, routing protocols, wireless security, and packet analysis.',
  ),
  Course(
    id: 'algo',
    code: 'CS-202',
    title: 'Data Structures & Algorithms',
    instructor: 'Prof. Cruz',
    description: 'Trees, graphs, sorting, hashing, and asymptotic complexity.',
  ),
  Course(
    id: 'os',
    code: 'CS-208',
    title: 'Operating Systems',
    instructor: 'Prof. Mendoza',
    description: 'Process scheduling, concurrency, memory management, and file systems.',
  ),
  Course(
    id: 'hci',
    code: 'IT-206',
    title: 'Human-Computer Interaction',
    instructor: 'Prof. Aquino',
    description: 'Usability principles, wireframing, accessibility, and interactive UI.',
  ),
];

Course? findCourseById(String id) {
  for (final course in sampleCourses) {
    if (course.id == id) return course;
  }
  return null;
}