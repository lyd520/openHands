package com.openhands.platform.common.result;

import java.io.Serializable;
import java.util.List;

/**
 * 分页结果
 * 
 * @author OpenHands
 * @since 1.0.0
 */
public class PageResult<T> implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    /** 当前页 */
    private int current;
    
    /** 每页大小 */
    private int size;
    
    /** 总记录数 */
    private long total;
    
    /** 总页数 */
    private long pages;
    
    /** 数据列表 */
    private List<T> records;
    
    public PageResult() {}
    
    public PageResult(int current, int size, long total, List<T> records) {
        this.current = current;
        this.size = size;
        this.total = total;
        this.records = records;
        this.pages = (total + size - 1) / size;
    }
    
    /**
     * 创建分页结果
     */
    public static <T> PageResult<T> of(int current, int size, long total, List<T> records) {
        return new PageResult<>(current, size, total, records);
    }
    
    // Getters and Setters
    public int getCurrent() {
        return current;
    }
    
    public void setCurrent(int current) {
        this.current = current;
    }
    
    public int getSize() {
        return size;
    }
    
    public void setSize(int size) {
        this.size = size;
    }
    
    public long getTotal() {
        return total;
    }
    
    public void setTotal(long total) {
        this.total = total;
    }
    
    public long getPages() {
        return pages;
    }
    
    public void setPages(long pages) {
        this.pages = pages;
    }
    
    public List<T> getRecords() {
        return records;
    }
    
    public void setRecords(List<T> records) {
        this.records = records;
    }
}