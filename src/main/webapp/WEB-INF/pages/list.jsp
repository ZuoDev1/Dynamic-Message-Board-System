<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<html>
<head>
    <title>留言板</title>
    <!-- 引入基础样式和脚本 -->
    <%@include file="base.jsp" %>
</head>
<body>
<%@include file="navbar.jsp" %>

<div class="py-12 text-center">
    <h1 class="text-4xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-primary to-accent">
        小小留言本
    </h1>
</div>

<!-- 留言表单容器 -->
<div class="container mt-8">
    <div class="bg-white/80 backdrop-blur-md rounded-xl p-6 shadow-lg border border-gray-200/50">
        <form action="${pageContext.request.contextPath}/account/save" method="post" class="space-y-4">
            <!-- 留言内容输入区域 -->
            <div class="field">
                <label class="label">留言内容</label>
                <div class="control">
                    <textarea class="textarea" name="content" placeholder="请输入您的留言！"></textarea>
                </div>
            </div>

            <!-- 昵称输入区域 -->
            <div class="field">
                <label class="label">昵称</label>
                <div class="control">
                    <input class="input" type="text" name="author">
                </div>
            </div>

            <!-- 提交按钮 -->
            <div class="field">
                <div class="control">
                    <button class="button is-link is-light" type="submit" value="Submit">提交</button>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- 留言列表容器 -->
<div class="container mt-10">
    <div class="bg-white/80 backdrop-blur-md rounded-xl p-6 shadow-lg border border-gray-200/50">
        <c:forEach items="${list}" var="account" varStatus="sta">
            <div class="column is-full">
                <div class="card">
                    <div class="card-content">
                        <div class="content">
                            <!-- 显示留言内容 -->
                            <p class="title"> ${list[sta.index].content}</p>

                            <!-- 显示留言作者，居右对齐 -->
                            <div class="container" align="right">
                                <p class="subtitle ">${list[sta.index].author}</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>