<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>

<head>
    <title>留言板</title>
    <!-- 引入基础样式文件 -->
    <%@include file="base.jsp" %>
    <!-- 引入jQuery库 -->
    <script src="http://libs.baidu.com/jquery/2.0.0/jquery.min.js"></script>
    <!-- 引入Tailwind CSS确保样式统一 -->
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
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
<body class="bg-gradient-to-br from-blue-50 to-indigo-50 min-h-screen font-inter text-neutral">
<!-- 页面背景装饰 -->
<div class="fixed inset-0 overflow-hidden pointer-events-none">
    <div class="absolute -right-40 -top-40 w-96 h-96 bg-primary/10 rounded-full blur-3xl"></div>
    <div class="absolute left-1/2 top-1/3 w-72 h-72 bg-secondary/10 rounded-full blur-3xl"></div>
    <div class="absolute -left-20 bottom-10 w-80 h-80 bg-accent/10 rounded-full blur-3xl"></div>
</div>

<div class="relative min-h-screen flex flex-col">
    <!-- 页面初始化脚本 -->
    <script>
        function likes() {
        }

        // DOM加载完成后执行
        document.addEventListener('DOMContentLoaded', () => {
            // 打开模态框函数
            function openModal($el) {
                $el.classList.add('is-active');
            }

            // 关闭模态框函数
            function closeModal($el) {
                $el.classList.remove('is-active');
            }

            // 关闭所有模态框函数
            function closeAllModals() {
                (document.querySelectorAll('.modal') || []).forEach(($modal) => {
                    closeModal($modal);
                });
            }

            // 绑定模态框打开事件
            (document.querySelectorAll('.js-modal-trigger') || []).forEach(($trigger) => {
                const modal = $trigger.dataset.target;
                const $target = document.getElementById(modal);

                $trigger.addEventListener('click', () => {
                    openModal($target);
                });
            });

            // 绑定模态框关闭事件
            (document.querySelectorAll('.modal-background, .modal-close, .modal-card-head .delete, .modal-card-foot .button') || []).forEach(($close) => {
                const $target = $close.closest('.modal');

                $close.addEventListener('click', () => {
                    closeModal($target);
                });
            });

            // 绑定ESC键关闭模态框
            document.addEventListener('keydown', (event) => {
                const e = event || window.event;

                if (e.keyCode === 27) { // Escape key
                    closeAllModals();
                }
            });
        });
    </script>

    <!-- 引入导航栏 -->
    <%@include file="navbar.jsp" %>

    <!-- 新增标题区域 -->
    <div class="container mx-auto px-4 py-12 md:py-16 relative">
        <div class="max-w-6xl mx-auto text-center">  <!-- 放宽标题区域最大宽度 -->
            <div class="inline-flex items-center justify-center w-16 h-16 bg-primary/10 rounded-full mb-6">
                <i class="fa fa-comments text-primary text-3xl"></i>
            </div>
            <h1 class="text-[clamp(1.8rem,4vw,2.5rem)] font-bold text-neutral mb-4">
                留言互动区
            </h1>
            <p class="text-gray-600 max-w-2xl mx-auto text-lg">
                在这里分享你的想法和建议，与大家一起交流讨论
            </p>
            <div class="w-24 h-1 bg-primary/30 mx-auto mt-6 rounded-full"></div>
        </div>
    </div>

    <!-- 留言表单容器（统一宽度） -->
    <div class="container is-fluid mt-4 relative">
        <!-- 移除max-w-4xl限制，改用max-w-6xl并保持响应式 -->
        <div class="bg-white/80 backdrop-blur-md rounded-xl p-6 shadow-lg border border-gray-200/50 card-shadow max-w-6xl mx-auto w-full transform transition-all duration-300 hover:shadow-xl">
            <form action="" method="post" id="submitform" onsubmit="return false" class="space-y-4">
                <div class="field">
                    <label class="label text-lg font-medium">留言内容</label>
                    <div class="control">
                        <textarea class="textarea border-gray-300 rounded-lg focus:ring-2 focus:ring-primary/50 focus:border-primary transition-all w-full" name="content" placeholder="请输入留言内容" rows="4"></textarea>
                    </div>
                </div>
                <div class="field">
                    <label class="label">昵称</label>
                    <div class="control">
                        <input class="input" type="text" name="author">
                    </div>
                </div>
                <input type="hidden" name="id" value="-1">
                <div class="field">
                    <div class="control">
                        <button class="button is-link is-light btn-hover" type="submit" onclick="submitAjax()" value="Submit">提交
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <!-- 设置索引变量，用于遍历留言列表 -->
    <c:set var="index" value="${fn:length(list)-1}"></c:set>

    <!-- 留言列表容器（统一宽度） -->
    <div class="container mt-8 relative" id="mlist">
        <!-- 与表单容器保持相同宽度设置 -->
        <div class="bg-white/80 backdrop-blur-md rounded-xl p-6 shadow-lg border border-gray-200/50 card-shadow max-w-6xl mx-auto w-full transform transition-all duration-300 hover:shadow-xl">
            <!-- 留言列表标题 -->
            <div class="flex items-center mb-8 pb-4 border-b border-gray-100">
                <i class="fa fa-list-alt text-primary mr-2"></i>
                <h2 class="text-xl font-semibold">最新留言</h2>
                <span class="ml-3 text-sm bg-primary/10 text-primary px-3 py-1 rounded-full">
                    ${fn:length(list)} 条留言
                </span>
            </div>

            <!-- 用于Ajax动态显示的留言卡片模板 -->
            <div class="column is-full mb-4" id="ajaxCard">
                <div class="card hover:shadow-md transition-shadow w-full">
                    <div class="fluid" style="float: right;margin: 1em;">
                        <a class="delete" onclick="deleteAjax(this)"></a>
                    </div>
                    <div class="card-content">
                        <div class="content">
                            <p class="title" id="ajaxConten">Ajax提交的内容</p>
                            <nav class="level is-mobile">
                                <div class="level-left">
                                    <div class="level-item has-text-centered">
                                        <span style="margin-right: 10px" onclick="likesClick(this)">
                                            <img src="${pageContext.request.contextPath}/img/favorite_border-24px.svg"
                                                 onmouseover="hover(this)" onmouseout="unhover(this)" class="myfloat">
                                            <div class="myfloat  is-hidden">0</div>
                                        </span>
                                    </div>
                                    <div class="level-item has-text-centered" style="margin-left: 1em">
                                        <div class="myfloat" align="left" id="ajaxDate">刚刚</div>
                                    </div>
                                </div>
                                <div class="level-right">
                                    <div class="level-item has-text-centered">
                                        <strong style="float: right;" align="right" id="ajaxAuthor">匿名用户</strong>
                                    </div>
                                </div>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 遍历显示数据库中的留言列表 -->
            <c:forEach items="${list}" var="account" varStatus="sta">
                <div class="column is-full mb-4" cardid="${list[sta.index].id}">
                    <div class="card hover:shadow-md transition-shadow w-full">
                        <div class="fluid" style="float: right;margin: 1em;">
                            <a class="delete" onclick="deleteAjax(this)"></a>
                        </div>
                        <div class="card-content">
                            <div class="content">
                                <p class="title"> ${list[sta.index].content}</p>
                                <nav class="level is-mobile">
                                    <div class="level-left">
                                        <div class="level-item has-text-centered">
                                            <span style="margin-right: 10px" onclick="likesClick(this)" mid="${list[sta.index].id}">
                                                <img src="${pageContext.request.contextPath}/img/favorite_border-24px.svg"
                                                     onmouseover="hover(this)" onmouseout="unhover(this)" class="myfloat">
                                                <div class='myfloat  <c:if test="${list[sta.index].likes==0}">is-hidden </c:if>'>${list[sta.index].likes}</div>
                                            </span>
                                        </div>
                                        <div class="level-item has-text-centered" style="margin-left: 1em">
                                            <div class="myfloat" align="left">${list[sta.index].date}</div>
                                        </div>
                                    </div>
                                    <div class="level-right">
                                        <!-- 只有留言作者或管理员可以编辑留言 -->
                                        <c:if test="${sessionScope.user.uid!=null}">
                                            <c:if test="${sessionScope.user.uid==list[sta.index].authorId || sessionScope.user.uid==1}">
                                                <button messageId="${list[sta.index].id}" id="btn_submit" class="js-modal-trigger button is-info is-small btn-hover" data-target="modal-js-example">编辑</button>
                                            </c:if>
                                        </c:if>
                                        <div class="level-item has-text-centered" style="padding-left: 10px">
                                            <strong style="float: right;" align="right">${list[sta.index].author}</strong>
                                        </div>
                                    </div>
                                </nav>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- 底部留白，避免内容被底部通知栏遮挡 -->
    <div class="h-20"></div>

    <!-- 底部通知栏 -->
    <nav class="bd-notice navbar level is-fixed-bottom has-text-centered is-mobile bg-white/80 backdrop-blur-md border-t border-gray-200/50" style="margin-bottom: 0" id="bd">
        <div class="has-text-centered" style="margin: 0 auto">
            <strong></strong>
        </div>
    </nav>
