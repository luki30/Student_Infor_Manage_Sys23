package com.factory.service;

import com.factory.entity.Student;
import java.util.List;

public interface StudentService {
    // 查询所有员工
    List<Student> findAll();
    
    // 根据ID查询员工
    Student findById(Integer id);
    
    // 新增员工
    boolean save(Student employee);
    
    // 更新员工信息
    boolean update(Student employee);
    
    // 删除员工
    boolean deleteById(Integer id);
    
    // 搜索员工
    List<Student> search(String name, String phone, String gender);
} 