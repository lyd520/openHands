package com.openhands.platform;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

@SpringBootTest
public class PasswordTest {
    
    @Test
    public void testPassword() {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        
        String plainPassword = "admin";
        String hashedPassword = "$2a$10$7JB720yubVSOfvVWbfXCNOaWpDDvNVjpBYJvuisgfQMM1WcF/U1JG";
        
        boolean matches = encoder.matches(plainPassword, hashedPassword);
        System.out.println("密码匹配结果: " + matches);
        
        // 生成新的密码
        String newHash = encoder.encode(plainPassword);
        System.out.println("新生成的密码: " + newHash);
        
        // 验证新密码
        boolean newMatches = encoder.matches(plainPassword, newHash);
        System.out.println("新密码匹配结果: " + newMatches);
    }
}