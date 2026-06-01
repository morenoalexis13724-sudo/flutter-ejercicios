import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: CatalogoPeliculas(),
    debugShowCheckedModeBanner: false,
  ));
}




////////////////////////////////////////////////////////////////////////////////////////////////////////////

// clase ejercicio
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SelectorColor(),
    );
  }
}

class ContadorScreen extends StatefulWidget {
  const ContadorScreen({super.key});

  @override
  State<ContadorScreen> createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {
  int contador = 0;

  void aumentar(){
    setState(() {
      contador++;
    });
  }

  void disminuir(){
    setState(() {
      contador--;
    });
  }

  void reiniciar(){
    setState(() {
      contador = 0;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contador simple"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Contador: $contador", style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold)),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: (){
                    disminuir();
                  }, 
                  child: Text("-")
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: (){
                  aumentar();
                }, child: Text("+")),

                
              ],
            ),    
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: (){
                reiniciar();
              }, 
              child: Text("Reiniciar")),  
              
          ]
        ),
      )
    );
  }
}


class MensajeScreen extends StatefulWidget {
  const MensajeScreen({super.key});

  @override
  State<MensajeScreen> createState() => _MensajeScreenState();
}

class _MensajeScreenState extends State<MensajeScreen> {
    String mensaje = "presione aqui";
    void cambiarMensaje(){
      setState(() {
        mensaje = "ya cambiaste el mensaje";
      });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cambiar mensaje"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(mensaje, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: (){
                cambiarMensaje();
              }, 
              child: Text("Cambiar mensaje")
            ),
          ],

        ),
      ),
    );
  }
}

class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  Color colorCaja = Colors.blue;
  String colorNombre = "Azul";

  void cambiarARojo (){
    setState((){
      colorCaja = Colors.red;
      colorNombre = "Rojo";
    });
  }
  void cambiarAMorado (){
    setState((){
      colorCaja = Colors.purple;
      colorNombre = "Morado";
    });
  }
  void cambiarAVerde (){
    setState((){
      colorCaja = Colors.green;
      colorNombre = "Verde";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cambiar color de caja"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: colorCaja,
                borderRadius: BorderRadius.circular(20)
              ),
            ),
            SizedBox(height: 15),
            Text("Color actual: $colorNombre", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: (){
                cambiarARojo();
              },
              child: Text("Rojo")
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: (){
                cambiarAMorado();
              },
              child: Text("Morado")
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: (){
                cambiarAVerde();
              },
              child: Text("Verde")
            ),
          ]
        ),
      )
    );
  }
}


class NombreScreen extends StatefulWidget {
  const NombreScreen({super.key});

  @override
  State<NombreScreen> createState() => _NombreScreenState();
}

class _NombreScreenState extends State<NombreScreen> {
  final TextEditingController controladorNombre = TextEditingController();

  String saludo = "escribe tu nombre";

  void mostrarSaludo(){
    setState(() {
      saludo = "Hola, ${controladorNombre.text}!";
    });
  }

  @override
  void dispose() {
    controladorNombre.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Saludo personalizado"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(
            controller: controladorNombre,
            decoration: InputDecoration(
              labelText: "Nombre",
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: (){
              mostrarSaludo();
            }, 
            child: Text("saludar")
          ),
          SizedBox(height: 20),
          Text(saludo, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}





class RegistroEvento extends StatefulWidget {
  @override
  State<RegistroEvento> createState() => _RegistroEventoState();
}

class _RegistroEventoState extends State<RegistroEvento> {
  int asistentes = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registro de Evento"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Concierto pre ferias",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Asistentes: $asistentes",
              style: TextStyle(fontSize: 30),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  asistentes++;
                });
              },
              child: Text("Ingresó persona"),
            ),

            SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (asistentes > 0) {
                    asistentes--;
                  }
                });
              },
              child: Text("Salió persona"),
            ),
          ],
        ),
      ),
    );
  }
}



class SelectorColor extends StatefulWidget {
  @override
  State<SelectorColor> createState() => _SelectorColorState();
}

class _SelectorColorState extends State<SelectorColor> {
  Color colorFondo = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: colorFondo,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Bienvenido al Selector de Color",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  colorFondo = Colors.blue;
                });
              },
              child: Text("Azul"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  colorFondo = Colors.green;
                });
              },
              child: Text("Verde"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  colorFondo = Colors.orange;
                });
              },
              child: Text("Naranja"),
            ),
          ],
        ),
      ),
    );
  }
}





class RegistroTareas extends StatefulWidget {
  @override
  State<RegistroTareas> createState() => _RegistroTareasState();
}

class _RegistroTareasState extends State<RegistroTareas> {
  TextEditingController controlador = TextEditingController();

  List<String> tareas = [];

  void agregarTarea() {
    if (controlador.text.trim().isNotEmpty) {
      setState(() {
        tareas.add(controlador.text);
        controlador.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Registro de Tareas"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controlador,
              decoration: InputDecoration(
                labelText: "Escribe una tarea",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: agregarTarea,
              child: Text("Agregar"),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tareas.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.task),
                    title: Text(tareas[index]),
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



class SimuladorTemperatura extends StatefulWidget {
  @override
  State<SimuladorTemperatura> createState() => _SimuladorTemperaturaState();
}

class _SimuladorTemperaturaState extends State<SimuladorTemperatura> {
  int temperatura = 20;

  String obtenerEstado() {
    if (temperatura < 18) {
      return "Frío";
    } else if (temperatura <= 25) {
      return "Agradable";
    } else {
      return "Caluroso";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simulador de Temperatura"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "$temperatura°C",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              obtenerEstado(),
              style: TextStyle(
                fontSize: 28,
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      temperatura--;
                    });
                  },
                  child: Text("-"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      temperatura++;
                    });
                  },
                  child: Text("+"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}






class CatalogoPeliculas extends StatefulWidget {
  @override
  State<CatalogoPeliculas> createState() => _CatalogoPeliculasState();
}

class _CatalogoPeliculasState extends State<CatalogoPeliculas> {
  List<Map<String, dynamic>> peliculas = [
    {"nombre": "Avatar", "favorita": false},
    {"nombre": "Interestelar", "favorita": false},
    {"nombre": "Titanic", "favorita": false},
    {"nombre": "Minecraft Movie", "favorita": false},
    {"nombre": "Deadpool", "favorita": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Películas Favoritas"),
      ),
      body: ListView.builder(
        itemCount: peliculas.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(peliculas[index]["nombre"]),
            trailing: IconButton(
              icon: Icon(
                peliculas[index]["favorita"]
                    ? Icons.favorite
                    : Icons.favorite_border,
              ),
              onPressed: () {
                setState(() {
                  peliculas[index]["favorita"] =
                      !peliculas[index]["favorita"];
                });
              },
            ),
          );
        },
      ),
    );
  }
}







  

