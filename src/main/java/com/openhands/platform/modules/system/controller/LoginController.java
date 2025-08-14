package com.openhands.platform.modules.system.controller;

import com.openhands.platform.common.result.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

/**
 * 登录控制器
 * 
 * @author OpenHands
 * @since 1.0.0
 */
@Controller
public class LoginController {
    
    @Autowired
    private AuthenticationManager authenticationManager;
    
    /**
     * 登录页面
     */
    @GetMapping("/login")
    public String login() {
        return "login";
    }
    
    /**
     * 首页
     */
    @GetMapping({"/", "/index"})
    public String index() {
        return "index";
    }
    
    /**
     * 登录提交
     */
    @PostMapping("/doLogin")
    @ResponseBody
    public Result<String> doLogin(@RequestParam String username, 
                                  @RequestParam String password) {
        try {
            UsernamePasswordAuthenticationToken token = 
                new UsernamePasswordAuthenticationToken(username, password);
            Authentication authentication = authenticationManager.authenticate(token);
            SecurityContextHolder.getContext().setAuthentication(authentication);
            return Result.success("登录成功");
        } catch (Exception e) {
            return Result.error("登录失败：" + e.getMessage());
        }
    }
    
    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout() {
        SecurityContextHolder.clearContext();
        return "redirect:/login";
    }
    
    /**
     * 无权限页面
     */
    @GetMapping("/403")
    public String unauthorized() {
        return "403";
    }
}