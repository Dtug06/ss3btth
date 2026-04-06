package org.example.btth.repository

import org.example.btth.model.Student
import org.springframework.stereotype.Repository

@Repository
class StudentRepository {
    private val students: List<Student> = listOf(
        Student(1, "Nguyen Van An", "SE1701", "CNTT", 2021, 3.65, "Dang hoc"),
        Student(2, "Tran Thi Binh", "SE1702", "CNTT", 2020, 3.85, "Tot nghiep"),
        Student(3, "Le Hoang Chau", "BA1701", "QTKD", 2022, 3.10, "Dang hoc"),
        Student(4, "Pham Minh Duc", "SE1703", "CNTT", 2021, 2.95, "Bao luu"),
        Student(5, "Vo Ngoc Giang", "DS1701", "KHDL", 2023, 3.92, "Dang hoc"),
        Student(6, "Bui Thanh Ha", "SE1704", "CNTT", 2020, 3.48, "Tot nghiep")
    )

    fun findAll(): List<Student> = students

    fun findById(id: Long): Student? = students.find { it.id == id }
}
