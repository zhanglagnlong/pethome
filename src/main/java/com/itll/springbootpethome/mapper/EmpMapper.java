package com.itll.springbootpethome.mapper;

import com.itll.springbootpethome.pojo.Emp;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface EmpMapper {

    List<Emp> selectAll();

    Emp selectById(Long managerId);
}
