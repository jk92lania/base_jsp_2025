<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%
    String basePath = (String) request.getAttribute("basePath");
    String pagePubbleType = (String) request.getAttribute("pagePubbleType");
    String pagePubbleTit = (String) request.getAttribute("pagePubbleTit");
    request.setAttribute("basePath", basePath);
    request.setAttribute("pagePubbleType", pagePubbleType);
    request.setAttribute("pagePubbleTit", pagePubbleTit);
%>
<script>
    window.basePath = "<%=basePath%>";
    window.pagePubbleType = "<%=pagePubbleType%>";
</script>

<header id="header" class="header">

    <div class="layout">

    <h1 class="logo-wrap">
        <a href="http://" class="btn logo">
            <span class="icon"></span>
            <span class="txt">모음</span>
        </a>
    </h1>
    
    <%-- #NAVI MENU --%>
    <jsp:include page="/jsp/user/include/navigation.jsp" flush="false" />
    <%-- END NAVI MENU --%>

    <div class="more-menu">
        <div class="btn-wrap">
            <a href="http://" class="btn btn-login">로그인</a>
        </div>
        <div class="btn-wrap">
            <a href="http://" class="btn btn-join">회원가입</a>
        </div>
        <div class="btn-wrap btn-fullmenu-wrap">
            <button type="button" class="btn btn-fullmenu">
                <img src="<%=basePath%>/images/user/common/icon_menu_ham_black.svg" alt="햄버거 메뉴">
            </button>
        </div>
    </div>
    
    </div>

</header>