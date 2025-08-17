import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class RoutesGenerate extends StatefulWidget {
  @override
  _RoutesGenerateState createState() => _RoutesGenerateState();
}

class _RoutesGenerateState extends State<RoutesGenerate> {
  final PageController _pageController = PageController();
  int currentPage = 0;
  bool isGenerating = false;

  final TextEditingController _objetivoController = TextEditingController();
  final TextEditingController _detallesController = TextEditingController();
  final TextEditingController _habilidadesController = TextEditingController();

  String nivel = 'principiante';
  String horasSemana = '5-10';
  String estiloAprendizaje = 'mixto';
  List<String> categoriasSeleccionadas = [];

  LearningPath? rutaGenerada;

  final List<String> categoriasDisponibles = [
    'Desarrollo Web',
    'Marketing Digital',
    'Diseño UX/UI',
    'Data Science',
    'Inteligencia Artificial',
    'Ciberseguridad',
    'Mobile Development',
    'Blockchain',
    'Cloud Computing',
    'DevOps',
    'Product Management'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) {
                  setState(() {
                    currentPage = page;
                  });
                },
                children: [
                  _buildFormularioPage(),
                  _buildResultadosPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.black, size: 28),
              SizedBox(width: 12),
              Text(
                'Ruta de Aprendizaje IA',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            currentPage == 0
                ? 'Cuéntanos tus objetivos'
                : 'Tu ruta de aprendizaje personalizada está lista',
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormularioPage() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildObjetivoSection(),
          SizedBox(height: 24),
          _buildNivelYHorasSection(),
          SizedBox(height: 24),
          _buildCategoriasSection(),
          SizedBox(height: 24),
          _buildHabilidadesSection(),
          SizedBox(height: 24),
          _buildEstiloAprendizajeSection(),
          SizedBox(height: 32),
          _buildGenerateButton(),
        ],
      ),
    );
  }

  Widget _buildObjetivoSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.tablet_outlined, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  'Cuéntanos sobre tus\nobjetivos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 14),
            TextField(
              controller: _objetivoController,
              decoration: InputDecoration(
                labelText: '¿Cuál es tu objetivo principal?',
                border: OutlineInputBorder(),
                filled: true,
              ),
              maxLines: 2,
            ),
            SizedBox(height: 16),
            TextField(
              controller: _detallesController,
              decoration: InputDecoration(
                labelText: 'Describe más detalles',
                hintText:
                'Ej: Quiero crear mi propia página web, conseguir trabajo en marketing...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNivelYHorasSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person_outline, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  'Tu nivel y disponibilidad',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text('¿Cuál es tu nivel actual?',
                style: TextStyle(fontWeight: FontWeight.w500)),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: nivel,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: [
                DropdownMenuItem(
                    value: 'principiante', child: Text('Principiante')),
                DropdownMenuItem(
                    value: 'intermedio', child: Text('Intermedio')),
                DropdownMenuItem(
                    value: 'avanzado', child: Text('Avanzado')),
              ],
              onChanged: (value) {
                setState(() {
                  nivel = value!;
                });
              },
            ),
            SizedBox(height: 16),
            Text('¿Cuántas horas por semana puedes dedicar?',
                style: TextStyle(fontWeight: FontWeight.w500)),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: horasSemana,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: [
                DropdownMenuItem(value: '1-3', child: Text('1-3 horas por semana')),
                DropdownMenuItem(value: '5-10', child: Text('5-10 horas por semana')),
                DropdownMenuItem(value: '10-20', child: Text('10-20 horas por semana')),
                DropdownMenuItem(value: '20+', child: Text('Más de 20 horas por semana')),
              ],
              onChanged: (value) {
                setState(() {
                  horasSemana = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriasSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.category_outlined, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  '¿Qué categorías?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: categoriasDisponibles.map((categoria) {
                bool isSelected = categoriasSeleccionadas.contains(categoria);
                return FilterChip(
                  label: Text(categoria),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        categoriasSeleccionadas.add(categoria);
                      } else {
                        categoriasSeleccionadas.remove(categoria);
                      }
                    });
                  },
                  selectedColor: Colors.blue[100],
                  checkmarkColor: Colors.blue,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHabilidadesSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.build_outlined, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  '¿Hay habilidades específicas ?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextField(
              controller: _habilidadesController,
              decoration: InputDecoration(
                labelText: 'Habilidades específicas',
                hintText: 'Ej: React, SEO, diseño UX, gestión de proyectos...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEstiloAprendizajeSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.school_outlined, color: Colors.blue),
                SizedBox(width: 12),
                Text(
                  '¿Cuál es tu estilo de \naprendizaje ?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: estiloAprendizaje,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: [
                DropdownMenuItem(value: 'visual', child: Text('Visual ')),
                DropdownMenuItem(value: 'auditivo', child: Text('Auditivo')),
                DropdownMenuItem(value: 'practico', child: Text('Práctico')),
                DropdownMenuItem(value: 'mixto', child: Text('Mixto')),
              ],
              onChanged: (value) {
                setState(() {
                  estiloAprendizaje = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerateButton() {
    return Container(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isGenerating ? null : _generateLearningPath,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isGenerating
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            ),
            SizedBox(width: 12),
            Text('Generando tu ruta personalizada...'),
          ],
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.auto_awesome),
            SizedBox(width: 12),
            Text(
              'Generar Ruta con IA',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultadosPage() {
    if (rutaGenerada == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.auto_awesome_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Genera tu primera ruta de aprendizaje',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRutaHeader(),
          SizedBox(height: 20),
          _buildModulos(),
        ],
      ),
    );
  }

  Widget _buildRutaHeader() {
    return Card(
      elevation: 4,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.blue[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.route, color: Colors.blue, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    rutaGenerada!.titulo,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[800],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              rutaGenerada!.descripcion,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                _buildInfoChip(Icons.schedule,
                    '${rutaGenerada!.duracionSemanas} semanas'),
                SizedBox(width: 12),
                _buildInfoChip(
                    Icons.book_outlined, '${rutaGenerada!.modulos.length} módulos'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.blue),
          SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: Colors.blue[800],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModulos() {
    return Column(
      children: rutaGenerada!.modulos.asMap().entries.map((entry) {
        int index = entry.key;
        LearningModule modulo = entry.value;
        return _buildModuloCard(modulo, index + 1);
      }).toList(),
    );
  }

  Widget _buildModuloCard(LearningModule modulo, int numeroModulo) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue,
          child: Text(
            numeroModulo.toString(),
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          modulo.titulo,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${modulo.duracionSemanas} semanas • ${modulo.temas.length} temas • ${modulo.recursos.length} recursos',
          style: TextStyle(color: Colors.grey[600]),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  modulo.descripcion,
                  style: TextStyle(fontSize: 16, height: 1.4),
                ),
                SizedBox(height: 16),
                Text(
                  'Temas a cubrir:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 8),
                ...modulo.temas.map((tema) => Padding(
                  padding: EdgeInsets.only(left: 16, bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.arrow_right, size: 16, color: Colors.blue),
                      SizedBox(width: 8),
                      Expanded(child: Text(tema)),
                    ],
                  ),
                )),
                if (modulo.recursos.isNotEmpty) ...[
                  SizedBox(height: 20),
                  Text(
                    'Recursos recomendados:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 12),
                  ...modulo.recursos.map((recurso) => _buildRecursoCard(recurso)),
                ],
                if (modulo.proyectoPractico != null) ...[
                  SizedBox(height: 20),
                  _buildProyectoPractico(modulo.proyectoPractico!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecursoCard(LearningResource recurso) {
    IconData iconData;
    Color iconColor;

    switch (recurso.tipo.toLowerCase()) {
      case 'video':
        iconData = Icons.play_circle_filled;
        iconColor = Colors.red;
        break;
      case 'articulo':
        iconData = Icons.article;
        iconColor = Colors.green;
        break;
      case 'curso':
        iconData = Icons.school;
        iconColor = Colors.purple;
        break;
      case 'documentacion':
        iconData = Icons.description;
        iconColor = Colors.blue;
        break;
      case 'tutorial':
        iconData = Icons.computer;
        iconColor = Colors.orange;
        break;
      case 'podcast':
        iconData = Icons.podcasts;
        iconColor = Colors.deepPurple;
        break;
      case 'libro':
        iconData = Icons.menu_book;
        iconColor = Colors.brown;
        break;
      case 'herramienta':
        iconData = Icons.build;
        iconColor = Colors.teal;
        break;
      default:
        iconData = Icons.link;
        iconColor = Colors.grey;
    }

    return Card(
      margin: EdgeInsets.only(bottom: 8),
      elevation: 1,
      child: ListTile(
        leading: Icon(iconData, color: iconColor, size: 24),
        title: Text(
          recurso.titulo,
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(recurso.descripcion),
              SizedBox(height: 4),
              Wrap(
                children: [
                  Chip(
                    label: Text(
                      recurso.tipo,
                      style: TextStyle(fontSize: 10),
                    ),
                    backgroundColor: iconColor.withOpacity(0.1),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),

                  if (recurso.dificultad != null) ...[
                    SizedBox(width: 5),
                    Text(
                      '📊 ${recurso.dificultad}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        trailing: IconButton(
          icon: Icon(Icons.open_in_new, color: Colors.blue),
          onPressed: () => _launchURL(recurso.url),
        ),
        onTap: () => _launchURL(recurso.url),
      ),
    );
  }

  Widget _buildProyectoPractico(ProjectoPractico proyecto) {
    return Card(
      color: Colors.green[50],
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.assignment, color: Colors.green, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Proyecto Práctico: ${proyecto.titulo}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.green[800],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              proyecto.descripcion,
              style: TextStyle(fontSize: 14, height: 1.4),
            ),
            if (proyecto.objetivos.isNotEmpty) ...[
              SizedBox(height: 12),
              Text(
                'Objetivos del proyecto:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              ...proyecto.objetivos.map((objetivo) => Padding(
                padding: EdgeInsets.only(left: 16, bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline, size: 16, color: Colors.green),
                    SizedBox(width: 8),
                    Expanded(child: Text(objetivo, style: TextStyle(fontSize: 13))),
                  ],
                ),
              )),
            ],
            if (proyecto.duracionEstimada != null) ...[
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.schedule, size: 16, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    'Duración estimada: ${proyecto.duracionEstimada}',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.green[700],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    try {
      // Asegúrate de que la URL tenga protocolo
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        url = 'https://' + url;
      }

      final Uri uri = Uri.parse(url);

      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        // Intenta con el navegador interno si falla el externo
        await launchUrl(
          uri,
          mode: LaunchMode.inAppWebView,
        );
      }
    } catch (e) {
      print('Error launching URL: $e');
      _showSnackBar('No se pudo abrir el enlace');
    }
  }

  Future<void> _generateLearningPath() async {
    if (_objetivoController.text.trim().isEmpty) {
      _showSnackBar('Por favor, describe tu objetivo de aprendizaje');
      return;
    }

    setState(() {
      isGenerating = true;
    });

    try {
      rutaGenerada = await _callGeminiAPI();
      setState(() {
        isGenerating = false;
      });
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } catch (e) {
      setState(() {
        isGenerating = false;
      });
      print('Error detallado: $e');
      _showSnackBar('Error al generar la ruta: ${e.toString()}');
    }
  }

  Future<LearningPath> _callGeminiAPI() async {
    const String apiKey = 'AIzaSyDuj86Apl3gNQnlkWIzi_u-GHy5uNOWVQw';

    final prompt = '''
Crea una ruta de aprendizaje personalizada ÚNICAMENTE en formato JSON válido. No agregues texto antes o después del JSON.

Estructura exacta requerida:
{
  "titulo": "Título descriptivo de la ruta",
  "descripcion": "Descripción clara y motivadora",
  "duracionSemanas": 12,
  "modulos": [
    {
      "titulo": "Nombre del módulo",
      "descripcion": "Descripción detallada del módulo",
      "duracionSemanas": 3,
      "temas": ["Tema específico 1", "Tema específico 2", "Tema específico 3", "Tema específico 4"],
      "recursos": [
        {
          "titulo": "Nombre del recurso",
          "descripcion": "Descripción breve del recurso",
          "tipo": "video|articulo|curso|documentacion|tutorial|podcast|libro|herramienta",
          "url": "https://ejemplo.com",
          "duracion": "30 min",
          "dificultad": "Principiante|Intermedio|Avanzado"
        }
      ],
      "proyectoPractico": {
        "titulo": "Nombre del proyecto",
        "descripcion": "Descripción detallada del proyecto",
        "objetivos": ["Objetivo 1", "Objetivo 2", "Objetivo 3"],
        "duracionEstimada": "2-3 horas"
      }
    }
  ]
}

IMPORTANTE: Para cada módulo incluye 3-5 recursos variados (videos de YouTube, artículos, documentación oficial, tutoriales, herramientas, etc.) y un proyecto práctico relevante.

Parámetros del usuario:
- Objetivo: ${_objetivoController.text}
- Detalles adicionales: ${_detallesController.text}
- Nivel actual: $nivel
- Horas disponibles por semana: $horasSemana
- Categorías de interés: ${categoriasSeleccionadas.join(', ')}
- Habilidades específicas deseadas: ${_habilidadesController.text}
- Estilo de aprendizaje preferido: $estiloAprendizaje

Instrucciones específicas:
1. Crea entre 3-5 módulos progresivos
2. Cada módulo debe tener 4-6 temas específicos
3. Incluye 3-5 recursos diversos por módulo (videos, artículos, documentación, tutoriales)
4. Proporciona URLs reales y funcionales cuando sea posible (YouTube, sitios oficiales, plataformas educativas)
5. Cada módulo debe tener un proyecto práctico aplicable
6. La duración total debe ser realista según las horas disponibles
7. Adapta el contenido al nivel especificado y estilo de aprendizaje
8. Incluye variedad en tipos de recursos según el estilo de aprendizaje
9. Los proyectos deben ser incrementales en complejidad
10. Responde ÚNICAMENTE con el JSON, sin texto adicional
''';

    try {
      final response = await http.post(
        Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt}
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.7,
            "maxOutputTokens": 4000,
            "topP": 0.8,
            "topK": 40
          }
        }),
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['candidates'] != null &&
            jsonData['candidates'].isNotEmpty &&
            jsonData['candidates'][0]['content'] != null &&
            jsonData['candidates'][0]['content']['parts'] != null &&
            jsonData['candidates'][0]['content']['parts'].isNotEmpty) {

          String rawText = jsonData['candidates'][0]['content']['parts'][0]['text'];
          print('Raw text from API: $rawText');

          rawText = rawText.trim();
          rawText = rawText.replaceAll('```json', '').replaceAll('```', '');

          final jsonMatch = RegExp(r'\{[\s\S]*\}').firstMatch(rawText);

          if (jsonMatch != null) {
            final jsonString = jsonMatch.group(0)!;
            print('Extracted JSON: $jsonString');

            try {
              final Map<String, dynamic> learningPathJson = json.decode(jsonString);
              return LearningPath.fromJson(learningPathJson);
            } catch (jsonError) {
              print('JSON Parse Error: $jsonError');
              throw Exception('Error al parsear JSON: $jsonError');
            }
          } else {
            print('No JSON found in response');
            throw Exception('No se encontró JSON válido en la respuesta');
          }
        } else {
          throw Exception('Respuesta de API inválida: estructura inesperada');
        }
      } else {
        print('API Error: ${response.statusCode}');
        print('Error body: ${response.body}');
        throw Exception('Error de API: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception in _callGeminiAPI: $e');
      rethrow;
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 4),
        backgroundColor: Colors.red[600],
      ),
    );
  }
}

