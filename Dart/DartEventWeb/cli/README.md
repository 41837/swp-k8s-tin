A sample command-line application with an entrypoint in `bin/`, library code
in `lib/`, and example unit test in `test/`.


# a. Source Code

cli
│
├── bin
│   └── cli.dart
│
├── lib
│   └── cli.dart
│
├── pubspec.yaml
│
└── README.md

ไฟล์ source code ของระบบ
bin/cli.dart
lib/cli.dart

------------------------------------------------------------------------

# b. Package Manager

dart pub

Example commands:
  dart run

------------------------------------------------------------------------

# c. Dependency File

pubspec.yaml

------------------------------------------------------------------------

# d. App Runtime & Executable

Dart SDK
dart compile exe bin/cli.dart

------------------------------------------------------------------------