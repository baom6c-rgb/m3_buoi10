<%@ page import="java.util.HashMap, java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Simple Dictionary</title>
</head>
<body>
<h2>Vietnamese Dictionary Result</h2>

<%!
    // Khởi tạo từ điển một lần
    Map<String, String> dic = new HashMap<>();
    {
        dic.put("hello", "Xin chào");
        dic.put("how", "Thế nào");
        dic.put("book", "Quyển vở");
        dic.put("computer", "Máy tính");
    }
%>

<%
    String search = request.getParameter("search");
    if (search != null && !search.trim().isEmpty()) {
        search = search.trim().toLowerCase(); // Chuẩn hóa
        String result = dic.get(search);
        if (result != null) {
            out.println("<p><strong>Word:</strong> " + search + "</p>");
            out.println("<p><strong>Result:</strong> " + result + "</p>");
        } else {
            out.println("<p>Not found!</p>");
        }
    } else {
        out.println("<p>Please enter a word to search.</p>");
    }
%>

<p><a href="index.jsp">Back to search</a></p>
</body>
</html>
