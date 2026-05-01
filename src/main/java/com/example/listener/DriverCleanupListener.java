package com.example.listener; // 确保包名与实际目录一致

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.sql.Driver;
import java.sql.DriverManager;
import java.util.Enumeration;

public class DriverCleanupListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("DriverCleanupListener 初始化成功");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // 注销所有 MySQL JDBC 驱动
        try {
            Enumeration<Driver> drivers = DriverManager.getDrivers();
            while (drivers.hasMoreElements()) {
                Driver driver = drivers.nextElement();
                if (driver.getClass().getName().contains("com.mysql.jdbc.Driver")) {
                    DriverManager.deregisterDriver(driver);
                    System.out.println("已注销 MySQL JDBC 驱动");
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); // 打印异常
        }

        // 关闭 MySQL 连接清理线程
        try {
            Class.forName("com.mysql.jdbc.AbandonedConnectionCleanupThread");
            java.lang.reflect.Method shutdownMethod =
                    Class.forName("com.mysql.jdbc.AbandonedConnectionCleanupThread")
                            .getMethod("shutdown");
            shutdownMethod.invoke(null);
            System.out.println("已关闭 AbandonedConnectionCleanupThread");
        } catch (Exception e) {
            e.printStackTrace(); // 打印异常
        }
    }
}