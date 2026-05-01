<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>用户注册</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <script>
        // 配置Tailwind主题（与登录页面保持一致）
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
        }
    </style>
</head>
<body class="bg-gradient-to-br from-blue-50 to-indigo-50 min-h-screen font-inter flex items-center justify-center p-4">
<!-- 页面背景装饰 -->
<div class="fixed inset-0 overflow-hidden pointer-events-none">
    <div class="absolute -right-40 -top-40 w-96 h-96 bg-primary/10 rounded-full blur-3xl"></div>
    <div class="absolute left-1/2 top-1/3 w-72 h-72 bg-secondary/10 rounded-full blur-3xl"></div>
    <div class="absolute -left-20 bottom-10 w-80 h-80 bg-accent/10 rounded-full blur-3xl"></div>
</div>

<!-- 注册表单卡片 -->
<div class="w-full max-w-md bg-white/90 backdrop-blur-sm rounded-xl shadow-lg border border-gray-100 card-shadow p-6 md:p-8 relative z-10">
    <div class="text-center mb-6">
        <div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-4">
            <i class="fa fa-user-plus text-2xl text-primary"></i>
        </div>
        <h2 class="text-2xl font-bold text-neutral">用户注册</h2>
        <p class="text-gray-500 mt-1">请填写以下信息创建账号</p>
    </div>

    <!-- 注册表单 -->
    <form class="space-y-5" method="post" action="${pageContext.request.contextPath}/user/saveUser">
        <!-- 用户名输入 -->
        <div>
            <label for="name" class="block text-sm font-medium text-gray-700 mb-1">用户名</label>
            <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <i class="fa fa-user text-gray-400"></i>
                </div>
                <input type="text" id="name" name="name" class="w-full pl-10 pr-3 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary/50 focus:border-primary transition-all" placeholder="请输入用户名" required>
            </div>
        </div>

        <!-- 密码输入 -->
        <div>
            <label for="password" class="block text-sm font-medium text-gray-700 mb-1">密码</label>
            <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <i class="fa fa-lock text-gray-400"></i>
                </div>
                <input type="password" id="password" name="password" class="w-full pl-10 pr-3 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary/50 focus:border-primary transition-all" placeholder="请输入密码" required>
            </div>
        </div>

        <!-- 邮箱输入 -->
        <div>
            <label for="email" class="block text-sm font-medium text-gray-700 mb-1">邮箱</label>
            <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <i class="fa fa-envelope text-gray-400"></i>
                </div>
                <input type="email" id="email" name="email" class="w-full pl-10 pr-3 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary/50 focus:border-primary transition-all" placeholder="请输入邮箱" required>
            </div>
        </div>

        <!-- 注册按钮 -->
        <button type="submit" class="w-full bg-primary hover:bg-primary/90 text-white font-medium py-3 px-4 rounded-lg transition-all duration-300 hover:shadow-lg btn-hover flex items-center justify-center">
            <i class="fa fa-user-plus mr-2"></i> 注册
        </button>
    </form>

    <!-- 返回登录链接 -->
    <div class="mt-6 text-center">
        <a href="${pageContext.request.contextPath}/user/login" class="text-gray-500 hover:text-primary inline-flex items-center transition-colors">
            <i class="fa fa-arrow-left mr-2"></i> 返回登录
        </a>
    </div>
</div>
</body>
</html>