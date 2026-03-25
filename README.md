# Системийн тайлбар
Энэхүү төсөл нь Bank DB системийн өгөгдлийн санг зохион байгуулсан болно.

Систем нь дараах үндсэн хүснэгтүүдээс бүрдэнэ:

- Table1: clients
- Table2: accounts
- Table3: transactions
* Table 4: loans

Эдгээр хүснэгтүүд нь хоорондоо Foreign Key холбоотой бөгөөд бодит системийн өгөгдлийг хадгалах зориулалттай.

---

## Ашиглах заавар (Run Instructions)

Дараах дарааллаар ажиллуулна:

1. MySQL server ажиллаж байгаа эсэхийг шалгана
2. mysqlScript.sql файлыг нээнэ
3. Бүх кодыг нэг дор ажиллуулна

Үүний үр дүнд:

* Database үүснэ
* Хүснэгтүүд үүснэ
* Өгөгдөл орно
* Query-ууд ажиллана



## Файлын бүтэц

project
├── mysqlScript.sql
└── README.md

SQL Script тайлбар

mysqlScript.sql файл нь дараах хэсгүүдээс бүрдэнэ:

* Database үүсгэх
* Хүснэгтүүд (PK, FK)
* Sample data (INSERT)
* Query-ууд (JOIN, GROUP BY, HAVING)

Query бүр дээр тайлбар comment бичсэн.



# 4-р хэсэг: Онол (Security) 
# 1. DECIMAL болон INT datatype-ийн ялгаа юу вэ? Яагаад мөнгөн дүнг хадгалахад DECIMAL ашиглах нь зөв байдаг вэ?
### INT - Зөвхөн бүхэл тоо хадгална, алдаатай тооцоолол хийж болох эрсдэлтэй учир мөнгөн дүн хадгалахад тохиромжгүй.     
### DECIMAL - Бутархай тоо хадгална, нарийвчлал өндөртэй тул мөнгөн дүн хадгалахад тун тохиромжтой.
### Жишээ
INT - 100, 250, 500

DECIMAL - 100.50, 250.75, 500.10
## Яагаад мөнгөн дүнг хадгалахад DECIMAL ашиглах нь зөв байдаг вэ?
Банкны системд мөнгө нарийвчлалтай байх ёстой

### Жишээ

100.25 + 200.35 = 300.60

INT - 100 + 200 = 300(алдаатай)

## Иймээс мөнгөн дүн хадгалахад DECIMAL зөв

# 2.Foreign Key constraint ашиглахгүй бол ямар асуудал үүсч болох вэ? Banking систем дээр жишээгээр тайлбарла.
## Foreign Key ашиглахгүй бол:
- Байхгүй хэрэглэгч дээр данс үүснэ.
- Байхгүй данс дээр гүйлгээ үүснэ.
- Өгөгдлийн алдаа үүснэ.

### Жишээ

INSERT INTO accounts (client_id)

VALUES (999);

Үүнээс болж:
- Алдаатай данс үүснэ. 
- Тайлан буруу болно.
- Санхүүгийн алдаа гарна.

## Foreign Key нь өгөгдлийн бүрэн бүтэн байдлыг хамгаална.

# 3. Hууц үгийг өгөгдлийн санд шууд (plain text) хадгалах нь яагаад аюултай вэ?
## Plain text хадгалбал:

username: bat

password: 123456

### Хакер системд нэвтрэхэд:

- Бүх нууц үг ил гарна 
- Хэрэглэгчдийн данс хулгайлагдана
- Банкны систем аюулд орно
### Зөв арга 

Password-ийг HASH хийх

### Жишээ:

123456 → e10adc3949ba59abbe56e057f20f883e

### Хакер харсан ч ойлгохгүй
### Аюулгүй хамгаалагдана

## 5-р хэсэг: Хэрэглэгч ба эрх (User & Privileges)

create user "admin_user"@"localhost"
identified BY "Admin123!";

grant all privileges
on bank_db.*
to "admin_user"@"localhost";

create user "report_user"@"locahost"
identified by "Report123!";

grant select 
on bank_db.*
to "report_user"@"loalhost";

show grants for "admin_user"@"localhost";

show grants for "report_user"@"localhost";

## 6-р хэсэг: Backup & Restore

MySQL Command Line screenshot


## Ажилласан нотолгоо (MySQL CLI)

Доорх нь MySQL Command Line дээр ажиллуулсан үр дүн

Screenshot дээр:

* DB name
* table
* result

бүгд харагдах ёстой

---

## Оюутны мэдээлэл

Нэр: О.Гэрэлт-Од
Код: B232270085

GitHub Repository

Repository link: [(https://github.com/getodino/shalgalt_085.git)]
