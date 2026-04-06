# StudentHub - He thong Quan ly Sinh vien

## 1) Gioi thieu de tai

Day la du an Spring MVC (khong dung Spring Boot) cho hoc phan lam quen MVC, muc tieu la quan ly va bao cao thong tin sinh vien theo mo hinh 4 tang:

- `Configuration`
- `Controller`
- `Service`
- `Repository`

Ung dung tap trung vao:

- Hien thi danh sach sinh vien
- Loc/tim kiem/sap xep qua URL
- Xem chi tiet sinh vien
- Dashboard thong ke tong quan

---

## 2) Cong nghe va rang buoc ky thuat

- Framework: `Spring Web MVC 6.x`
- View: `JSP + JSTL + EL`
- Build tool: `Gradle`
- Ngon ngu: `Kotlin` (co plugin Spring)
- Dong goi: `WAR`
- Server de chay: `Apache Tomcat 10.x` (Jakarta EE)
- Java/Kotlin target: `17`

File cau hinh chinh:

- `src/main/webapp/WEB-INF/web.xml`
- `src/main/kotlin/org/example/btth/config/WebMvcConfig.kt`

---

## 3) Cac chuc nang theo de bai (Use Cases)

### UC-01: Xem danh sach va sap xep sinh vien

URL:

- `/students`
- `/students?sortBy=name` -> sap xep ten A-Z
- `/students?sortBy=gpa` -> sap xep GPA giam dan

Giao dien:

- Hien thi bang gom: STT, Ma SV, Ho ten, Khoa, Nam nhap hoc, GPA, Trang thai
- Mau trang thai:
  - `Dang hoc` -> xanh la
  - `Bao luu` -> cam
  - `Tot nghiep` -> xanh duong

Code lien quan:

- Controller: `src/main/kotlin/org/example/btth/controller/StudentController.kt`
- Service sap xep/loc: `src/main/kotlin/org/example/btth/service/StudentService.kt`
- View danh sach: `src/main/webapp/WEB-INF/views/students/list.jsp`

### UC-02: Xem chi tiet sinh vien

URL:

- `/students/detail?id=...`

Yeu cau:

- Hien thi day du thuoc tinh cua `Student`
- Co nut quay lai danh sach

Code lien quan:

- Controller: `src/main/kotlin/org/example/btth/controller/StudentController.kt`
- View chi tiet: `src/main/webapp/WEB-INF/views/students/detail.jsp`

### UC-03: Tim kiem/loc qua URL

URL mau:

- `/students?search=Nguyen`
- `/students?faculty=CNTT`
- Co the ket hop voi `sortBy` neu can

Yeu cau:

- Loc theo ten chua tu khoa (`search`)
- Loc theo khoa (`faculty`)
- Hien thi thong bao so ket qua tim duoc

Code lien quan:

- Xu ly logic loc: `src/main/kotlin/org/example/btth/service/StudentService.kt`
- Hien thi ket qua: `src/main/webapp/WEB-INF/views/students/list.jsp`

### UC-04: Dashboard bao cao tong quan

URL:

- `/dashboard`

So lieu can tinh (tai `Service`):

- Tong so sinh vien
- Ty le % theo trang thai
- GPA trung binh
- Thu khoa (GPA cao nhat)

Code lien quan:

- Service thong ke: `src/main/kotlin/org/example/btth/service/StudentService.kt`
- Model ket qua thong ke: `src/main/kotlin/org/example/btth/model/DashboardStats.kt`
- View dashboard: `src/main/webapp/WEB-INF/views/dashboard.jsp`

---

## 4) Cau truc du lieu (Model)

Model chinh:

- `src/main/kotlin/org/example/btth/model/Student.kt`

Thuoc tinh:

- `id: Long`
- `fullName: String`
- `studentCode: String`
- `faculty: String`
- `enrollmentYear: Int`
- `gpa: Double`
- `status: String`

---

## 5) Du lieu mau va "Database o dau?"

### Hien trang du an nay

Du an **khong dung CSDL that (MySQL/PostgreSQL/SQL Server)**.
Du lieu duoc seed san theo de bai bang cach hardcode `List<Student>` tai Repository.

Noi tao du lieu:

- `src/main/kotlin/org/example/btth/repository/StudentRepository.kt`

Cu the:

- Danh sach sinh vien nam trong bien `students`
- Khoi tao truc tiep trong class Repository

### Neu giang vien hoi "database o dau?"

Tra loi:

- "Phien ban nay chua dung DB vat ly. Data seeding duoc dat tai tang Repository theo dung de bai."

### Neu muon nang cap ve sau

Co the tao database that va thay Repository hardcode bang JDBC/JPA:

- Tao bang `students`
- Viet Repository truy van DB thay cho `listOf(...)`
- Giu nguyen Controller/Service/View de han che anh huong

---

## 6) Cau truc thu muc du an

```text
btth/
|-- build.gradle
|-- settings.gradle
|-- src/
|   `-- main/
|       |-- kotlin/org/example/btth/
|       |   |-- config/
|       |   |   `-- WebMvcConfig.kt
|       |   |-- controller/
|       |   |   `-- StudentController.kt
|       |   |-- model/
|       |   |   |-- Student.kt
|       |   |   `-- DashboardStats.kt
|       |   |-- repository/
|       |   |   `-- StudentRepository.kt
|       |   `-- service/
|       |       `-- StudentService.kt
|       `-- webapp/
|           |-- index.jsp
|           `-- WEB-INF/
|               |-- web.xml
|               `-- views/
|                   |-- dashboard.jsp
|                   `-- students/
|                       |-- list.jsp
|                       `-- detail.jsp
`-- gradle/
```

---

## 7) Luong xu ly MVC trong bai nay

1. User go URL (vi du: `/students?search=...&sortBy=...`).
2. `StudentController` nhan request.
3. `StudentService` xu ly logic (loc/sap xep/thong ke).
4. `StudentRepository` tra du lieu seed san.
5. Controller day model sang JSP (`students/list`, `students/detail`, `dashboard`).
6. JSP render HTML cho nguoi dung.

---

## 8) Mapping URL nhanh

- `/` -> redirect sang `/students`
- `/students` -> danh sach + loc + sap xep
- `/students/detail?id=...` -> chi tiet sinh vien
- `/dashboard` -> thong ke tong quan

---

## 9) Cach chay du an

### Cach 1: Build WAR bang Gradle

```bash
./gradlew clean war
```

WAR tao ra trong thu muc `build/libs/`, sau do deploy len Tomcat 10.x.

### Cach 2: Chay tren IDE voi Tomcat

- Cau hinh Artifact WAR cua project
- Tao run configuration Tomcat local
- Deploy artifact va mo URL:
  - `http://localhost:8080/<context-path>/students`

---

## 10) Checklist doi chieu voi de bai

- [x] MVC 4 tang ro rang
- [x] Danh sach sinh vien + sap xep theo URL
- [x] Chi tiet sinh vien qua query `id`
- [x] Tim kiem/loc qua URL (`search`, `faculty`)
- [x] Dashboard tong hop so lieu tai Service
- [x] Du lieu khoi tao san tai Repository (hardcoded)

