import 'package:flutter/material.dart';
import 'package:homehive/theme/tema.dart';
import 'package:homehive/views/solicitudes.dart'; 
// Importamos el archivo del menú
import 'package:homehive/menu/menu.dart'; 

class NotificacionesSolicitudes extends StatefulWidget {
  const NotificacionesSolicitudes({Key? key}) : super(key: key);

  @override
  State<NotificacionesSolicitudes> createState() => _NotificacionesSolicitudesState();
}

class _NotificacionesSolicitudesState extends State<NotificacionesSolicitudes> {
  // 1. LLAVE PARA CONTROLAR EL SCAFFOLD (necesaria para abrir el drawer desde el botón)
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, String>> solicitudesList = [
    {
      'nombre': 'Pauline Lenoir',
      'propiedad': 'Corazón Urbano',
      'tipo': 'Propiedad',
      'imagen': 'assets/pauline.jpg',
    },
    {
      'nombre': 'Gomita buena onda',
      'propiedad': 'Corazón Urbano',
      'tipo': 'Propiedad',
      'imagen': 'assets/gomita.jpg',
    },
    {
      'nombre': 'Mayito López',
      'propiedad': 'Corazón Urbano',
      'tipo': 'Propiedad',
      'imagen': 'assets/mayito.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 2. ASIGNAMOS LA LLAVE
      key: _scaffoldKey, 
      backgroundColor: MiTema.bggris,
      // 3. AGREGAMOS EL DRAWER (llamando a la función de tu archivo menu.dart)
      drawer: menu(context), 
      appBar: AppBar(
        backgroundColor: MiTema.bggris,
        elevation: 0,
        // 4. CAMBIAMOS EL BOTÓN DE REGRESO POR EL DE MENÚ
        leading: IconButton(
          icon: const Icon(Icons.menu, color: MiTema.textPrimary),
          onPressed: () {
            // 5. ABRIMOS EL MENÚ LATERAL
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        title: const Text(
          'HomeHive',
          style: TextStyle(
            color: MiTema.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              'Solicitudes',
              style: TextStyle(
                color: MiTema.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: solicitudesList.length,
              itemBuilder: (context, index) {
                final solicitud = solicitudesList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: MiTema.cart,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey,
                            ),
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  solicitud['nombre']!,
                                  style: const TextStyle(
                                    color: MiTema.textPrimary,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  solicitud['tipo']!,
                                  style: const TextStyle(
                                    color: MiTema.textamarillo,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  solicitud['propiedad']!,
                                  style: const TextStyle(
                                    color: MiTema.textPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VerSolicitud(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MiTema.azulPrincipal,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Ver'),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}