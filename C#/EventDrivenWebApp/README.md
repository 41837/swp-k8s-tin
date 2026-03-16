# 1. Project Structure

โครงสร้างของโปรเจค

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

---

# 2. Source Code

Source Code หลักของระบบอยู่ในไฟล์

Program.cs
Controllers/EventController.cs

---

# 3. Package Manager
โปรเจคนี้ใช้ NuGet เป็น Package Manager สำหรับจัดการ Library และ Dependency ต่าง ๆ

---

# 4. Dependency File
ไฟล์ที่ใช้จัดการ Dependency คือ EventDrivenWebApp.csproj

---

# 5. App Runtime & Executable
Application นี้ทำงานบน .NET Runtime 
dotnet build จะได้ จะได้ executable file เช่น bin/Debug/net10.0/EventDrivenWebApp.exe

---

# 6. JSON Response
เรียกผ่าน browser
http://localhost:5290/api/event

ผลลัพธ์
{
  "status": "success",
  "message": "Event Driven Web API running",
  "time": "2026-03-14T18:06:36.4022844+07:00"
}

---

# 7. Logging
ตัวอย่าง log จาก terminal >>

info: EventDrivenWebApp.Controllers.EventController[0]
Event API called