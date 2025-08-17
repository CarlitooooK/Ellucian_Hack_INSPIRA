import 'package:flutter/material.dart';
import 'package:inspira_app/core/AppColors.dart';

import '../../core/Course.dart';


class CategoryFilter {
  final String name;
  final IconData icon;

  CategoryFilter({required this.name, required this.icon});
}

class CoursesScreens extends StatefulWidget {
  const CoursesScreens({super.key});

  @override
  State<CoursesScreens> createState() => _CoursesScreensState();
}

class _CoursesScreensState extends State<CoursesScreens> {
  String searchTerm = '';
  String selectedCategory = 'Todos';
  String selectedSort = 'Populares';

  final List<CategoryFilter> categories = [
    CategoryFilter(name: 'Todos', icon: Icons.book),
    CategoryFilter(name: 'Programación', icon: Icons.code),
    CategoryFilter(name: 'Diseño', icon: Icons.palette),
    CategoryFilter(name: 'Fotografía', icon: Icons.camera_alt),
    CategoryFilter(name: 'Música', icon: Icons.music_note),
    CategoryFilter(name: 'Matemáticas', icon: Icons.calculate),
    CategoryFilter(name: 'Idiomas', icon: Icons.language),
  ];

  final List<Course> courses = [
    Course(
      id: 1,
      title: 'Flutter Avanzado',
      category: 'Programación',
      lessons: 18,
      progress: 78,
      isEnrolled: true,
    ),
    Course(
      id: 2,
      title: 'Dart Fundamentals',
      category: 'Programación',
      lessons: 12,
      progress: 45,
      isEnrolled: true,
    ),
    Course(
      id: 3,
      title: 'Diseño UI/UX Completo',
      category: 'Diseño',
      lessons: 24,
      progress: 0,
      isEnrolled: false,
    ),
    Course(
      id: 4,
      title: 'React Native Desde Cero',
      category: 'Programación',
      lessons: 32,
      progress: 0,
      isEnrolled: false,
    ),
    Course(
      id: 5,
      title: 'Fotografía Digital Profesional',
      category: 'Fotografía',
      lessons: 16,
      progress: 0,
      isEnrolled: false,
    ),
    Course(
      id: 6,
      title: 'JavaScript Moderno',
      category: 'Programación',
      lessons: 28,
      progress: 0,
      isEnrolled: false,
    ),
    Course(
      id: 7,
      title: 'Teoría Musical Básica',
      category: 'Música',
      lessons: 20,
      progress: 30,
      isEnrolled: true,
    ),
    Course(
      id: 8,
      title: 'Cálculo Diferencial',
      category: 'Matemáticas',
      lessons: 25,
      progress: 0,
      isEnrolled: false,
    ),
    Course(
      id: 9,
      title: 'Inglés Conversacional',
      category: 'Idiomas',
      lessons: 15,
      progress: 60,
      isEnrolled: true,
    ),
  ];

  List<Course> get filteredCourses {
    return courses.where((course) {
      bool matchesSearch = course.title.toLowerCase().contains(searchTerm.toLowerCase());
      bool matchesCategory = selectedCategory == 'Todos' || course.category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case 'Programación':
        return Colors.blue;
      case 'Diseño':
        return Colors.purple;
      case 'Fotografía':
        return Colors.orange;
      case 'Música':
        return Colors.pink;
      case 'Matemáticas':
        return Colors.green;
      case 'Idiomas':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [

            Container(
              color: Colors.white,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Cursos',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[900],
                              ),
                            ),
                            Text(
                              '${filteredCourses.length} cursos',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),


                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: TextField(
                            onChanged: (value) => setState(() => searchTerm = value),
                            decoration: InputDecoration(
                              hintText: 'Buscar cursos...',
                              prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.all(16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Column(
                      children: [

                        SizedBox(
                          height: 45,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: categories.length,
                            itemBuilder: (context, index) {
                              final category = categories[index];
                              bool isSelected = selectedCategory == category.name;

                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: FilterChip(
                                  selected: isSelected,
                                  label: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        category.icon,
                                        size: 16,
                                        color: isSelected ? Colors.white : Colors.grey[600],
                                      ),
                                      const SizedBox(width: 6),
                                      Text(category.name),
                                    ],
                                  ),
                                  onSelected: (selected) {
                                    setState(() => selectedCategory = category.name);
                                  },
                                  selectedColor: AppColors.accentColor,
                                  backgroundColor: AppColors.textColor,
                                  labelStyle: TextStyle(
                                    color: isSelected ? Colors.white : Colors.grey[600],
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Sort Filter
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DropdownButton<String>(
                            value: selectedSort,
                            isExpanded: true,
                            underline: Container(),
                            items: ['Populares', 'Más recientes', 'En progreso', 'Completados']
                                .map((sort) => DropdownMenuItem(
                              value: sort,
                              child: Text(sort),
                            ))
                                .toList(),
                            onChanged: (value) => setState(() => selectedSort = value!),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Course List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filteredCourses.length,
                itemBuilder: (context, index) {
                  return CourseCard(
                    course: filteredCourses[index],
                    categoryColor: getCategoryColor(filteredCourses[index].category),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course course;
  final Color categoryColor;

  const CourseCard({
    super.key,
    required this.course,
    required this.categoryColor
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = course.isEnrolled
        ? categoryColor.withOpacity(0.1)
        : Colors.white;

    Color borderColor = course.isEnrolled
        ? categoryColor.withOpacity(0.3)
        : Colors.grey[200]!;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      course.category,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  course.isEnrolled ? 'Inscrito' : 'Disponible',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: categoryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Icon(Icons.book, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Text('${course.lessons} lecciones', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
              const SizedBox(width: 16),
              if (course.isEnrolled) ...[
                Icon(Icons.trending_up, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text('${course.progress}% completado', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
              ],
            ],
          ),


          if (course.isEnrolled) ...[
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: course.progress / 100,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(categoryColor),
              borderRadius: BorderRadius.circular(10),
            ),
          ],

          const SizedBox(height: 16),


          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${course.isEnrolled ? "Continuando" : "Viendo"} curso: ${course.title}')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: course.isEnrolled ? categoryColor : Colors.purple[500],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: Text(
                course.isEnrolled ? 'Continuar Curso' : 'Ver Curso',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}