package com.example.studentservice.soap;

import com.example.studentservice.model.Student;
import org.springframework.stereotype.Component;
import org.springframework.ws.server.endpoint.annotation.Endpoint;
import org.springframework.ws.server.endpoint.annotation.PayloadRoot;
import org.springframework.ws.server.endpoint.annotation.ResponsePayload;

import java.util.HashMap;
import java.util.Map;

@Endpoint
@Component
public class StudentSoapService {

    private static final String NAMESPACE_URI = "http://www.example.com/studentservice";
    private static final Map<String, Student> students = new HashMap<>();

    public StudentSoapService() {
        students.put("S1001", new Student("S1001", "Dinithi", "IT", 3.7));
        students.put("S1002", new Student("S1002", "Kasun", "CS", 3.5));
    }

    @PayloadRoot(namespace = NAMESPACE_URI, localPart = "GetStudentRequest")
    @ResponsePayload
    public Student getStudent(String studentId) {
        return students.getOrDefault(studentId, null);
    }

    @PayloadRoot(namespace = NAMESPACE_URI, localPart = "GetAllStudentsRequest")
    @ResponsePayload
    public Map<String, Student> getAllStudents() {
        return new HashMap<>(students);
    }
}