</div>

<!-- 引入鼠标交互脚本 -->
<%@ include file="mouseAction.jsp" %>

<!-- 编辑留言的模态框 -->
<div id="modal-js-example" class="modal">
    <div class="modal-background"></div>
    <div class="modal-card bg-white/90 backdrop-blur-md border border-gray-200/50">
        <header class="modal-card-head">
            <p class="modal-card-title">编辑留言</p>
            <button class="delete" aria-label="close"></button>
        </header>
        <section class="modal-card-body">
            <input id="id" name="id" type="hidden" value="" />
            <input id="authorId" name="authorId" type="hidden" value="" />
            <input id="author" name="author" type="hidden" value="" />
            <input id="content" name="content" class="input is-primary" type="text" value="" />
        </section>
        <footer class="modal-card-foot">
            <button id="message_bt" class="button is-success btn-hover" onclick="updateAjax()">保存</button>
            <button class="button">取消</button>
        </footer>
    </div>
</div>

<!-- 获取单条留言信息的脚本 -->
<script type="text/javascript">
    // 绑定编辑按钮点击事件
    $('[id=btn_submit]').click(function (){
        var id = $(this).attr("messageId");
        console.log("获取留言ID：" + id);

        // 通过AJAX获取留言信息
        $.ajax({
            type: "get",
            url: "${pageContext.request.contextPath}/message/getOne",
            data: {id: id},
            dataType: "json",
            success: function (data) {
                console.log("获取留言信息成功：", data);
                // 填充表单数据
                $('#id').val(data.id);
                $('#authorId').val(data.authorId);
                $('#author').val(data.author);
                $('#content').val(data.content);
            }
        });
    });
</script>
</body>
</html>