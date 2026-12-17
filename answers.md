# Lab L4 · answers.md (TH)

ชื่อ-สกุล: กฤษกร คงคาหลวง
รหัสนักศึกษา: 67129536
ลิงก์ repo: https://github.com/Maponeedcode/L4-project-skeleton.git

| Story | หน้าจอ (Screen) | Route (ข้อมูลที่ส่งไป-กลับ) |
|---|---|---|
| S1: See my task list | `HomeScreen` | หน้าเริ่มต้น (start screen) |
| S2: Add a task | `AddScreen` | `push()`, `pop(Task)` |
| S3: Open a task, mark it done | `DetailScreen` | `push(task)`, `pop(true)` |
| S4: Going back never loses my list | ทุกหน้าจอ | ปุ่ม back = `pop(null)`, ลิสต์ใน `HomeScreen` ยังอยู่ครบ |

## Q1 · Story สู่โค้ด
ในแอปนี้ HomeScreen เป็นหน้าศูนย์กลางที่แสดงรายการ task ทั้งหมดเพื่อตอบโจทย์ S1 ส่วนลูกศรที่เชื่อมไปยัง AddScreen ตอบโจทย์ S2 สำหรับเพิ่มงานใหม่ และลูกศรที่เชื่อมไปยัง DetailScreen ตอบโจทย์ S3 สำหรับเปิดดูรายละเอียดและกดทำเครื่องหมายว่าเสร็จแล้ว ขณะที่ลูกศรปุ่ม back จากทั้งสองหน้าจอกลับมายัง HomeScreen โดยไม่เสียข้อมูลเดิมตอบโจทย์ S4  
ตัวอย่างลูกศร S2 บนแผนผังตรงกับโค้ดในไฟล์ lib/screens/home_screen.dart ภายในเมธอด _openAdd() บรรทัด final task = await Navigator.push(context, MaterialPageRoute<Task>(builder: (_) => const AddScreen())); เพื่อเปิดหน้าเพิ่มรายการ และตรงกับขากลับในไฟล์ lib/screens/add_screen.dart บรรทัด Navigator.pop(context, Task(t)); ที่ส่งอ็อบเจกต์ Task ใหม่กลับมาให้หน้า Home

## Q2 · การไหลของข้อมูล
การให้ DetailScreen รับข้อมูล Task ผ่าน constructor และให้ HomeScreen ใช้ await รอรับผลลัพธ์กลับมาก่อนสั่ง setState() ทำให้ HomeScreen เป็นผู้ดูแลและแก้ไขลิสต์ _tasks เพียงจุดเดียว หน้าจออื่นมีหน้าที่แค่รับข้อมูลไปแสดงหรือสร้างผลลัพธ์แล้วส่งกลับ ไม่ต้องเข้าไปแก้ state ของหน้า Home โดยตรง ทำให้โค้ดแยกส่วนกันชัดเจนและดูแลง่าย  
หากผู้ใช้กดปุ่ม back ค่าที่ส่งกลับมาที่ await Navigator.push(...) จะเป็น null ซึ่งโค้ดรับมือด้วยการเช็กเงื่อนไข if (!mounted || task == null) return; ใน _openAdd() และ if (!mounted || done != true) return; ใน _openDetail() เพื่อจบฟังก์ชันทันทีโดยไม่นำค่า null ไปอัปเดตลิสต์ ทำให้แอปไม่ crash และรายการเดิมไม่เปลี่ยน

## Q3 · Lifecycle
Log จริงจาก Debug Console:
Starting application from main method in:
org-dartlang-app:///web_entrypoint.dart.
Detail: initState
Detail: dispose

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open |  |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม |  |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash |  |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done |  |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose |  |

## การใช้ AI
ใช้ Gimini ครับ ใช้ทำความเข้าใจจุดที่งงรึแก้error