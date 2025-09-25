package com.factory.controller;

import com.factory.entity.Student;
import com.factory.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private StudentService studentService;

    @GetMapping("/form")
    public String form(@RequestParam(required = false) Integer id, Model model) {
        if (id != null) {
            model.addAttribute("student", studentService.findById(id));
        }
        return "student/form";
    }

    @PostMapping("/save")
    public String save(Student student) {
        if (student.getId() == null) {
            studentService.save(student);
        } else {
            studentService.update(student);
        }
        return "redirect:/student/list";
    }

    @GetMapping("/list")
    public String list(Model model) {
        model.addAttribute("students", studentService.findAll());
        return "student/list";
    }

    @GetMapping("/search")
    public String search(@RequestParam(required = false) String name,
                         @RequestParam(required = false) String phone,
                         @RequestParam(required = false) String gender,
                         Model model) {
        model.addAttribute("students", studentService.search(name, phone, gender));
        return "student/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Integer id) {
        studentService.deleteById(id);
        return "redirect:/student/list";
    }
} 