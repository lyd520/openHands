package com.openhands.platform.modules.system.entity;

import com.openhands.platform.core.entity.BaseEntity;

/**
 * 系统用户实体
 * 
 * @author OpenHands
 * @since 1.0.0
 */
public class SysUser extends BaseEntity {
    
    private static final long serialVersionUID = 1L;
    
    /** 用户名 */
    private String username;
    
    /** 密码 */
    private String password;
    
    /** 盐值 */
    private String salt;
    
    /** 昵称 */
    private String nickname;
    
    /** 真实姓名 */
    private String realName;
    
    /** 邮箱 */
    private String email;
    
    /** 手机号 */
    private String mobile;
    
    /** 头像 */
    private String avatar;
    
    /** 性别（0男 1女 2未知） */
    private Integer gender;
    
    /** 生日 */
    private String birthday;
    
    /** 部门ID */
    private Long deptId;
    
    /** 部门名称 */
    private String deptName;
    
    /** 岗位ID */
    private Long postId;
    
    /** 岗位名称 */
    private String postName;
    
    /** 状态（0正常 1停用） */
    private Integer status;
    
    /** 最后登录IP */
    private String loginIp;
    
    /** 最后登录时间 */
    private java.util.Date loginDate;
    
    // Getters and Setters
    public String getUsername() {
        return username;
    }
    
    public void setUsername(String username) {
        this.username = username;
    }
    
    public String getPassword() {
        return password;
    }
    
    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getSalt() {
        return salt;
    }
    
    public void setSalt(String salt) {
        this.salt = salt;
    }
    
    public String getNickname() {
        return nickname;
    }
    
    public void setNickname(String nickname) {
        this.nickname = nickname;
    }
    
    public String getRealName() {
        return realName;
    }
    
    public void setRealName(String realName) {
        this.realName = realName;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getMobile() {
        return mobile;
    }
    
    public void setMobile(String mobile) {
        this.mobile = mobile;
    }
    
    public String getAvatar() {
        return avatar;
    }
    
    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }
    
    public Integer getGender() {
        return gender;
    }
    
    public void setGender(Integer gender) {
        this.gender = gender;
    }
    
    public String getBirthday() {
        return birthday;
    }
    
    public void setBirthday(String birthday) {
        this.birthday = birthday;
    }
    
    public Long getDeptId() {
        return deptId;
    }
    
    public void setDeptId(Long deptId) {
        this.deptId = deptId;
    }
    
    public String getDeptName() {
        return deptName;
    }
    
    public void setDeptName(String deptName) {
        this.deptName = deptName;
    }
    
    public Long getPostId() {
        return postId;
    }
    
    public void setPostId(Long postId) {
        this.postId = postId;
    }
    
    public String getPostName() {
        return postName;
    }
    
    public void setPostName(String postName) {
        this.postName = postName;
    }
    
    public Integer getStatus() {
        return status;
    }
    
    public void setStatus(Integer status) {
        this.status = status;
    }
    
    public String getLoginIp() {
        return loginIp;
    }
    
    public void setLoginIp(String loginIp) {
        this.loginIp = loginIp;
    }
    
    public java.util.Date getLoginDate() {
        return loginDate;
    }
    
    public void setLoginDate(java.util.Date loginDate) {
        this.loginDate = loginDate;
    }
}