// ==========================================================
// MODELOS DE DATOS MEJORADOS
// ==========================================================
class LearningPath {
  final String titulo;
  final String descripcion;
  final int duracionSemanas;
  final List<LearningModule> modulos;

  LearningPath({
    required this.titulo,
    required this.descripcion,
    required this.duracionSemanas,
    required this.modulos,
  });

  factory LearningPath.fromJson(Map<String, dynamic> json) {
    try {
      var modulosJson = json['modulos'] as List<dynamic>? ?? [];
      List<LearningModule> modulosList =
      modulosJson.map((m) => LearningModule.fromJson(m as Map<String, dynamic>)).toList();

      return LearningPath(
        titulo: json['titulo']?.toString() ?? 'Ruta de Aprendizaje Personalizada',
        descripcion: json['descripcion']?.toString() ?? 'Descripción no disponible',
        duracionSemanas: (json['duracionSemanas'] is int)
            ? json['duracionSemanas']
            : int.tryParse(json['duracionSemanas'].toString()) ?? 12,
        modulos: modulosList,
      );
    } catch (e) {
      print('Error parsing LearningPath: $e');
      throw Exception('Error al crear LearningPath: $e');
    }
  }
}

class LearningModule {
  final String titulo;
  final String descripcion;
  final int duracionSemanas;
  final List<String> temas;
  final List<LearningResource> recursos;
  final ProjectoPractico? proyectoPractico;

