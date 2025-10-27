package com.itll.springbootpethome.pojo;

import lombok.Data;

/**
 * 部门实体类
 */
@Data
public class Dept {
 private Long id;//
 private String sn;//部门编号
 private String name;//部门名称
 private String dirPath;//部门的上级分类层级id
 private Integer state;//部门状态 - 1启用，0禁用
 private Long managerId;//部门管理员，关联Employee表id
 private Long parentId;//上级部门

 //部门管理员与员工表形成一对一
 private Emp manager;
 //上级部门
 private Dept parent;
}
