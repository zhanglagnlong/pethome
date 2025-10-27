package com.itll.springbootpethome.service;

import com.itll.springbootpethome.pojo.Dept;
import com.itll.springbootpethome.pojo.PageBean;
import com.itll.springbootpethome.pojo.QueryPage;

import java.util.List;

public interface DeptService {
    List<Dept> selectDeptAll();

    PageBean<Dept> selectQueryPageAll(QueryPage queryPage);

    void insertDept(Dept dept);


    void updateDept(Dept dept);

    void deleteById(Integer id);

    void deleteBatchDept(List<Integer> ids);
}
