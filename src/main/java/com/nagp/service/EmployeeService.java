package com.nagp.service;

import com.nagp.entity.Employee;
import com.nagp.repository.EmployeeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class EmployeeService {

     @Autowired
     EmployeeRepository repository;

    public Employee saveEmployee(Employee emp){

        return repository.save(emp);
    }

    public List<Employee> getAllEmployee(){

        return repository.findAll();
    }
}
