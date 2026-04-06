package org.example.btth.model

data class Student(
    val id: Long,
    val fullName: String,
    val studentCode: String,
    val faculty: String,
    val enrollmentYear: Int,
    val gpa: Double,
    val status: String
)
