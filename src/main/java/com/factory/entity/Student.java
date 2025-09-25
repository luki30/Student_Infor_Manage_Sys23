package com.factory.entity;

import lombok.Data;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

@Data
public class Student {
    private Integer id;
    private Integer uid;
    private String name;
    private String gender;
    private Integer age;
    private String phone;
    private String grade;
    private String classname;
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate hireDate;

    public Integer getUid() {
        return uid;
    }

}