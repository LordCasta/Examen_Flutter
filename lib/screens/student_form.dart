import 'dart:html';

import 'package:flutter/material.dart';

class StudentForm extends StatefulWidget {
  const StudentForm({super.key});

  @override
  State<StatefulWidget> createState() => _StudentForm();
}

class _StudentForm extends State<StudentForm> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final idController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    idController.dispose();
    emailController.dispose();
    super.dispose();
  }

  // String | Null

  String? _validateFullName(String? value) {
    if (value == null || value.isEmpty) {
      return "Campo obligatorio";
    }

    if (value.length < 2) {
      return "Mínimo 2 caracteres";
    }

    if (value.length > 30) {
      return "Máximo 30 caracteres";
    }

    return null;
  }

  String? _validateId(String? value) {
    if (value == null || value.isEmpty) {
      return "Campo Oblligatorio";
    }

    if (value.length < 5) {
      return "Mínimo 5 caracteres";
    }

    if (value.length > 10) {
      return "Máximo 10 caracteres";
    }
    return null;
  }

  String? _validateEmail(String? value) {
    const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
        r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
        r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
        r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
        r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
        r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
        r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
    final regex = RegExp(pattern);

    return value!.isNotEmpty && !regex.hasMatch(value)
        ? 'Ingresa un email valido'
        : null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return "Campo obligatorio";
    if (int.tryParse(value) == null) return "Solo números permitidos";
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      print("Nombre Completo: ${fullNameController.text}");
      print("Teléfono: ${phoneController.text}");
      print("Documento: ${idController.text}");
      print("Email: ${emailController.text}");
    }
  }

  void _clearForm() {
    fullNameController.clear();
    phoneController.clear();
    idController.clear();
    emailController.clear();
    _formKey.currentState!.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro Estudiante")),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: fullNameController,
                decoration: const InputDecoration(
                    labelText: "Nombre completo", border: OutlineInputBorder()),
                validator: _validateFullName,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(
                    labelText: "Teléfono", border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: _validatePhone,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: idController,
                decoration: const InputDecoration(
                    labelText: "# de documento", border: OutlineInputBorder()),
                validator: _validateId,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                    labelText: "Correo Electrónico",
                    border: OutlineInputBorder()),
                validator: _validateEmail,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                      child: ElevatedButton(
                          onPressed: _submitForm, child: const Text("Enviar"))),
                  const SizedBox(width: 20),
                  Expanded(
                      child: ElevatedButton(
                    onPressed: _clearForm,
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                    child: const Text("Limpiar",
                        style: TextStyle(color: Colors.white)),
                  ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
