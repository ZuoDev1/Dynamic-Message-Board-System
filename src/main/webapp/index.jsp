<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ page import="java.util.Date" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html lang="zh-CN">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>小小留言本 - 首页</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <script>
        // 配置Tailwind主题
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#3B82F6',
                        secondary: '#10B981',
                        accent: '#6366F1',
                        neutral: '#1F2937',
                        'neutral-light': '#F3F4F6',
                    },
                    fontFamily: {
                        inter: ['Inter', 'system-ui', 'sans-serif'],
                    },
                }
            }
        }
    </script>
    <style type="text/tailwindcss">
        @layer utilities {
            .content-auto {
                content-visibility: auto;
            }
            .card-shadow {
                box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.02);
            }
            .btn-hover {
                @apply transition-all duration-300 hover:shadow-lg hover:-translate-y-1;
            }
            .status-pulse {
                animation: pulse 2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
            }
            @keyframes pulse {
                0%, 100% {
                    opacity: 1;
                }
                50% {
                    opacity: 0.7;
                }
            }
        }
    </style>
</head>
<body class="bg-gradient-to-br from-blue-50 to-indigo-50 min-h-screen font-inter text-neutral">
<!-- 页面背景装饰 -->
<div class="fixed inset-0 overflow-hidden pointer-events-none">
    <div class="absolute -right-40 -top-40 w-96 h-96 bg-primary/10 rounded-full blur-3xl"></div>
    <div class="absolute left-1/2 top-1/3 w-72 h-72 bg-secondary/10 rounded-full blur-3xl"></div>
    <div class="absolute -left-20 bottom-10 w-80 h-80 bg-accent/10 rounded-full blur-3xl"></div>
</div>

