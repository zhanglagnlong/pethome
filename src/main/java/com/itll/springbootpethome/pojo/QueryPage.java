package com.itll.springbootpethome.pojo;

import lombok.Data;

@Data
public class QueryPage{
    private Integer pageNum;
    private Integer pageSize;
    private String name;

    public Integer getStartIndex(){

        return (pageNum-1)*pageSize;
    }
}
