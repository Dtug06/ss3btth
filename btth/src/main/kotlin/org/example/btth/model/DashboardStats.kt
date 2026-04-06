package org.example.btth.model

data class DashboardStats(
    val totalStudents: Int,
    val averageGpa: Double,
    val topStudent: Student?,
    val statusPercentages: Map<String, Double>
)
