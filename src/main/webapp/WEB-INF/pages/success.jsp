<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <!-- 引入基础样式 -->
    <%@include file="base.jsp" %>
    <title>操作成功</title>
</head>
<body>

<!-- 设置跳转URL：默认跳转到留言列表页，若会话中存在directAfterDone则使用该URL -->
<c:set var="direct" value="${pageContext.request.contextPath}/message/getAll"></c:set>
<c:if test="${sessionScope.directAfterDone!=null}">
    <c:set var="direct" value="${sessionScope.directAfterDone}"></c:set>
</c:if>

<!-- 3秒后自动跳转到指定页面 -->
<script>
    setTimeout("javascript:location.href='${direct}'", 3000);
</script>

<!-- 成功提示页面：使用Buefy的成功风格全屏布局 -->
<section class="hero is-success is-fullheight">
    <!-- 页面主体内容：居中显示成功消息和跳转提示 -->
    <div class="hero-body">
        <div class="container has-text-centered">
            <!-- 显示操作成功消息 -->
            <h1 class="title">
                ${msg}
            </h1>
            <!-- 显示跳转提示和手动跳转链接 -->
            <h2 class="subtitle">
                即将自动跳转到之前的页面或<a href="${direct}">立即跳转</a>
            </h2>
        </div>
    </div>
</section>

</body>
</html>