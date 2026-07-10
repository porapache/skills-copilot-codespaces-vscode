# ============================================
# บทที่ 3: เงื่อนไข ลูป และฟังก์ชัน
# รันด้วย: Rscript 03-control-flow-functions.R
# ============================================

# --- 1. if / else if / else ---
score <- 85

if (score >= 80) {
  cat("เกรด A\n")
} else if (score >= 70) {
  cat("เกรด B\n")
} else {
  cat("ต้องพยายามอีกนิด\n")
}

# ifelse แบบ vectorized — ใช้กับข้อมูลทีละหลายตัว
scores <- c(45, 88, 72, 95)
ifelse(scores >= 50, "ผ่าน", "ไม่ผ่าน")

# --- 2. ลูป for ---
for (i in 1:5) {
  cat("รอบที่", i, "\n")
}

# วนตามสมาชิกใน vector โดยตรง
fruits <- c("มะม่วง", "กล้วย", "ส้ม")
for (fruit in fruits) {
  cat("ผลไม้:", fruit, "\n")
}

# --- 3. ลูป while ---
count <- 1
while (count <= 3) {
  cat("นับ:", count, "\n")
  count <- count + 1
}

# หมายเหตุ: ใน R เรามัก *หลีกเลี่ยง* ลูปถ้าใช้ vectorization แทนได้
# เช่น แทนที่จะวนบวกทีละตัว ใช้ sum(scores) ไปเลย — เร็วกว่าและสั้นกว่า

# --- 4. การเขียนฟังก์ชัน ---
# รูปแบบ: ชื่อ <- function(พารามิเตอร์) { เนื้อหา }
calculate_grade <- function(score) {
  if (score >= 80) {
    return("A")
  } else if (score >= 70) {
    return("B")
  } else if (score >= 60) {
    return("C")
  } else {
    return("F")
  }
}

calculate_grade(85)   # "A"
calculate_grade(65)   # "C"

# ค่าเริ่มต้นของพารามิเตอร์ (default argument)
greet <- function(name, greeting = "สวัสดี") {
  paste0(greeting, "ครับคุณ", name)   # ค่าสุดท้ายที่คำนวณ = ค่าที่คืนโดยอัตโนมัติ
}

greet("สมชาย")                    # ใช้ค่าเริ่มต้น
greet("สมหญิง", greeting = "หวัดดี")

# ฟังก์ชันคืนค่าได้หลายค่าโดยใช้ list
stats_summary <- function(x) {
  list(mean = mean(x), sd = sd(x), n = length(x))
}

result <- stats_summary(c(80, 85, 90, 95))
cat("ค่าเฉลี่ย:", result$mean, "ส่วนเบี่ยงเบน:", round(result$sd, 2), "\n")

# --- 5. apply family — ทางเลือกแทนลูปแบบ R แท้ ๆ ---
# sapply: ใช้ฟังก์ชันกับสมาชิกทุกตัว คืนผลเป็น vector
sapply(c(1, 4, 9, 16), sqrt)     # 1 2 3 4

# lapply: เหมือน sapply แต่คืนผลเป็น list
lapply(list(a = 1:3, b = 4:6), sum)

# apply: ใช้กับ matrix/data frame ตามแถว (1) หรือคอลัมน์ (2)
m <- matrix(1:6, nrow = 2)
apply(m, 1, sum)   # ผลรวมรายแถว
apply(m, 2, sum)   # ผลรวมรายคอลัมน์

# ฟังก์ชันแบบไม่มีชื่อ (anonymous function)
sapply(1:5, function(x) x^2)     # 1 4 9 16 25
sapply(1:5, \(x) x^2)            # เขียนย่อได้แบบนี้ (R 4.1 ขึ้นไป)

cat("\nจบบทที่ 3 — ต่อไปลอง 04-data-analysis.R\n")
