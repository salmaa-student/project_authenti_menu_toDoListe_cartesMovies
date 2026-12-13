import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';
import 'todo_page.dart';
import 'movies_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Had l'variables homa li kaygerer l'état
  bool _isAuthenticated = false;
  User? _currentUser;

  // Had l'fonction kat3ayet 3liha mn LoginPage
  void _handleLogin(User user) {
    setState(() {
      _isAuthenticated = true;
      _currentUser = user;
    });
  }

  // Had l'fonction kat3ayet 3liha mn Drawer
  void _handleLogout() {
    setState(() {
      _isAuthenticated = false;
      _currentUser = null;
    });
  }

  // L'Drawer li kaytbeddel 3la 7sab wach mconnecté
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          if (_isAuthenticated && _currentUser != null) ...[
            // === MORA L'CONNEXION ===
            UserAccountsDrawerHeader(
              accountName: Text(_currentUser!.name),
              accountEmail: Text(_currentUser!.email),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  _currentUser!.getInitials(),
                  style: const TextStyle(fontSize: 24.0, color: Colors.blue, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            // 1. To-Do List
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: const Text('To-Do List'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const TodoPage()));
              },
            ),
            // 2. Movies
            ListTile(
              leading: const Icon(Icons.movie),
              title: const Text('Cartes de Movies'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const MoviesApiPage()));              },
            ),
            // 3. Logout
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context); // Sed drawer
                _handleLogout();
              },
            ),
          ] else ...[
            // === 9BEL L'CONNEXION ===
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24))),
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('Login'),
              onTap: () {
                Navigator.pop(context);
                // Mnin tcliqui 3la Login, katmchi l LoginPage w kat3tiha l'Callback
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage(onLogin: _handleLogin)),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isAuthenticated ? 'Bienvenue ${_currentUser!.name}' : 'Accueil'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: _buildDrawer(),
      // L'ecran l'kbir kaytbeddel 7ta howa
      body: Center(
        child: Text(
          _isAuthenticated
              ? 'Vous êtes connecté'
              : 'Veuillez vous connecter depuis le menu',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}