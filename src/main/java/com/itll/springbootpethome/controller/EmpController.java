package com.itll.springbootpethome.controller;

import com.itll.springbootpethome.pojo.Emp;
import com.itll.springbootpethome.pojo.Result;
import com.itll.springbootpethome.service.EmpService;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@CrossOrigin
@RequestMapping("/emp")
@Tag(name = "员工管理接口", description = "部门的增删改查操作")
public class EmpController {
    @Autowired
    private EmpService empService;
    @GetMapping
    public Result selectAll() {
        List<Emp> emps=empService.selectEmpAll();
        return Result.success(emps);
    }

}
