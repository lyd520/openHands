package com.openhands.platform;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.transaction.annotation.EnableTransactionManagement;

/**
 * 快速开发平台启动类
 * 
 * @author OpenHands
 * @since 1.0.0
 */
@SpringBootApplication
@EnableCaching
@EnableTransactionManagement
@MapperScan("com.openhands.platform.**.mapper")
public class RapidDevPlatformApplication {

    public static void main(String[] args) {
        SpringApplication.run(RapidDevPlatformApplication.class, args);
        System.out.println("=================================");
        System.out.println("快速开发平台启动成功！");
        System.out.println("访问地址：http://localhost:12000");
        System.out.println("=================================");
    }
}