package com.factory.service.impl;

import com.factory.entity.Student;
import com.factory.mapper.StudentMapper;
import com.factory.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class StudentServiceImpl implements StudentService {
    
    @Autowired
    private StudentMapper studentMapper;

    @Override
    public List<Student> findAll() {
        return studentMapper.selectAll();
    }

    @Override
    public Student findById(Integer id) {
        return studentMapper.selectById(id);
    }

    @Override
    public boolean save(Student employee) {
        return studentMapper.insert(employee) > 0;
    }

    @Override
    public boolean update(Student employee) {
        return studentMapper.update(employee) > 0;
    }

    @Override
    public boolean deleteById(Integer id) {
        return studentMapper.deleteById(id) > 0;
    }

    @Override
    public List<Student> search(String name, String phone, String gender) {
        return studentMapper.search(name, phone, gender);
    }
}