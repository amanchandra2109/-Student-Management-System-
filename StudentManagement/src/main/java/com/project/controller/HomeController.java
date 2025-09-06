package com.project.controller;


import com.project.model.Student;
import com.project.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class HomeController {


    @Autowired
    private StudentService service;


    @RequestMapping("/")
    public String home(Model model){
        List<Student> students=service.getAll();
        model.addAttribute("students", students);
        return "home";
    }





@PostMapping("/addStudent")
    public String addButton(@ModelAttribute Student student){

        service.addStudent(student);
        return "redirect:/";
    }

    @RequestMapping("/deleteStudent")
    public String deleteStudent(@RequestParam("rollno") int rollno){
        service.deleteStudent(rollno);
        return "redirect:/";
    }


    @RequestMapping("/updateStudent")
    public String update(@RequestParam("rollno")int rollno,Model model){

        Student s=service.findById(rollno);

        model.addAttribute(s);
        return "update";
    }


    @RequestMapping("/updateButton")
    public String updateButton(@ModelAttribute Student student){
        service.addStudent(student);
        return "/";

    }









}
