package com.openhands.platform.modules.system.mapper;

import com.openhands.platform.modules.system.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.Set;

/**
 * 系统用户Mapper接口
 * 
 * @author OpenHands
 * @since 1.0.0
 */
@Mapper
public interface SysUserMapper {
    
    /**
     * 根据用户名查询用户
     */
    @Select("SELECT * FROM sys_user WHERE username = #{username}")
    SysUser selectByUsername(@Param("username") String username);
    
    /**
     * 根据用户名查询用户角色
     */
    @Select("SELECT r.role_key FROM sys_role r " +
            "INNER JOIN sys_user_role ur ON r.id = ur.role_id " +
            "INNER JOIN sys_user u ON u.id = ur.user_id " +
            "WHERE u.username = #{username} AND r.status = 0")
    Set<String> selectRolesByUsername(@Param("username") String username);
    
    /**
     * 根据用户名查询用户权限
     */
    @Select("SELECT DISTINCT m.perms FROM sys_menu m " +
            "INNER JOIN sys_role_menu rm ON m.id = rm.menu_id " +
            "INNER JOIN sys_user_role ur ON rm.role_id = ur.role_id " +
            "INNER JOIN sys_user u ON u.id = ur.user_id " +
            "WHERE u.username = #{username} AND m.status = '0' AND m.perms IS NOT NULL AND m.perms != ''")
    Set<String> selectPermissionsByUsername(@Param("username") String username);
}