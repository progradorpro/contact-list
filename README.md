# 📖 Agenda de Contactos CLI

## 📝 Descripción del Proyecto
Este es un proyecto de consola desarrollado en **Dart** que permite gestionar una agenda telefónica básica. La aplicación cuenta con un menú interactivo con opciones para agregar, listar, buscar y eliminar contactos.

El propósito principal de este repositorio es aplicar y documentar el uso de la metodología **Gitflow** para el trabajo colaborativo, demostrando la gestión de ramas (`main`, `develop`, `feature`, `release`) y la integración mediante Pull Requests.

## 📁 Estructura de Carpetas
```
contact_list/
├── bin/
│   ├── main.dart                 # Ejecuta el menú (dart run bin/main.dart)
│   └── josemorales/              # Carpeta con los 6 algoritmos de la Actividad 1
├── lib/
│   ├── main.dart                 # Punto de entrada de la aplicación y menú interactivo
│   ├── contact.dart              # Definición de la clase Contacto (Modelo)
│   ├── features/
│   │   ├── agregar_contacto.dart # Opción 1
│   │   ├── listar_contactos.dart # Opción 2
│   │   └── gestion_contactos.dart# Opciones 3 y 4 (buscar y eliminar)
│   └── utils/
│       └── entrada.dart          # Lectura y validación de datos por consola
├── .gitignore                    # Archivos y carpetas que Git no debe rastrear
└── README.md                     # Documentación general del proyecto
```

## 👥 Equipo de Trabajo y Roles

El equipo está conformado por un solo aprendiz, que asumió los tres roles definidos en la guía:

| Nombre del Aprendiz | Rol en Gitflow | Tareas Asignadas (Dart) |
| :--- | :--- | :--- |
| **Jose Fernando Morales** ([@progradorpro](https://github.com/progradorpro)) | **Líder de Repositorio** (Ramas `main`, `develop`, `feature/agregar`) | Estructura inicial, menú base, opción de **Agregar** contacto. Gestión de integración (PR, merge, release y tag). |
| **Jose Fernando Morales** | **Desarrollador Feature** (Rama `feature/listar`) | Creación del modelo `Contacto` y lógica de la opción de **Listar** contactos. |
| **Jose Fernando Morales** | **Desarrollador Feature** (Rama `feature/gestion`) | Implementación de los algoritmos para **Buscar** y **Eliminar** contactos en la lista. |

## 🌿 Flujo Gitflow aplicado
1. `main` con la estructura inicial → se crea `develop`.
2. Ramas `feature/listar`, `feature/agregar`, `feature/gestion` y `feature/algoritmos`, cada una integrada a `develop` con su Pull Request.
3. Rama `release/v1.0.0` para pruebas de integración.
4. Fusión a `main`, etiqueta **`v1.0.0`** y regreso de los cambios a `develop`.

## 🚀 Instrucciones de Ejecución

Para ejecutar este proyecto en tu entorno local, asegúrate de tener el SDK de Dart instalado y ejecuta el siguiente comando en la raíz del proyecto:

```bash
dart pub get
dart run bin/main.dart
```

Para ejecutar los algoritmos de la Actividad 1:

```bash
dart run bin/josemorales/mayor_edad.dart
dart run bin/josemorales/distancia_mru.dart
dart run bin/josemorales/planilla_empleado.dart
dart run bin/josemorales/hipotenusa.dart
dart run bin/josemorales/celsius_fahrenheit.dart
dart run bin/josemorales/serie_fibonacci.dart
```
