import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Este é o widget principal do aplicativo.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

// Este é o widget para trocar entre o tema claro e escuro.
class _MyAppState extends State<MyApp> {
  bool temaEscuro = false;

  void trocarTema() {
    setState(() {
      temaEscuro = !temaEscuro;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.light),

      darkTheme: ThemeData(brightness: Brightness.dark),

      themeMode: temaEscuro ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(trocarTema: trocarTema),
    );
  }
}

// Este é o widget da pagina inincial.
class HomePage extends StatelessWidget {
  final VoidCallback trocarTema;

  const HomePage({super.key, required this.trocarTema});

  @override
  Widget build(BuildContext context) {
    return MyHomePage(title: 'Meu Perfil', trocarTema: trocarTema);
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.trocarTema});
  final String title;
  final VoidCallback trocarTema;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _pageAtual = 0;

  final List<Widget> pages = [
    const SobrePage(),
    const FormacaoPage(),
    const ContatoPage(),
  ];

  // Configurações da barra de navegação:
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 146, 43, 164),
        title: Text(widget.title),

        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.trocarTema,
          ),
        ],
      ),

      // Adicionando o painel de navegação:
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 146, 43, 164),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/images/perfil.jpeg'),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Suelen Sá',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Sobre'),
              onTap: () {
                setState(() {
                  _pageAtual = 0;
                });
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.school),
              title: const Text('Formação'),
              onTap: () {
                setState(() {
                  _pageAtual = 1;
                });
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text('Contato'),
              onTap: () {
                setState(() {
                  _pageAtual = 2;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: pages[_pageAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _pageAtual,
        onTap: (index) {
          setState(() {
            _pageAtual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Sobre'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Formação'),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail),
            label: 'Contato',
          ),
        ],
      ),
    );
  }
}

Widget _buildInfoRow(IconData icon, String text) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, size: 20, color: Color.fromARGB(255, 90, 15, 107)),
      const SizedBox(width: 15),
      Flexible(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 128, 85, 148),
          ),
        ),
      ),
    ],
  );
}

//Classe para a página sobre, e página inicial do app:
class SobrePage extends StatelessWidget {
  const SobrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(
          child: Text(
            'Quem eu sou',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 128, 85, 148),
            ),
          ),
        ),

        const SizedBox(height: 20),
        Image.asset('assets/images/perfil.jpeg', height: 350),

        _buildInfoRow(Icons.person, 'Nome: Suelen Sá'),
        _buildInfoRow(Icons.work, 'Ocupação: Estudante'),
        _buildInfoRow(Icons.location_city, 'Instituição: UESPI'),
        _buildInfoRow(Icons.cake, 'Idade: 22'),
      ],
    );
  }
}

//Classe para a página de formação acadêmica:
class FormacaoPage extends StatelessWidget {
  const FormacaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(
          child: Text(
            'Formação Acadêmica',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 128, 85, 148),
            ),
          ),
        ),

        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.school),
            title: const Text('Tecnico em Informática'),
            subtitle: const Text(
              ' Centro Educacional Estadual Frei José Apicella - CEEPRU',
            ),
          ),
        ),

        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.design_services),
            title: const Text('Bacharel em Ciências da Computação'),
            subtitle: const Text('Universidade Estadual do Piauí - UESPI'),
          ),
        ),
      ],
    );
  }
}

//Classe para a página de contato:
class ContatoPage extends StatelessWidget {
  const ContatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(
          child: Text(
            'Contato',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 128, 85, 148),
            ),
          ),
        ),

        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Telefone: (89) 9 9442-3457'),
          ),
        ),

        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email: suelensa@aluno.uespi.br'),
          ),
        ),

        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.alternate_email),
            title: const Text('Instagram: @__su_elen'),
          ),
        ),
      ],
    );
  }
}
