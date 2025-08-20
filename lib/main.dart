import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}
// MAIN APP
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
           debugShowCheckedModeBanner: false,
           home: SimplePage(),
    );
  }
}

class SimplePage extends StatelessWidget {
  const SimplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // Banner

          Container(
            color: const Color.fromARGB(255, 155, 240, 240),
            padding: const EdgeInsets.all(24),
            child: const Text(
              'TROLLFACE',
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          //imagen

          Container(
            margin: const EdgeInsets.symmetric(vertical: 16),
            height: 270, // TAMAÑO DEL CONTENEDOR DE LA IMAGEN
            color: Colors.grey[300],
            child: Center(
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdDXn-0lG1ym-zHe1EDJ5LF4pecZO3-wcoug&s',
                fit: BoxFit.contain,
                height: 260, // TAMAÑO DE LA IMAGEN
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.broken_image,
                  size: 80,
                  color: Colors.grey, // FONDO DE LA IMAGEN
                ),
              ),
            ),
          ),

          // TEXTO DEBAJO DE LA IMAGEN

          Padding(
            padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 12.0, top: 4.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // DESCRIPCION IMAGEN

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'yo jugando frigod en la escuela',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(height: 2),
                      Text(
                        'WAZAAAAAAAAAAAAAAA',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ),
                // RATING
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber, size: 24),
                    SizedBox(width: 4),
                    Text(
                      '5.1',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          //ICONOS

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.favorite, color: Colors.red, size: 40),
                Icon(Icons.star, color: Colors.amber, size: 40),
                Icon(Icons.thumb_up, color: Colors.blue, size: 40),
              ],
            ),
          ),

          // TEXTO

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: const Column(
              children: [
                Text(
                  'Lorem ipsum dolor sit amet consectetur adipiscing elit sem suscipit, elementum torquent dictumst netus in magna mollis justo, nibh aliquet mattis rutrum per mauris arcu pellentesque. Himenaeos rhoncus pharetra venenatis arcu dictumst id tincidunt malesuada, ante eros lobortis eleifend ut cubilia augue, semper taciti aenean vestibulum potenti nulla vitae.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                Text(
                  'Arcu lectus dignissim vivamus phasellus condimentum, cursus non mi diam egestas sociis, sed sociosqu odio inceptos. Dui accumsan nam consequat faucibus malesuada netus eleifend, erat fermentum orci tincidunt varius cursus ridiculus dis, ornare natoque montes laoreet nibh tristique. Viverra inceptos primis volutpat blandit commodo at felis, cras vehicula pellentesque augue mollis facilisis arcu tristique, eu eget venenatis ligula pretium turpis. Quam aenean magnis ante interdum sociosqu primis facilisi, ultricies conubia parturient gravida nostra viverra, taciti platea massa convallis imperdiet quisque.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}