package com.project.service;

import com.project.model.Student;
import com.project.repo.StudentRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;


@Service
public class StudentService {
    @Autowired
    private StudentRepo repo;


    public List<Student> getAll(){
       return  repo.findAll();
    }


    public void addStudent(Student student) {
        repo.save(student);
    }

    public void deleteStudent(int id) {
        repo.deleteById(id);
    }

    public void updateStudent(Student student) {
        repo.save(student);
    }


    public Student findById(int id){
       return repo.findById(id).orElse(null);
    }
}
