package com.example.studentservice.rest;

import com.example.studentservice.model.Student;
import org.springframework.web.bind.annotation.*;
import java.util.ArrayList;
import java.util.List;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/students")
@CrossOrigin(origins = "*")
public class StudentRestController {

    private static Map<String, Student> students = new HashMap<>();

    static {
        students.put("S1001", new Student("S1001", "Dinithi", "IT", 3.7));
        students.put("S1002", new Student("S1002", "Kasun", "CS", 3.5));
    }

    // GET all students
    @GetMapping(produces = {"application/json", "application/xml"})
    public List<Student> getAllStudents() {
        return new ArrayList<>(students.values());
    }

    // GET student by ID
    @GetMapping(value = "/{id}", produces = {"application/json", "application/xml"})
    public Student getStudent(@PathVariable String id) {
        return students.get(id);
    }

    // POST - Create new student
    @PostMapping(produces = "application/json", consumes = "application/json")
    public Student addStudent(@RequestBody Student student) {
        students.put(student.getId(), student);
        return student;
    }

    // PUT - Update student
    @PutMapping(value = "/{id}", produces = "application/json", consumes = "application/json")
    public Student updateStudent(@PathVariable String id, @RequestBody Student updatedStudent) {
        if (students.containsKey(id)) {
            updatedStudent.setId(id);
            students.put(id, updatedStudent);
            return updatedStudent;
        }
        return null;
    }

    // DELETE student
    @DeleteMapping("/{id}")
    public boolean deleteStudent(@PathVariable String id) {
        return students.remove(id) != null;
    }
}
