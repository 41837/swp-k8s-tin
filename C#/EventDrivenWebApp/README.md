# a. Source Code

EventDrivenWebApp
│
├── Controllers
│ └── EventController.cs
│
├── Program.cs
├── appsettings.json
├── EventDrivenWebApp.csproj
│
└── Properties
└── launchSettings.json

Source Code หลักของระบบอยู่ในไฟล์

Program.cs
Controllers/EventController.cs

------------------------------------------------------------------------

# b. Package Manager

โปรเจคนี้ใช้ NuGet เป็น Package Manager สำหรับจัดการ Library และ Dependency ต่าง ๆ

Example commands:
  dotnet run

------------------------------------------------------------------------

# c. Dependency File

ไฟล์ที่ใช้จัดการ Dependency คือ EventDrivenWebApp.csproj

------------------------------------------------------------------------

# d. App Runtime & Executable

Application นี้ทำงานบน .NET Runtime 
dotnet build จะได้ จะได้ executable file เช่น bin/Debug/net10.0/EventDrivenWebApp.exe

------------------------------------------------------------------------