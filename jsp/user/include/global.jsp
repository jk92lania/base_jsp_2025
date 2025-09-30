<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>

<%
    String ctx = request.getContextPath();
    request.setAttribute("basePath", "/base2025");
%>


<script>
    const ctx = "<%=ctx%>";
    const basePath = "/base2025";
    const hrefPages = "/jsp/user/pages/";
    const hrefInclude = "/jsp/user/include/";
</script>