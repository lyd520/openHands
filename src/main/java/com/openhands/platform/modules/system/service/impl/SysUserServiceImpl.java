package com.openhands.platform.modules.system.service.impl;

import com.openhands.platform.modules.system.entity.SysUser;
import com.openhands.platform.modules.system.mapper.SysUserMapper;
import com.openhands.platform.modules.system.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Set;

/**
 * 系统用户服务实现
 * 
 * @author OpenHands
 * @since 1.0.0
 */
@Service
public class SysUserServiceImpl implements SysUserService {
    
    @Autowired
    private SysUserMapper sysUserMapper;
    
    @Override
    public SysUser getUserByUsername(String username) {
        return sysUserMapper.selectByUsername(username);
    }
    
    @Override
    public Set<String> getUserRoles(String username) {
        return sysUserMapper.selectRolesByUsername(username);
    }
    
    @Override
    public Set<String> getUserPermissions(String username) {
        return sysUserMapper.selectPermissionsByUsername(username);
    }
}