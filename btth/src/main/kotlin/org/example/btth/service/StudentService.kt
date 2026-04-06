package org.example.btth.service

import org.example.btth.model.DashboardStats
import org.example.btth.model.Student
import org.example.btth.repository.StudentRepository
import org.springframework.stereotype.Service
import java.util.Locale

@Service
class StudentService(
    private val studentRepository: StudentRepository
) {

    fun getStudents(search: String?, faculty: String?, sortBy: String?): List<Student> {
        var filtered = studentRepository.findAll()

        if (!search.isNullOrBlank()) {
            val keyword = search.lowercase(Locale.getDefault())
            filtered = filtered.filter { it.fullName.lowercase(Locale.getDefault()).contains(keyword) }
        }

        if (!faculty.isNullOrBlank()) {
            filtered = filtered.filter { it.faculty.equals(faculty, ignoreCase = true) }
        }

        return when (sortBy?.lowercase(Locale.getDefault())) {
            "name" -> filtered.sortedBy { it.fullName.lowercase(Locale.getDefault()) }
            "gpa" -> filtered.sortedByDescending { it.gpa }
            else -> filtered
        }
    }

    fun getStudentById(id: Long): Student? = studentRepository.findById(id)

    fun getDashboardStats(): DashboardStats {
        val students = studentRepository.findAll()
        val total = students.size
        val average = if (total == 0) 0.0 else students.map { it.gpa }.average()
        val topStudent = students.maxByOrNull { it.gpa }
        val statusPercentages = if (total == 0) {
            emptyMap()
        } else {
            students.groupingBy { it.status }
                .eachCount()
                .mapValues { (_, count) -> (count.toDouble() / total) * 100.0 }
        }

        return DashboardStats(
            totalStudents = total,
            averageGpa = average,
            topStudent = topStudent,
            statusPercentages = statusPercentages
        )
    }
}
