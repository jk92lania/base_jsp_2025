<%@ page language = "java" contentType = "text/html; charset=utf-8" pageEncoding = "utf-8" %>

<%
    String pagePubbleType = request.getParameter("pagePubbleType");
%>




<!-- #MODAL FULLMENU -->
<div class="modal-wrap modal-menu-wrap move-to-down">
    <div class="modal modal-menu">
        <div class="modal-top">
            <div class="layout">

                <div class="logo-wrap">
                    <a href="/user/main" class="logo btn">
                        <img src="/images/user/common/icon-logo-black.svg" alt="로고">
                    </a>
                </div>
                
                <div class="btn-wrap">
                    <button type="button" class="btn btn-close"><img src="/images/user/common/icon-popup-close-black.svg" alt="닫기"></button>
                </div>
                
            </div>
        </div>
        <div class="modal-main">

            <jsp:include page="./nav.jsp" flush="false">
                <jsp:param name="pagePubbleType" value="<%=pagePubbleType%>" />
            </jsp:include>
            
        </div>
        <div class="modal-bottom">
            <div class="layout"></div>
        </div>
    </div>
</div>
        <!-- END MODAL FULLMENU -->