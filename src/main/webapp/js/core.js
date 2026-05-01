var pathName = window.document.location.pathname;
var projectName = pathName.substring(0, pathName.substr(1).indexOf('/') + 1);
//获取可视区宽度
var winWidth = function () {
    return document.documentElement.clientWidth || document.body.clientWidth;
}
//获取可视区高度
var winHeight = function () {
    return document.documentElement.clientHeight || document.body.clientHeight;
}


// 页面加载完成 将AjaxCard隐藏 当请求成功的时候再显示出来
$(document).ready(function () {
    // 隐藏用于Ajax动态显示的模版
    $("#ajaxCard").hide();

    // 隐藏底部Toast模版
    $("#bd").fadeOut();

    // 注册message窗体的右键行为
    $(".card").bind("contextmenu", contextmenuActionOnCard);
    // 默认右键菜单隐藏
    $("#menu").hide();
    // 当点到其他地方的时候 将菜单收起来
    $(document).bind("click", function (e) {
        $("#menu").hide(200);
    });

})

// 处理右键在 Message 上的事件
// ---------- 右键菜单 ----------
let ctxMid = null;   // 记录当前右键的留言 id

// 右键菜单：点击“编辑”后调用卡片里已有的 editInline
$(document).on('contextmenu', '.card', function (e) {
    e.preventDefault();

    // 找到这张卡片里真正的“编辑”按钮
    const realBtn = $(this).find('.js-modal-trigger[data-target="modal-js-example"]');

    if (realBtn.length) {                       // 只有作者/管理员才看得到按钮
        $('#menu').css({ left: e.pageX, top: e.pageY }).show(200);

        $('#btnEdit').off('click').on('click', function () {
            realBtn.click();                    // 直接点击卡片按钮
            $('#menu').hide();
        });
    }
});

// 点击空白关闭菜单
$(document).on('click', () => $('#menu').hide());

// 菜单“编辑”按钮
$(document).on('click', '#btnEdit', function () {
    if (!ctxMid) return;
    edit(ctxMid);
    $('#menu').hide();
});


function edit(mid) {
    for (var i = 0; i < messageList.length; i++) {
        if (messageList[i].id == mid) {
            var card    = $('.card').eq(i);
            var content = card.find('.content .title').text().trim();
            var author  = card.find('.content .subtitle').text().trim();

            $('#id').val(mid);
            $('#content').val(content);
            $('#author').val(author);
            $('#submitform button[type="submit"]').off('click').on('click', updateAjax);
            scrollOffset($('#submitform').offset());
            break;
        }
    }
}


function updateAjax() {

    $.ajax({
        type: "POST",
        dataType: "json",
        contentType: "application/json;charset=utf-8",
        url: projectName + '/message/updateAjax',
        data: JSON.stringify({
            content: $("#content").val(),
            author: $("#author").val(),
            id: $("#id").val(),
        }),
        success: function (result) {
            console.log(result);

            updateAjaxSuccess(result.id);

            if (result.status == 'success') {
                Toast(result.msg);
            } else {
                Toast(result.msg + ' 但前端已经修改了内容', 3000, 0);
            }
        },
        error: function (result) {
            console.log("submitAjax 出现错误");
            console.log(result);
        }
    });

}

function updateAjaxSuccess(id) {
    // 更新前端视图
    $("div[cardid=" + id + "] p").text($("#content").val());
    $("div[cardid=" + id + "] strong").text($("#author").val());

    // 提交请求后 清空表单
    $('textarea[name="content"]').val("");
    $('input[name="author"]').val("");

    // 跳转到更新过的留言
    scrollOffset($("div[cardid=" + id + "]").offset());

}

// jQuery 定位让body的scrollTop等于pos的top，就实现了滚动
function scrollOffset(scroll_offset) {
    $("body,html").animate({
        scrollTop: scroll_offset.top - 50
    }, 100);
}

// 鼠标 移到 点赞图标上的动画
function hover(element) {
    element.setAttribute('src', projectName + '/img/favorite-24px.svg')
}

function unhover(element) {
    element.setAttribute('src', projectName + '/img/favorite_border-24px.svg')
}

