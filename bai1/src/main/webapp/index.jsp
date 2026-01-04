<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.*,  org.example.bai1.Customer" %>

<%
   List<Customer> customers = new ArrayList<>();
    customers.add(new Customer("Mai Văn Hoàn", "1983-08-20", "Hà Nội", "image/1.jpg"));
    customers.add(new Customer("Nguyễn Văn Nam", "1983-08-21", "Bắc Giang", "image/2.jpg"));
    customers.add(new Customer("Nguyễn Thái Hòa", "1983-08-22", "Nam Định", "image/3.jpg"));
    customers.add(new Customer("Trần Đăng Khoa", "1983-08-17", "Hà Tây", "image/4.jpg"));
    customers.add(new Customer("Nguyễn Đình Thi", "1983-08-19", "Hà Nội", "image/5.jpg"));
    request.setAttribute("customers", customers);


%>

<html>
<head>
    <title>Danh sách khách hàng</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            display: flex;
            justify-content: center;
            margin-top: 40px;
            background: #f7f9ff;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            border-radius: 12px;
            overflow: hidden;
            background: white;
        }
        th {
            background: #fff;
            color: black;
            font-size: 20px;
            padding: 15px;
            text-align: left;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
        }
        tr:hover {
            background-color: #f2f6ff;
        }
        img {
            width: 100px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
        }
        h2 {
            text-align: center;
            font-size: 26px;
            margin: 20px 0;
        }
    </style>
</head>
<body>
<div>
    <h2>Danh sách khách hàng</h2>
    <table>
        <tr>
            <th>Tên</th>
            <th>Ngày sinh</th>
            <th>Địa chỉ</th>
            <th>Ảnh</th>
        </tr>
        <c:forEach var="customer" items="${customers}">
            <tr>
                <td>${customer.name}</td>
                <td>${customer.birthday}</td>
                <td>${customer.address}</td>
                <td><img src="${customer.image}" alt="Ảnh khách hàng"></td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>