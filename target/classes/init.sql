-- 系统用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    nickname VARCHAR(50) COMMENT '昵称',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    avatar VARCHAR(200) COMMENT '头像',
    status TINYINT DEFAULT 0 COMMENT '状态：0-正常，1-禁用',
    dept_id BIGINT COMMENT '部门ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    create_by VARCHAR(50) COMMENT '创建者',
    update_by VARCHAR(50) COMMENT '更新者',
    remark VARCHAR(500) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 系统角色表
CREATE TABLE IF NOT EXISTS sys_role (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '角色ID',
    role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
    role_key VARCHAR(50) NOT NULL UNIQUE COMMENT '角色权限字符串',
    role_sort INT DEFAULT 0 COMMENT '显示顺序',
    status TINYINT DEFAULT 0 COMMENT '状态：0-正常，1-禁用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    create_by VARCHAR(50) COMMENT '创建者',
    update_by VARCHAR(50) COMMENT '更新者',
    remark VARCHAR(500) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统角色表';

-- 用户角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    PRIMARY KEY (user_id, role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- 系统菜单表
CREATE TABLE IF NOT EXISTS sys_menu (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '菜单ID',
    menu_name VARCHAR(50) NOT NULL COMMENT '菜单名称',
    parent_id BIGINT DEFAULT 0 COMMENT '父菜单ID',
    order_num INT DEFAULT 0 COMMENT '显示顺序',
    path VARCHAR(200) COMMENT '路由地址',
    component VARCHAR(255) COMMENT '组件路径',
    query_param VARCHAR(255) COMMENT '路由参数',
    is_frame TINYINT DEFAULT 1 COMMENT '是否为外链（0是 1否）',
    is_cache TINYINT DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
    menu_type CHAR(1) DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
    visible CHAR(1) DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
    status CHAR(1) DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
    perms VARCHAR(100) COMMENT '权限标识',
    icon VARCHAR(100) COMMENT '菜单图标',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    create_by VARCHAR(50) COMMENT '创建者',
    update_by VARCHAR(50) COMMENT '更新者',
    remark VARCHAR(500) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统菜单表';

-- 角色菜单关联表
CREATE TABLE IF NOT EXISTS sys_role_menu (
    role_id BIGINT NOT NULL COMMENT '角色ID',
    menu_id BIGINT NOT NULL COMMENT '菜单ID',
    PRIMARY KEY (role_id, menu_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色菜单关联表';

-- 系统部门表
CREATE TABLE IF NOT EXISTS sys_dept (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '部门ID',
    parent_id BIGINT DEFAULT 0 COMMENT '父部门ID',
    ancestors VARCHAR(50) DEFAULT '' COMMENT '祖级列表',
    dept_name VARCHAR(30) NOT NULL COMMENT '部门名称',
    order_num INT DEFAULT 0 COMMENT '显示顺序',
    leader VARCHAR(20) COMMENT '负责人',
    phone VARCHAR(11) COMMENT '联系电话',
    email VARCHAR(50) COMMENT '邮箱',
    status CHAR(1) DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    create_by VARCHAR(50) COMMENT '创建者',
    update_by VARCHAR(50) COMMENT '更新者'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统部门表';

-- 系统字典类型表
CREATE TABLE IF NOT EXISTS sys_dict_type (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '字典主键',
    dict_name VARCHAR(100) DEFAULT '' COMMENT '字典名称',
    dict_type VARCHAR(100) DEFAULT '' COMMENT '字典类型',
    status CHAR(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    create_by VARCHAR(50) COMMENT '创建者',
    update_by VARCHAR(50) COMMENT '更新者',
    remark VARCHAR(500) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统字典类型表';

-- 系统字典数据表
CREATE TABLE IF NOT EXISTS sys_dict_data (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '字典编码',
    dict_sort INT DEFAULT 0 COMMENT '字典排序',
    dict_label VARCHAR(100) DEFAULT '' COMMENT '字典标签',
    dict_value VARCHAR(100) DEFAULT '' COMMENT '字典键值',
    dict_type VARCHAR(100) DEFAULT '' COMMENT '字典类型',
    css_class VARCHAR(100) COMMENT '样式属性（其他样式扩展）',
    list_class VARCHAR(100) COMMENT '表格回显样式',
    is_default CHAR(1) DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
    status CHAR(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    create_by VARCHAR(50) COMMENT '创建者',
    update_by VARCHAR(50) COMMENT '更新者',
    remark VARCHAR(500) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统字典数据表';

-- 插入初始数据
-- 插入管理员用户（密码：admin，使用BCrypt加密）
INSERT INTO sys_user (id, username, password, nickname, email, status, create_by, remark) VALUES 
(1, 'admin', '$2a$10$7JB720yubVSOfvVWbfXCNOaWpDDvNVjpBYJvuisgfQMM1WcF/U1JG', '管理员', 'admin@openhands.com', 0, 'system', '管理员用户');

-- 插入角色
INSERT INTO sys_role (id, role_name, role_key, role_sort, status, create_by, remark) VALUES 
(1, '超级管理员', 'admin', 1, 0, 'system', '超级管理员'),
(2, '普通用户', 'user', 2, 0, 'system', '普通用户');

-- 插入用户角色关联
INSERT INTO sys_user_role (user_id, role_id) VALUES (1, 1);

-- 插入部门
INSERT INTO sys_dept (id, parent_id, ancestors, dept_name, order_num, leader, status, create_by) VALUES 
(100, 0, '0', 'OpenHands科技', 0, 'OpenHands', '0', 'system'),
(101, 100, '0,100', '深圳总公司', 1, 'OpenHands', '0', 'system'),
(102, 100, '0,100', '长沙分公司', 2, 'OpenHands', '0', 'system'),
(103, 101, '0,100,101', '研发部门', 1, 'OpenHands', '0', 'system'),
(104, 101, '0,100,101', '市场部门', 2, 'OpenHands', '0', 'system'),
(105, 101, '0,100,101', '测试部门', 3, 'OpenHands', '0', 'system'),
(106, 101, '0,100,101', '财务部门', 4, 'OpenHands', '0', 'system'),
(107, 101, '0,100,101', '运维部门', 5, 'OpenHands', '0', 'system'),
(108, 102, '0,100,102', '市场部门', 1, 'OpenHands', '0', 'system'),
(109, 102, '0,100,102', '财务部门', 2, 'OpenHands', '0', 'system');

-- 插入菜单
INSERT INTO sys_menu (id, menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, remark) VALUES
(1, '系统管理', 0, 1, 'system', NULL, 1, 0, 'M', '0', '0', '', 'system', 'system', '系统管理目录'),
(2, '系统监控', 0, 2, 'monitor', NULL, 1, 0, 'M', '0', '0', '', 'monitor', 'system', '系统监控目录'),
(3, '系统工具', 0, 3, 'tool', NULL, 1, 0, 'M', '0', '0', '', 'tool', 'system', '系统工具目录'),
(100, '用户管理', 1, 1, 'user', 'system/user/index', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'system', '用户管理菜单'),
(101, '角色管理', 1, 2, 'role', 'system/role/index', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'system', '角色管理菜单'),
(102, '菜单管理', 1, 3, 'menu', 'system/menu/index', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'system', '菜单管理菜单'),
(103, '部门管理', 1, 4, 'dept', 'system/dept/index', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'system', '部门管理菜单'),
(104, '岗位管理', 1, 5, 'post', 'system/post/index', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'system', '岗位管理菜单'),
(105, '字典管理', 1, 6, 'dict', 'system/dict/index', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'system', '字典管理菜单'),
(106, '参数设置', 1, 7, 'config', 'system/config/index', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'system', '参数设置菜单'),
(107, '通知公告', 1, 8, 'notice', 'system/notice/index', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'system', '通知公告菜单'),
(108, '日志管理', 1, 9, 'log', '', 1, 0, 'M', '0', '0', '', 'log', 'system', '日志管理菜单'),
(109, '在线用户', 2, 1, 'online', 'monitor/online/index', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'system', '在线用户菜单'),
(110, '定时任务', 2, 2, 'job', 'monitor/job/index', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'system', '定时任务菜单'),
(111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'system', '数据监控菜单'),
(112, '服务监控', 2, 4, 'server', 'monitor/server/index', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'system', '服务监控菜单'),
(113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'system', '缓存监控菜单'),
(114, '表单构建', 3, 1, 'build', 'tool/build/index', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'system', '表单构建菜单'),
(115, '代码生成', 3, 2, 'gen', 'tool/gen/index', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'system', '代码生成菜单'),
(116, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'system', '系统接口菜单');

-- 插入角色菜单关联（超级管理员拥有所有菜单权限）
INSERT INTO sys_role_menu (role_id, menu_id) VALUES 
(1, 1), (1, 2), (1, 3), (1, 100), (1, 101), (1, 102), (1, 103), (1, 104), (1, 105), (1, 106), (1, 107), (1, 108), (1, 109), (1, 110), (1, 111), (1, 112), (1, 113), (1, 114), (1, 115), (1, 116);

-- 插入字典类型
INSERT INTO sys_dict_type (id, dict_name, dict_type, status, create_by, remark) VALUES 
(1, '用户性别', 'sys_user_sex', '0', 'system', '用户性别列表'),
(2, '菜单状态', 'sys_show_hide', '0', 'system', '菜单状态列表'),
(3, '系统开关', 'sys_normal_disable', '0', 'system', '系统开关列表'),
(4, '任务状态', 'sys_job_status', '0', 'system', '任务状态列表'),
(5, '任务分组', 'sys_job_group', '0', 'system', '任务分组列表'),
(6, '系统是否', 'sys_yes_no', '0', 'system', '系统是否列表'),
(7, '通知类型', 'sys_notice_type', '0', 'system', '通知类型列表'),
(8, '通知状态', 'sys_notice_status', '0', 'system', '通知状态列表'),
(9, '操作类型', 'sys_oper_type', '0', 'system', '操作类型列表'),
(10, '系统状态', 'sys_common_status', '0', 'system', '登录状态列表');

-- 插入字典数据
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, remark) VALUES 
(1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'system', '性别男'),
(2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'system', '性别女'),
(3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'system', '性别未知'),
(1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'system', '显示菜单'),
(2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'system', '隐藏菜单'),
(1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'system', '正常状态'),
(2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'system', '停用状态'),
(1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'system', '正常状态'),
(2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'system', '停用状态'),
(1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'system', '默认分组'),
(2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'system', '系统分组'),
(1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'system', '系统默认是'),
(2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'system', '系统默认否'),
(1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'system', '通知'),
(2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'system', '公告'),
(1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'system', '正常状态'),
(2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'system', '关闭状态'),
(1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'system', '新增操作'),
(2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'system', '修改操作'),
(3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'system', '删除操作'),
(4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'system', '授权操作'),
(5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'system', '导出操作'),
(6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'system', '导入操作'),
(7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'system', '强退操作'),
(8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'system', '生成操作'),
(9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'system', '清空操作'),
(1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'system', '正常状态'),
(2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'system', '停用状态');