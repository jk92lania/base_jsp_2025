<%@ page language = "java" contentType = "text/html; charset=utf-8" pageEncoding = "utf-8" %>

<%
    String basePath = (String) request.getAttribute("basePath");
    String pagePubbleType = (String) request.getAttribute("pagePubbleType");
    String pagePubbleTit = (String) request.getAttribute("pagePubbleTit");
    request.setAttribute("basePath", basePath);
    request.setAttribute("pagePubbleType", pagePubbleType);
    request.setAttribute("pagePubbleTit", pagePubbleTit);
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    
    <meta name='Description' content="소개할 내용" />
    <meta name='Keywords' content="zldnjem1, 키워드2" />

    <meta content="website" property="og:type">
    <meta content="https:// ..." property="og:url">
    <meta content="Content Title" property="og:title">
    <meta content="" property="og:image"> <!-- 미리보기 img -->
    <meta content="Description Here" property="og:description">
    <meta content="Site Name" property="og:site_name">
    <meta content="ex ) en_US" property="og:local">
    
    <title>작업물 모음 2025</title>
    <link rel="icon" type="image/x-icon" href="<%=basePath%>/images/user/favicon.ico">

    <%-- <link rel="stylesheet" href="/css/user/reset/reset.css"> --%>
    <link rel="stylesheet" href="<%=basePath%>/css/user/common/common.css">
    <link rel="stylesheet" href="<%=basePath%>/css/user/common/common.layout.css">
    

    <% if ("main".equals(pagePubbleType)) { %>
        <link rel="stylesheet" href="<%=basePath%>/css/user/pages/main/main.css">
        <script src="<%=basePath%>/js/user/page/main/layout_main.js"></script>
    <link rel="stylesheet" href="<%=basePath%>/css/user/theme/grid/theme.main.css">
    <% } else { %>
        <%-- <link rel="stylesheet" href="<%=basePath%>/css/user/sub/sub.css"> --%>
    <% } %>
    <!-- 폰트 -->
    <link href="https://fonts.googleapis.com/css2?family=Ibarra+Real+Nova:wght@400;700&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+KR&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"/>

    <%-- <% if (pageName != null && !pageName.isEmpty()) { %>
        <link rel="stylesheet" href="<%=basePath%>/css/user/pages/<%= pageName %>.css" />
    <% } %> --%>
        <%-- <link rel="stylesheet" href="/css/user/scss/dist/<%= pageName %>.css" /> --%>
        <%-- 작업 후 주석처리 --%>


    <script src="https://code.jquery.com/jquery-3.7.1.js" integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4=" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
    <script src="<%=basePath%>/js/user/common/common.js"></script>
</head>
<body>
