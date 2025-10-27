package com.itll.springbootpethome.service.impl;

import com.itll.springbootpethome.mapper.DeptMapper;
import com.itll.springbootpethome.mapper.EmpMapper;
import com.itll.springbootpethome.pojo.Dept;
import com.itll.springbootpethome.pojo.Emp;
import com.itll.springbootpethome.pojo.PageBean;
import com.itll.springbootpethome.pojo.QueryPage;
import com.itll.springbootpethome.service.DeptService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
@Service
public class DeptServiceImpl implements DeptService {
    @Autowired
    private DeptMapper deptMapper;
    @Autowired
    private EmpMapper empMapper;
    @Override
    public List<Dept> selectDeptAll() {
        return deptMapper.selectAll();
    }

    @Override
    public PageBean<Dept> selectQueryPageAll(QueryPage queryPage) {
        if (queryPage!=null){
            if (queryPage.getPageNum()==null ||queryPage.getPageNum()<=0){
                queryPage.setPageNum(1);
            }
            if (queryPage.getPageSize()==null||queryPage.getPageSize()<=0){
                queryPage.setPageSize(5);
            }

        }else{
            queryPage.setPageNum(1);
            queryPage.setPageSize(5);
        }

        Long total=deptMapper.getDeptConditionCount(queryPage);
        Integer totalPage= (int) Math.ceil(total*1.0/ queryPage.getPageSize());
        if (totalPage!=null && totalPage>0&&totalPage< queryPage.getPageNum()){
            queryPage.setPageNum(totalPage);
        }
        List<Dept> dataList=deptMapper.getDataList(queryPage);
        dataList.forEach(d->{
            //根据管理者id查询对应的员工信息
            Emp emp= empMapper.selectById(d.getManagerId());
            if (emp!=null)
            d.setManager(emp);
            //根据上级部门id查询部门信息
            Dept dept=deptMapper.selectById(d.getParentId());
            if (dept!=null)
            d.setParent(dept);

        });
        return new PageBean<>(total,dataList);
    }

    @Override
    public void insertDept(Dept dept) {
        deptMapper.insert(dept);
    }

    @Override
    public void updateDept(Dept dept) {
        deptMapper.update(dept);
    }

    @Override
    public void deleteById(Integer id) {
        deptMapper.deleteById(id);
    }

    @Override
    public void deleteBatchDept(List<Integer> ids) {
        deptMapper.deleteBatch(ids);
    }
}
