# StudentHub - He thong Quan ly Sinh vien

## Gioi thieu
Day la bai tap thuc hanh nho cho hoc phan lam quen Spring MVC.
Ung dung giup hien thi danh sach sinh vien, loc/tim kiem, xem chi tiet va thong ke tong quan.

## Cong nghe
- Spring MVC thuan (khong dung Spring Boot)
- JSP + JSTL + EL
- Gradle (war)
- Apache Tomcat 10.x (Jakarta EE)

## Cau truc 4 tang
- `config`: Cau hinh Spring MVC, ViewResolver va DispatcherServlet initializer
- `controller`: Nhan request URL va dua du lieu ra view
- `service`: Xu ly logic nghiep vu (sort, filter, dashboard stats)
- `repository`: Khoi tao du lieu hardcoded tu constructor

## Use Cases da hoan thanh

### UC-01: Xem danh sach & Sap xep sinh vien
- URL: `/students`
- Sort theo ten A-Z: `/students?sortBy=name`
- Sort theo GPA giam dan: `/students?sortBy=gpa`
- Hien thi bang gom: STT, Ma SV, Ho ten, Khoa, Nam nhap hoc, GPA, Trang thai
- Mau trang thai:
  - Dang hoc: xanh la
  - Bao luu: cam
  - Tot nghiep: xanh duong

### UC-02: Xem chi tiet sinh vien
- URL: `/students/detail?id=...`
- Hien thi day du thuoc tinh cua Student
- Co nut "Quay lai danh sach"

### UC-03: Tim kiem/Loc sinh vien qua URL
- Tim theo ten: `/students?search=Nguyen`
- Loc theo khoa: `/students?faculty=CNTT`
- Hien thi thong bao so ket qua: `Tim thay [N] sinh vien phu hop`

### UC-04: Dashboard tong quan
- URL: `/dashboard`
- Tinh toan tai Service:
  - Tong so sinh vien
  - Ty le % sinh vien theo trang thai
  - GPA trung binh toan nhom
  - Thu khoa (GPA cao nhat)

## Huong dan chay voi Tomcat 10
1. Build war:
   - `gradlew clean war`
2. Deploy file war trong `build/libs` len Tomcat 10.
3. Truy cap:
   - Danh sach: `http://localhost:8080/<ten-war>/students`
   - Dashboard: `http://localhost:8080/<ten-war>/dashboard`

## Du lieu mau
Du lieu sinh vien dang duoc hardcoded trong `StudentRepository`.
Ban co the sua danh sach nay theo thanh vien nhom thuc te de nop bai.