<div class="relative min-h-screen flex flex-col">
    <!-- 顶部导航 -->
    <header class="bg-white/80 backdrop-blur-md border-b border-gray-200/50 sticky top-0 z-50 transition-all duration-300">
        <div class="container mx-auto px-4 py-4 flex justify-between items-center">
            <div class="flex items-center space-x-2">
                <i class="fa fa-comments text-primary text-2xl"></i>
                <h1 class="text-xl font-bold text-neutral">小小留言本</h1>
            </div>
            <nav class="hidden md:flex items-center space-x-6">
                <!-- 导航栏的"留言列表"按钮，点击触发跳转 -->
                <a id="navMessageList" href="javascript:void(0)" onclick="redirectToMessages()" class="text-neutral hover:text-primary transition-colors btn-hover">
                    <i class="fa fa-list-ul mr-1"></i> 留言列表
                </a>
                <!-- 动态显示"用户登入/登出"按钮 -->
                <a id="loginLogoutBtn" href="${pageContext.request.contextPath}/user/login" class="text-neutral hover:text-primary transition-colors btn-hover">
                    <i class="fa fa-user mr-1"></i> <span id="loginText">用户登入</span>
                </a>
            </nav>
            <button class="md:hidden text-neutral text-xl">
                <i class="fa fa-bars"></i>
            </button>
        </div>
    </header>

    <!-- 主内容区 -->
    <main class="flex-grow container mx-auto px-4 py-12 md:py-20">
        <div class="max-w-4xl mx-auto">
            <!-- 欢迎信息 -->
            <div class="text-center mb-12 md:mb-16">
                <h2 class="text-[clamp(2rem,5vw,3.5rem)] font-bold text-neutral mb-4 bg-clip-text text-transparent bg-gradient-to-r from-primary to-accent">
                    欢迎使用小小留言本
                </h2>
                <p class="text-lg text-gray-600 max-w-2xl mx-auto">
                    一个安全、便捷的在线留言平台，让您的声音被听见
                </p>
            </div>

            <!-- 状态卡片 -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-12">
                <div class="bg-white/90 backdrop-blur-sm rounded-xl p-6 shadow-lg border border-gray-100 card-shadow transform transition-all duration-300 hover:shadow-xl">
                    <div class="flex items-center mb-4">
                        <div class="w-10 h-10 rounded-full bg-primary/10 flex items-center justify-center mr-3">
                            <i class="fa fa-server text-primary"></i>
                        </div>
                        <h3 class="text-lg font-semibold">服务器状态</h3>
                    </div>
                    <div class="space-y-3">
                        <p class="text-sm text-gray-600">
                            <span class="font-medium text-neutral">当前时间:</span>
                            <span class="ml-2"><span id="currentTime"></span></span>
                        </p>
                        <p class="text-sm text-gray-600">
                            <span class="font-medium text-neutral">服务器信息:</span>
                            <span class="ml-2"><%= application.getServerInfo() %></span>
                        </p>
                        <p class="text-sm text-gray-600">
                            <span class="font-medium text-neutral">数据库驱动:</span>
                            <span class="ml-2">
                                <%
                                    boolean dbConnected = false;
                                    try {
                                        Class.forName("com.mysql.jdbc.Driver");
                                        dbConnected = true;
                                    } catch (ClassNotFoundException e) {
                                        dbConnected = false;
                                    }

                                    if(dbConnected) {
                                %>
                                <span class="inline-flex items-center text-secondary">
                                    <i class="fa fa-check-circle mr-1"></i> 已加载 (MySQL JDBC Driver 5.1)
                                </span>
                                <% } else { %>
                                <span class="inline-flex items-center text-red-500">
                                    <i class="fa fa-exclamation-circle mr-1"></i> 未找到数据库驱动!
                                </span>
                                <% } %>
                            </span>
                        </p>
                    </div>
                </div>

                <div class="bg-white/90 backdrop-blur-sm rounded-xl p-6 shadow-lg border border-gray-100 card-shadow transform transition-all duration-300 hover:shadow-xl">
                    <div class="flex items-center mb-4">
                        <div class="w-10 h-10 rounded-full bg-accent/10 flex items-center justify-center mr-3">
                            <i class="fa fa-info-circle text-accent"></i>
                        </div>
                        <h3 class="text-lg font-semibold">系统信息</h3>
                    </div>
                    <div class="space-y-3">
                        <p class="text-sm text-gray-600">
                            <span class="font-medium text-neutral">Java 版本:</span>
                            <span class="ml-2"><%= System.getProperty("java.version") %></span>
                        </p>
                        <p class="text-sm text-gray-600">
                            <span class="font-medium text-neutral">操作系统:</span>
                            <span class="ml-2"><%= System.getProperty("os.name") %> <%= System.getProperty("os.version") %></span>
                        </p>
                        <p class="text-sm text-gray-600">
                            <span class="font-medium text-neutral">服务器运行状态:</span>
                            <span class="ml-2 status-pulse">正常运行中</span>
                        </p>
                    </div>
                </div>
            </div>

            <!-- 操作按钮 -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 max-w-2xl mx-auto mb-16">
                <!-- 浏览留言按钮，点击触发跳转 -->
                <div onclick="redirectToMessages()" class="bg-white/90 backdrop-blur-sm rounded-xl p-6 shadow-lg border border-gray-100 card-shadow flex flex-col items-center justify-center text-center transform transition-all duration-300 hover:shadow-xl hover:bg-primary/5 btn-hover cursor-pointer">
                    <div class="w-14 h-14 rounded-full bg-primary/10 flex items-center justify-center mb-4">
                        <i class="fa fa-comments text-2xl text-primary"></i>
                    </div>
                    <h3 class="text-lg font-semibold mb-2">浏览留言</h3>
                    <p class="text-sm text-gray-600">查看所有用户的留言内容</p>
                </div>

                <!-- 用户登录按钮 -->
                <a id="userLoginBtn" href="${pageContext.request.contextPath}/user/login" class="bg-white/90 backdrop-blur-sm rounded-xl p-6 shadow-lg border border-gray-100 card-shadow flex flex-col items-center justify-center text-center transform transition-all duration-300 hover:shadow-xl hover:bg-primary/5 btn-hover">
                    <div class="w-14 h-14 rounded-full bg-primary/10 flex items-center justify-center mb-4">
                        <i class="fa fa-sign-in text-2xl text-primary"></i>
                    </div>
                    <h3 class="text-lg font-semibold mb-2">用户登录</h3>
                    <p class="text-sm text-gray-600">登录后可发表和管理留言</p>
                </a>
            </div>
        </div>
    </main>

    <!-- 页脚 -->
    <footer class="bg-white/80 backdrop-blur-md border-t border-gray-200/50 py-6">
        <div class="container mx-auto px-4 text-center text-gray-600 text-sm">
            <p>&copy; 2025 留言本系统. 保留所有权利.</p>
            <div class="flex justify-center space-x-4 mt-3">
                <a href="https://www.github.com" class="text-gray-500 hover:text-primary transition-colors">
                    <i class="fa fa-github"></i>
                </a>
                <a href="https://www.x.com" class="text-gray-500 hover:text-primary transition-colors">
                    <i class="fa fa-twitter"></i>
                </a>
                <a href="https://mail.qq.com" class="text-gray-500 hover:text-primary transition-colors">
                    <i class="fa fa-envelope"></i>
                </a>
            </div>
        </div>
    </footer>
</div>