  LearningModule({
    required this.titulo,
    required this.descripcion,
    required this.duracionSemanas,
    required this.temas,
    required this.recursos,
    this.proyectoPractico,
  });

  factory LearningModule.fromJson(Map<String, dynamic> json) {
    try {
      var temasJson = json['temas'] as List<dynamic>? ?? [];
      List<String> temasList = temasJson.map((t) => t.toString()).toList();

      var recursosJson = json['recursos'] as List<dynamic>? ?? [];
      List<LearningResource> recursosList = recursosJson
          .map((r) => LearningResource.fromJson(r as Map<String, dynamic>))
          .toList();

      ProjectoPractico? proyecto;
      if (json['proyectoPractico'] != null) {
        proyecto = ProjectoPractico.fromJson(json['proyectoPractico'] as Map<String, dynamic>);
      }

      return LearningModule(
        titulo: json['titulo']?.toString() ?? 'Módulo sin título',
        descripcion: json['descripcion']?.toString() ?? 'Sin descripción',
        duracionSemanas: (json['duracionSemanas'] is int)
            ? json['duracionSemanas']
            : int.tryParse(json['duracionSemanas'].toString()) ?? 1,
        temas: temasList,
        recursos: recursosList,
        proyectoPractico: proyecto,
      );
    } catch (e) {
      print('Error parsing LearningModule: $e');
      throw Exception('Error al crear LearningModule: $e');
    }
  }
}

