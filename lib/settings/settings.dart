import 'package:application_login/settings/widgets/section_header.dart';
import 'package:application_login/settings/widgets/setting_card.dart';
import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  final String username;

  const Settings({
    super.key,
    required this.username,
    });

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool _darkMode = false;
  String _selectedLanguage = 'Español';
  
  final List<String> _languages = ['Español', 'English', 'Français', 'Português'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: const Text(
              'Configuración',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Contenido de configuración
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SectionHeader(title: 'Cuenta'),
                const SizedBox(height: 8),
                SettingCard(
                  icon: Icons.email,
                  iconColor: Theme.of(context).primaryColor,
                  title: 'Cambiar correo electrónico',
                  subtitle: 'Actualiza tu dirección de correo electrónico',
                  onTap: () => _showChangeEmailDialog(),
                ),
                const SizedBox(height: 8),
                SettingCard(
                  icon: Icons.lock,
                  iconColor: Theme.of(context).primaryColor,
                  title: 'Cambiar contraseña',
                  subtitle: 'Establece una nueva contraseña segura',
                  onTap: () => _showChangePasswordDialog(),
                ),
                
                const SizedBox(height: 24),
                SectionHeader(title: 'Apariencia'),
                const SizedBox(height: 8),
                SettingCard(
                  icon: Icons.palette,
                  iconColor: Theme.of(context).primaryColor,
                  title: 'Cambio de tema',
                  subtitle: 'Personaliza colores y aspecto',
                  onTap: () => _showThemeDialog(),
                ),
                const SizedBox(height: 8),
                SettingCard(
                  icon: Icons.language,
                  iconColor: Theme.of(context).primaryColor,
                  title: 'Idioma',
                  subtitle: 'Selecciona el idioma de la aplicación',
                  trailing: Text(
                    _selectedLanguage,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  onTap: () => _showLanguageDialog(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showChangeEmailDialog() {
    final TextEditingController emailController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cambiar Email'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Email actual: ${widget.username}'),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Nuevo email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Email actualizado correctamente')),
              );
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog() {
    final TextEditingController currentPasswordController = TextEditingController();
    final TextEditingController newPasswordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cambiar Contraseña'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentPasswordController,
              decoration: const InputDecoration(
                labelText: 'Contraseña actual',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: newPasswordController,
              decoration: const InputDecoration(
                labelText: 'Nueva contraseña',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmPasswordController,
              decoration: const InputDecoration(
                labelText: 'Confirmar contraseña',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Contraseña actualizada correctamente')),
              );
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tema de la App'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.light_mode, color: Colors.orange),
              title: const Text('Modo Claro'),
              trailing: Radio<bool>(
                value: false,
                groupValue: _darkMode,
                onChanged: (value) {
                  setState(() {
                    _darkMode = value!;
                  });
                  Navigator.pop(context);
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode, color: Colors.grey),
              title: const Text('Modo Oscuro'),
              trailing: Radio<bool>(
                value: true,
                groupValue: _darkMode,
                onChanged: (value) {
                  setState(() {
                    _darkMode = value!;
                  });
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Seleccionar Idioma'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _languages.map((language) {
            return ListTile(
              title: Text(language),
              trailing: Radio<String>(
                value: language,
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Idioma cambiado a $value')),
                  );
                },
              ),
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}