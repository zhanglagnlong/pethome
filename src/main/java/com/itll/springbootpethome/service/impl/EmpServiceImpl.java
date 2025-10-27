package com.itll.springbootpethome.service.impl;

import com.itll.springbootpethome.mapper.EmpMapper;
import com.itll.springbootpethome.pojo.Emp;
import com.itll.springbootpethome.service.EmpService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class EmpServiceImpl implements EmpService {
    @Autowired
    private EmpMapper empMapper;

    @Override
    public List<Emp> selectEmpAll() {
        return empMapper.selectAll();
    }
}
