package org.example.btth.controller

import org.example.btth.service.StudentService
import org.springframework.stereotype.Controller
import org.springframework.ui.Model
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RequestParam
import org.springframework.web.servlet.view.RedirectView

@Controller
@RequestMapping
class StudentController(
    private val studentService: StudentService
) {

    @GetMapping("/")
    fun homeRedirect(): RedirectView = RedirectView("/students")

    @GetMapping("/students")
    fun listStudents(
        @RequestParam(name = "search", required = false) search: String?,
        @RequestParam(name = "faculty", required = false) faculty: String?,
        @RequestParam(name = "sortBy", required = false) sortBy: String?,
        @RequestParam(name = "notFound", required = false, defaultValue = "false") notFound: Boolean,
        model: Model
    ): String {
        val students = studentService.getStudents(search, faculty, sortBy)
        model.addAttribute("students", students)
        model.addAttribute("resultCount", students.size)
        model.addAttribute("search", search ?: "")
        model.addAttribute("faculty", faculty ?: "")
        model.addAttribute("sortBy", sortBy ?: "")
        model.addAttribute("notFound", notFound)
        return "students/list"
    }

    @GetMapping("/students/detail")
    fun studentDetail(@RequestParam id: Long, model: Model): String {
        val student = studentService.getStudentById(id)
            ?: return "redirect:/students?notFound=true"
        model.addAttribute("student", student)
        return "students/detail"
    }

    @GetMapping("/dashboard")
    fun dashboard(model: Model): String {
        model.addAttribute("stats", studentService.getDashboardStats())
        return "dashboard"
    }
}
