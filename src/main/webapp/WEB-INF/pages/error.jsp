<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <%@include file="base.jsp" %>
    <title>错误</title>
</head>
<body>
<c:set var="direct" value="${pageContext.request.contextPath}/message/getAll"></c:set>
<c:if test="${sessionScope.directAfterDone!=null}">
    <c:set var="direct" value="${sessionScope.directAfterDone}"></c:set>
</c:if>

<script>
    setTimeout("javascript:location.href='${direct}'", 3000);
</script>

<section class="hero is-danger is-fullheight">

    <div class="hero-body">
        <div class="container has-text-centered">
            <h1 class="title">
                ${msg}
            </h1>
            <h2 class="subtitle">
                即将自动跳转到之前的页面或<a href="${direct}">立即跳转</a>
            </h2>
        </div>
    </div>

</section>
</body>
</html>
