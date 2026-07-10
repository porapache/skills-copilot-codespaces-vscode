# ============================================
# บทที่ 2: โครงสร้างข้อมูลใน R
# รันด้วย: Rscript 02-data-structures.R
# ============================================

# --- 1. Vector — โครงสร้างพื้นฐานที่สุดของ R ---
# สร้างด้วย c() (combine) — เก็บข้อมูลชนิดเดียวกันหลายตัว
scores <- c(85, 92, 78, 95, 88)
names_th <- c("ก้อย", "บอย", "นิด", "โอ๋", "แนน")

# การเข้าถึงสมาชิก (index เริ่มที่ 1!)
scores[1]        # 85 — ตัวแรก
scores[2:4]      # ตัวที่ 2 ถึง 4
scores[-1]       # ทุกตัวยกเว้นตัวแรก
scores[scores > 85]  # กรองด้วยเงื่อนไข -> 92 95 88

# vectorization — คำนวณทีเดียวทั้ง vector ไม่ต้องเขียนลูป
scores + 5           # บวก 5 ทุกตัว
scores * 2           # คูณ 2 ทุกตัว
sqrt(scores)         # ถอดรากทุกตัว

# ฟังก์ชันที่ใช้บ่อยกับ vector
length(scores)   # 5
sum(scores)      # 438
mean(scores)     # 87.6
max(scores)      # 95
sort(scores)     # เรียงจากน้อยไปมาก
rev(scores)      # กลับลำดับ

# สร้าง vector แบบเร็ว ๆ
1:10                 # 1 ถึง 10
seq(0, 100, by = 10) # 0, 10, 20, ..., 100
rep("A", 3)          # "A" "A" "A"

# ตั้งชื่อให้สมาชิก
names(scores) <- names_th
scores["โอ๋"]    # 95

# --- 2. List — เก็บข้อมูลต่างชนิดกันได้ ---
student <- list(
  name = "สมหญิง",
  age = 21,
  scores = c(80, 90, 85),
  is_active = TRUE
)

student$name          # เข้าถึงด้วย $
student[["age"]]      # หรือ [[ ]]
student$scores[2]     # 90 — ซ้อนกันได้

# --- 3. Matrix — ตาราง 2 มิติ ชนิดข้อมูลเดียวกัน ---
m <- matrix(1:6, nrow = 2, ncol = 3)
print(m)
m[1, 2]     # แถว 1 คอลัมน์ 2
m[1, ]      # ทั้งแถว 1
t(m)        # transpose (สลับแถว-คอลัมน์)

# --- 4. Data Frame — ตารางข้อมูล (สำคัญที่สุด!) ---
# เหมือน spreadsheet: แต่ละคอลัมน์คนละชนิดได้
students <- data.frame(
  name = c("ก้อย", "บอย", "นิด", "โอ๋"),
  age = c(20, 22, 21, 23),
  score = c(85, 92, 78, 95),
  passed = c(TRUE, TRUE, FALSE, TRUE)
)

print(students)
str(students)       # ดูโครงสร้าง (structure)
head(students, 2)   # ดู 2 แถวแรก
nrow(students)      # จำนวนแถว
ncol(students)      # จำนวนคอลัมน์
summary(students)   # สรุปสถิติทุกคอลัมน์

# เข้าถึงข้อมูล
students$score              # คอลัมน์ score ทั้งคอลัมน์
students[1, ]               # แถวแรก
students[students$score > 80, ]        # กรองแถวที่คะแนน > 80
students[students$score > 80, "name"]  # เอาเฉพาะชื่อ

# เพิ่มคอลัมน์ใหม่
students$grade <- ifelse(students$score >= 80, "ผ่านดี", "พอใช้")
print(students)

# --- 5. Factor — ข้อมูลเชิงหมวดหมู่ (categorical) ---
sizes <- factor(c("เล็ก", "ใหญ่", "กลาง", "เล็ก", "ใหญ่"),
                levels = c("เล็ก", "กลาง", "ใหญ่"))
table(sizes)   # นับความถี่แต่ละหมวด

cat("\nจบบทที่ 2 — ต่อไปลอง 03-control-flow-functions.R\n")
