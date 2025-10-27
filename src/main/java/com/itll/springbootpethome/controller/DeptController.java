package com.itll.springbootpethome.controller;

import com.itll.springbootpethome.pojo.Dept;
import com.itll.springbootpethome.pojo.PageBean;
import com.itll.springbootpethome.pojo.QueryPage;
import com.itll.springbootpethome.pojo.Result;
import com.itll.springbootpethome.service.DeptService;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin
@RequestMapping("/dept")
@Tag(name = "部门管理接口", description = "部门的增删改查操作")
public class DeptController {
    @Autowired
    private DeptService deptService;
    @GetMapping
    public List<Dept> selectDeptAll(){
        List<Dept> depts = deptService.selectDeptAll();
        return depts;
    }

    @GetMapping("/page")
    @Tag(name = "分页条件查询", description = "部门的分页查询")
    public PageBean<Dept> selectQueryPageAll(QueryPage queryPage){
        PageBean<Dept> pageBean=deptService.selectQueryPageAll(queryPage);
        return pageBean;
    }

    @PostMapping
    @Tag(name = "新增部门", description = "用于部门的新增")
    public Result insert(Dept dept){
        deptService.insertDept(dept);
        return Result.success("新增部门成功");
    }

    @PutMapping
    @Tag(name = "修改部门", description = "用于部门的修改")
    public Result update(Dept dept){
        deptService.updateDept(dept);
        return Result.success("修改部门成功");
    }
    @DeleteMapping("/{id}")
    @Tag(name = "删除部门", description = "用于部门的删除")
    public Result deleteById(@PathVariable Integer id){
        deptService.deleteById(id);
        return Result.success("删除部门成功");
    }
    @PatchMapping
    @Tag(name = "批量删除部门", description = "用于部门的批量删除")
    public Result deleteBatch(List<Integer> ids){
        deptService.deleteBatchDept(ids);
        return Result.success("批量删除部门成功");
    }

}
