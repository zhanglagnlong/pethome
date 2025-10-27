package com.itll.springbootpethome.mapper;

import com.itll.springbootpethome.pojo.Dept;
import com.itll.springbootpethome.pojo.QueryPage;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
@Mapper
public interface DeptMapper {
    List<Dept> selectAll();

    Long getDeptConditionCount(QueryPage queryPage);

    List<Dept> getDataList(QueryPage queryPage);

    void insert(Dept dept);

    void update(Dept dept);

    void deleteById(Integer id);

    void deleteBatch(@Param("ids") List<Integer> ids);

    Dept selectById(Long parentId);
}
