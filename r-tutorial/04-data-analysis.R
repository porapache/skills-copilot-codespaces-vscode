# ============================================
# บทที่ 4: วิเคราะห์ข้อมูลและสร้างกราฟ
# รันด้วย: Rscript 04-data-analysis.R
# (ใช้เฉพาะ base R — ไม่ต้องติดตั้งแพ็กเกจเพิ่ม)
# ============================================

# --- 1. สร้างชุดข้อมูลตัวอย่าง: ยอดขายร้านกาแฟ ---
set.seed(42)  # ทำให้สุ่มได้ผลเหมือนเดิมทุกครั้ง

sales <- data.frame(
  day = 1:30,
  menu = sample(c("ลาเต้", "อเมริกาโน่", "คาปูชิโน่"), 30, replace = TRUE),
  cups = sample(20:80, 30, replace = TRUE),
  price = 55
)
sales$revenue <- sales$cups * sales$price

head(sales)

# --- 2. สถิติพื้นฐาน ---
mean(sales$cups)      # ค่าเฉลี่ย
median(sales$cups)    # มัธยฐาน
sd(sales$cups)        # ส่วนเบี่ยงเบนมาตรฐาน
range(sales$cups)     # ค่าต่ำสุด-สูงสุด
quantile(sales$cups)  # ควอร์ไทล์
summary(sales)        # สรุปทุกคอลัมน์ทีเดียว

# --- 3. การจัดกลุ่มและสรุปข้อมูล ---
# ยอดขายรวมแยกตามเมนู (เหมือน GROUP BY ใน SQL)
aggregate(revenue ~ menu, data = sales, FUN = sum)

# ค่าเฉลี่ยจำนวนแก้วต่อวัน แยกตามเมนู
aggregate(cups ~ menu, data = sales, FUN = mean)

# นับจำนวนวันที่ขายแต่ละเมนู
table(sales$menu)

# --- 4. การกรองและเรียงข้อมูล ---
# วันที่ขายได้เกิน 60 แก้ว
busy_days <- sales[sales$cups > 60, ]
nrow(busy_days)

# เรียงตามรายได้จากมากไปน้อย เอา 5 อันดับแรก
top5 <- sales[order(-sales$revenue), ][1:5, ]
print(top5)

# --- 5. จัดการค่า NA (missing values) ---
data_with_na <- c(10, 20, NA, 40, NA, 60)
mean(data_with_na)                # NA! เพราะมีค่าหายไป
mean(data_with_na, na.rm = TRUE)  # 32.5 — ตัด NA ออกก่อนคำนวณ
sum(is.na(data_with_na))          # นับว่ามี NA กี่ตัว

# --- 6. สร้างกราฟ (บันทึกเป็นไฟล์ PNG) ---
png("sales_charts.png", width = 800, height = 600)
par(mfrow = c(2, 2))  # แบ่งพื้นที่เป็น 2x2 = 4 กราฟ

# กราฟเส้น: ยอดขายรายวัน
plot(sales$day, sales$cups, type = "l", col = "steelblue", lwd = 2,
     main = "จำนวนแก้วต่อวัน", xlab = "วันที่", ylab = "จำนวนแก้ว")

# กราฟแท่ง: รายได้รวมแยกตามเมนู
rev_by_menu <- aggregate(revenue ~ menu, data = sales, FUN = sum)
barplot(rev_by_menu$revenue, names.arg = rev_by_menu$menu,
        col = "darkseagreen", main = "รายได้รวมแยกตามเมนู")

# ฮิสโตแกรม: การกระจายของจำนวนแก้ว
hist(sales$cups, col = "wheat", main = "การกระจายของยอดขาย",
     xlab = "จำนวนแก้ว", ylab = "ความถี่")

# Boxplot: เปรียบเทียบยอดขายแต่ละเมนู
boxplot(cups ~ menu, data = sales, col = "lightpink",
        main = "ยอดขายแยกตามเมนู", xlab = "เมนู", ylab = "จำนวนแก้ว")

dev.off()
cat("บันทึกกราฟลงไฟล์ sales_charts.png แล้ว\n")

# --- 7. อ่าน/เขียนไฟล์ CSV ---
write.csv(sales, "sales_data.csv", row.names = FALSE)
sales_loaded <- read.csv("sales_data.csv")
cat("อ่านข้อมูลกลับมาได้", nrow(sales_loaded), "แถว\n")

# ลบไฟล์ตัวอย่างทิ้ง (กันรก)
file.remove("sales_data.csv")

cat("\nจบบทเรียนครบทั้ง 4 บท! 🎉\n")
cat("ขั้นต่อไป: ลองติดตั้ง tidyverse -> install.packages('tidyverse')\n")