<script>
    // 重定向到留言列表
    function redirectToMessages() {
        window.location.href = '${pageContext.request.contextPath}/message/getAll';
    }

    // 实时时间更新（精确到秒）
    function updateTime() {
        const now = new Date();
        // 格式化时间：年-月-日 时:分:秒（24小时制）
        const formattedTime = now.toLocaleString('zh-CN', {
            year: 'numeric',
            month: '2-digit',
            day: '2-digit',
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit',
            hour12: false
        });
        // 确保元素加载完成后再更新
        const timeElement = document.getElementById('currentTime');
        if (timeElement) {
            timeElement.textContent = formattedTime;
        }
    }

    // 检查用户登录状态并更新UI
    document.addEventListener('DOMContentLoaded', function() {
        // 关键修复：在DOM加载完成后才初始化时间，确保能找到currentTime元素
        updateTime(); // 首次加载立即更新一次
        setInterval(updateTime, 1000); // 每秒更新一次

        // 检查是否有登录成功的参数
        const urlParams = new URLSearchParams(window.location.search);
        const loginSuccess = urlParams.get('loginSuccess');

        // 如果是登录成功后跳转回来，显示成功提示
        if (loginSuccess === 'true') {
            showToast('登录成功！');
        }

        // 检查Session中是否有用户信息
        checkLoginStatus();
    });

    // 检查登录状态
    function checkLoginStatus() {
        fetch('${pageContext.request.contextPath}/user/checkLogin')
            .then(response => response.text())
            .then(data => {
                try {
                    const result = JSON.parse(data);

                    if (result.isLoggedIn) {
                        // 用户已登录，更新UI
                        updateUIForLoggedIn(result.username);
                    } else {
                        // 用户未登录，更新UI
                        updateUIForLoggedOut();
                    }
                } catch (error) {
                    console.error('解析登录状态失败:', error);
                    updateUIForLoggedOut();
                }
            })
            .catch(error => {
                console.error('检查登录状态失败:', error);
                updateUIForLoggedOut();
            });
    }

    // 更新已登录状态的UI
    function updateUIForLoggedIn(username) {
        // 更新导航栏
        const loginLogoutBtn = document.getElementById('loginLogoutBtn');
        const loginText = document.getElementById('loginText');
        const userLoginBtn = document.getElementById('userLoginBtn');

        // 修改登录按钮为红色的登出按钮
        loginText.textContent = '用户登出';
        loginText.classList.add('text-red-500');
        loginLogoutBtn.href = 'javascript:void(0)';
        loginLogoutBtn.onclick = logout;

        // 已登录状态下，"用户登录"按钮改为留言列表入口
        userLoginBtn.href = 'javascript:void(0)';
        userLoginBtn.onclick = redirectToMessages;
    }

    // 更新未登录状态的UI
    function updateUIForLoggedOut() {
        // 更新导航栏
        const loginLogoutBtn = document.getElementById('loginLogoutBtn');
        const loginText = document.getElementById('loginText');
        const userLoginBtn = document.getElementById('userLoginBtn');

        // 恢复为普通的登录按钮
        loginText.textContent = '用户登入';
        loginText.classList.remove('text-red-500');
        loginLogoutBtn.href = '${pageContext.request.contextPath}/user/login';
        loginLogoutBtn.onclick = null;

        // 未登录状态下，按钮指向登录页
        userLoginBtn.href = '${pageContext.request.contextPath}/user/login';
        userLoginBtn.onclick = null;
    }

    // 登出函数
    function logout() {
        fetch('${pageContext.request.contextPath}/user/logout')
            .then(response => response.text())
            .then(data => {
                try {
                    const result = JSON.parse(data);
                    if (result.success) {
                        showToast('已成功登出！');
                        updateUIForLoggedOut();
                        // 登出后跳转到首页
                        setTimeout(() => {
                            window.location.href = '${pageContext.request.contextPath}/';
                        }, 1500);
                    } else {
                        showToast('登出失败: ' + (result.message || '请重试'));
                    }
                } catch (error) {
                    console.error('解析登出结果失败:', error);
                    showToast('登出失败，请稍后再试！');
                }
            })
            .catch(error => {
                console.error('登出失败:', error);
                showToast('登出失败，请稍后再试！');
            });
    }

    // 显示提示消息
    function showToast(message) {
        const toast = document.createElement('div');
        toast.className = 'fixed bottom-4 right-4 bg-gray-800 text-white px-4 py-2 rounded-md shadow-lg z-50 transform translate-y-10 opacity-0 transition-all duration-300';
        toast.textContent = message;

        document.body.appendChild(toast);

        setTimeout(() => {
            toast.classList.remove('translate-y-10', 'opacity-0');
        }, 10);

        setTimeout(() => {
            toast.classList.add('translate-y-10', 'opacity-0');
            setTimeout(() => {
                document.body.removeChild(toast);
            }, 300);
        }, 3000);
    }

    // 移动端菜单切换
    document.querySelector('.md\\:hidden').addEventListener('click', function() {
        const nav = document.querySelector('nav');
        nav.classList.toggle('hidden');
        nav.classList.toggle('flex');
        nav.classList.toggle('flex-col');
        nav.classList.toggle('absolute');
        nav.classList.toggle('top-16');
        nav.classList.toggle('right-4');
        nav.classList.toggle('bg-white');
        nav.classList.toggle('p-4');
        nav.classList.toggle('rounded-lg');
        nav.classList.toggle('shadow-lg');
    });
</script>
</body>
</html>