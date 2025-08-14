package com.openhands.platform.modules.system.service;

import com.openhands.platform.modules.system.entity.SysUser;

import java.util.Set;

/**
 * 系统用户服务接口
 * 
 * @author OpenHands
 * @since 1.0.0
 */
public interface SysUserService {
    
    /**
     * 根据用户名获取用户
     */
    SysUser getUserByUsername(String username);
    
    /**
     * 根据用户名查找用户
     */
    default SysUser findByUsername(String username) {
        return getUserByUsername(username);
    }
    
    /**
     * 获取用户角色
     */
    Set<String> getUserRoles(String username);
    
    /**
     * 获取用户权限
     */
    Set<String> getUserPermissions(String username);
}