// 点赞的 Ajax 方法
function likesClick(element) {
    console.log(projectName);
    a = element.children;
    console.log(a);
    aa = a[1];
    aa.textContent = Number(aa.textContent) + 1;
    var classVal = aa.getAttribute("class");
    classVal = classVal.replace("is-hidden", "");
    aa.setAttribute("class", classVal);
    element.removeAttribute("onclick")
    a[0].removeAttribute("onmouseout");
    var mid = element.getAttribute("mid");
    $.ajax({
        url: projectName + '/message/likes?id=' + mid,
        success: function (result) {
            // 判断是否失败 若失败 则在前端提示
            console.log(result);
        },
        timeout: function (result) {
            // 失败 将前端恢复到之前状态
        }
    });
}


// 提交留言行为 SubmitAjax
function submitAjax() {
    // $("#ajaxCard").show(1000);

    $.ajax({
        type: "POST",
        dataType: "json",
        contentType: "application/json;charset=utf-8",
        url: projectName + '/message/saveAjax',
        data: JSON.stringify({
            content: $('textarea[name="content"]').val(),
            author: $('input[name="author"]').val(),
        }),
        success: function (result) {
            console.log(result);

            var id = result.id;

            submitSuccess(id);
        },
        error: function (result) {
            console.log("submitAjax 出现错误");
            console.log(result);
        }
    });
    return false;
}


function testButton() {
    var newCard = $('#ajaxCard').clone(true, true).attr('id', 'newCard');
    console.log(newCard);
    $('#mlist').prepend(newCard);
    console.log(newCard);
    newCard.show(1000);
}

// submitSuccess 成功后调用的主要方法 处理视图
function submitSuccess(id) {
    var newCard = $('#ajaxCard').clone(true, true).attr('id', 'newCard');
    console.log(newCard);
    $('#mlist').prepend(newCard);
    console.log(newCard);

    // 设置值 并清除id
    newCard.attr('cardid', id);
    $("#newCard #ajaxConten").text($('textarea[name="content"]').val());
    $("#newCard #ajaxAuthor").text($('input[name="author"]').val());
    $("#newCard #ajaxDate").text('1秒前');
    $("#newCard #ajaxDate").text('1秒前');
    $('#newCard #ajaxConten').attr('id', '');
    $('#newCard #ajaxAuthor').attr('id', '');
    $('#newCard #ajaxDate').attr('id', '');
    // 删除按钮的链接 + 改成Ajax请求 不需要链接了
    // $('#newCard .delete').attr('href', projectName + '/message/deleteById?id=' + id);
    // 点赞按钮 所需的mid
    $('#newCard span').attr('mid', id);


    $("#newCard").show(1000);

    // 提交请求后 清空表单
    $('textarea[name="content"]').val("");
    $('input[name="author"]').val("");

}

// 删除事件的Ajax行为 DeleteSubmit
function deleteAjax(element) {
    console.log(element);
    // 拿到单条message的根div
    element = $().add(element);
    var card = element.parent().parent().parent();
    card.attr("status", "now");
    console.log(card);
    mid = $("div[status='now'] span").attr('mid');
    $.ajax({
        url: projectName + '/message/deleteByIdAjax?id=' + mid,
        type: "POST",
        success: function (result) {
            console.log(result);

            if (result.status == 'error') {
                Toast(result.msg + '但已经从页面上上移除内容', 5000, 0);
            } else {
                Toast(result.msg);
            }
            card.hide(1000);
        }
    });
    card.attr("status", "");
    return false;
}

// 底部提醒方法 直接调用 并传入参数
function Toast(msg, duration, status) {
    //status == 1 成功 绿色提醒 默认
    //status == 0 错误 红色提醒 ff6d8e
    if (status == 0) {
        console.log("Hello");
        $("#bd").css("background-color", "#ff6d8e");
    }
    duration = isNaN(duration) ? 5000 : duration;
    $("#bd strong").text(msg);
    $("#bd").fadeIn(500);
    setTimeout(function () {
        $("#bd").fadeOut(500);
    }, duration);
}