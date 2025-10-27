package com.itll.springbootpethome.pojo;

import lombok.Data;

@Data
public class Emp {
 private Long id;//员工ID
 private String username;//员工名称
 private String phone;//员工电话
 private String email;//员工邮箱
 private String salt;//盐值
 private String password;//密码
 private Integer age;//年龄
 private Integer state;//员工状态 - 1启用，0禁用
 private Long departmentId;//所属部门ID
 private Long logininfoId;//登录信息ID
 private Long shopId;//店铺ID

 private Dept dept;

}
