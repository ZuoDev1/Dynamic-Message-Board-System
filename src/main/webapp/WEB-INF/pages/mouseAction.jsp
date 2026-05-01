<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%--
  鼠标右键菜单组件
  作用：在页面中引用此JSP后，可通过鼠标右键触发自定义菜单（依赖core.js中的JS方法）
  包含编辑、分享等功能按钮
--%>

<%-- 右键菜单容器：固定定位，白色背景，宽度100px --%>
<nav class="panel has-text-centered" id="menu" style="width: 100px;position: absolute;background-color: white;">
    <%-- 编辑按钮：点击触发编辑功能（具体逻辑在core.js中实现） --%>
    <div class="panel-block" id="edit">
        <button class="button is-link is-outlined is-fullwidth">
            编辑
        </button>
    </div>

    <%-- 分享按钮：当前禁用状态（功能待实现） --%>
    <div class="panel-block" id="share">
        <button class="button is-link is-outlined is-fullwidth " disabled>
            分享
        </button>
    </div>

    <%-- 版本信息展示 --%>
    <div class="panel-block">
        Version1.0
    </div>
</nav>