<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<jsp:include page="/jsp/user/include/global.jsp" flush="false" />

<%
    String basePath = request.getContextPath();
    request.setAttribute("basePath", basePath);

    request.setAttribute("pagePubbleType", "board");
%>



<jsp:include page="/jsp/user/include/common.jsp" flush="false" />

<div class="wrap-layout wrap-sub wrap-board">
    
    <%-- #MODAL FULLLMENU --%>
    <%-- END MODAL FULLLMENU --%>


    <%-- #HEADER --%>
    <jsp:include page="/jsp/user/include/header.jsp" flush="false" />
    <%-- END HEADER --%>


    <%-- #MAIN CONTENT --%>

    <main class="main">

    게시판
    

    </main>
    
    <%-- END MAIN CONTENT --%>


    <%-- #SIDE CONTENT --%>
    <%-- END SIDE CONTENT --%>


    <%-- #FOOTER --%>
    <%-- END FOOTER --%>



</div>


</body>
</html>

<script>
</script>