class LearningResource {
  final String titulo;
  final String descripcion;
  final String tipo;
  final String url;
  final String? duracion;
  final String? dificultad;

  LearningResource({
    required this.titulo,
    required this.descripcion,
    required this.tipo,
    required this.url,
    this.duracion,
    this.dificultad,
  });

  factory LearningResource.fromJson(Map<String, dynamic> json) {
    try {
      return LearningResource(
        titulo: json['titulo']?.toString() ?? 'Recurso sin título',
        descripcion: json['descripcion']?.toString() ?? 'Sin descripción',
        tipo: json['tipo']?.toString() ?? 'enlace',
        url: json['url']?.toString() ?? '#',
        duracion: json['duracion']?.toString(),
        dificultad: json['dificultad']?.toString(),
      );
    } catch (e) {
      print('Error parsing LearningResource: $e');
      throw Exception('Error al crear LearningResource: $e');
    }
  }
}

class ProjectoPractico {
  final String titulo;
  final String descripcion;
  final List<String> objetivos;
  final String? duracionEstimada;

  ProjectoPractico({
    required this.titulo,
    required this.descripcion,
    required this.objetivos,
    this.duracionEstimada,
  });

  factory ProjectoPractico.fromJson(Map<String, dynamic> json) {
    try {
      var objetivosJson = json['objetivos'] as List<dynamic>? ?? [];
      List<String> objetivosList = objetivosJson.map((o) => o.toString()).toList();

      return ProjectoPractico(
        titulo: json['titulo']?.toString() ?? 'Proyecto Práctico',
        descripcion: json['descripcion']?.toString() ?? 'Sin descripción',
        objetivos: objetivosList,
        duracionEstimada: json['duracionEstimada']?.toString(),
      );
    } catch (e) {
      print('Error parsing ProjectoPractico: $e');
      throw Exception('Error al crear ProjectoPractico: $e');
    }
  }
}