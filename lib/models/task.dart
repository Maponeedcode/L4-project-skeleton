/// Model สำหรับเก็บข้อมูลของ Task แต่ละรายการ (ภาษา Dart ล้วน ไม่มี UI ปน)
class Task {
  // Constructor รับชื่อ task (จำเป็น) และสถานะ done (ค่าเริ่มต้นคือ false = ยังไม่เสร็จ)
  Task(this.title, {this.done = false});

  final String title; // ชื่อรายการ task (แก้ไม่ได้หลังสร้าง)
  bool done; // สถานะการทำงาน (เปลี่ยนเป็น true ได้เมื่อกด Mark done)

  // Getter แปลงค่า bool เป็นข้อความสถานะ เพื่อแยกตรรกะข้อความออกจากหน้า UI
  String get status => done ? 'Done' : 'Open';
}
