# บทเรียนภาษา R สำหรับผู้เริ่มต้น 🇹🇭

R เป็นภาษาโปรแกรมที่เก่งเรื่อง **สถิติ การวิเคราะห์ข้อมูล และการสร้างกราฟ** เป็นพิเศษ
นิยมใช้ในงานวิทยาศาสตร์ข้อมูล (Data Science) งานวิจัย และวงการวิชาการ

## การติดตั้ง

1. ติดตั้ง R จาก <https://cran.r-project.org/>
2. (แนะนำ) ติดตั้ง RStudio จาก <https://posit.co/download/rstudio-desktop/> — เป็น IDE ที่ใช้ง่ายที่สุดสำหรับ R
3. หรือรันในเทอร์มินัลด้วยคำสั่ง `Rscript ชื่อไฟล์.R`

## ไฟล์บทเรียนในโฟลเดอร์นี้

| ไฟล์ | เนื้อหา |
|------|---------|
| `01-basics.R` | ตัวแปร ชนิดข้อมูล ตัวดำเนินการ การพิมพ์ผลลัพธ์ |
| `02-data-structures.R` | Vector, List, Matrix, Data Frame |
| `03-control-flow-functions.R` | if/else, ลูป, การเขียนฟังก์ชัน, apply family |
| `04-data-analysis.R` | สถิติพื้นฐาน การกรอง/จัดกลุ่มข้อมูล และการสร้างกราฟ |

รันแต่ละไฟล์ได้ด้วย:

```bash
Rscript 01-basics.R
```

## แนวคิดสำคัญที่ทำให้ R ต่างจากภาษาอื่น

- **ทุกอย่างเป็น vector** — เลขตัวเดียว `5` จริง ๆ คือ vector ยาว 1 และการคำนวณส่วนใหญ่ทำทีละทั้ง vector ได้เลยโดยไม่ต้องเขียนลูป (vectorization)
- **กำหนดค่าด้วย `<-`** — เช่น `x <- 10` (ใช้ `=` ได้แต่ธรรมเนียมนิยมใช้ `<-`)
- **index เริ่มที่ 1** ไม่ใช่ 0 เหมือน Python/JavaScript
- **`NA`** คือค่าที่หายไป (missing value) — พบบ่อยมากในข้อมูลจริง
- **Data Frame** คือโครงสร้างข้อมูลรูปตาราง (เหมือน spreadsheet) ที่เป็นหัวใจของการวิเคราะห์ข้อมูลใน R

## แพ็กเกจยอดนิยมที่ควรรู้จักต่อไป

```r
install.packages("tidyverse")  # ชุดเครื่องมือวิเคราะห์ข้อมูล (dplyr, ggplot2, tidyr ฯลฯ)
```

- **dplyr** — จัดการข้อมูล (filter, select, group_by, summarise)
- **ggplot2** — สร้างกราฟสวย ๆ อย่างเป็นระบบ
- **tidyr** — จัดรูปทรงข้อมูล (pivot)
- **readr / readxl** — อ่านไฟล์ CSV / Excel

## แหล่งเรียนรู้เพิ่มเติม

- [R for Data Science (ฟรี)](https://r4ds.hadley.nz/)
- [Swirl — เรียน R ใน R เอง](https://swirlstats.com/)
- [Posit Cheatsheets](https://posit.co/resources/cheatsheets/)
