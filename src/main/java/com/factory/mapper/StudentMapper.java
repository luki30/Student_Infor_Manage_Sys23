package com.factory.mapper;

import com.factory.entity.Student;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

@Mapper
public interface StudentMapper {
    // 查询所有学生
    List<Student> selectAll();
    
    // 根据ID查询学生
    Student selectById(Integer id);
    
    // 新增学生
    int insert(Student employee);
    
    // 更新学生信息
    int update(Student employee);
    
    // 删除学生
    int deleteById(Integer id);
    
    // 搜索学生
    List<Student> search(@Param("name") String name,
                         @Param("phone") String phone,
                         @Param("gender") String gender);
} 