<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>Các Chương Trình Du Lịch</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #ffffff;
        }

        h1 {
            font-size: 36px;
            font-weight: bold;
            margin-left: 10px;
        }

        table {
            width: 95%;
            margin: 10px auto;
            border-collapse: collapse;
        }

        th {
            background-color: #cfcfcf;
            font-size: 20px;
            padding: 10px;
            border: 2px solid white;
        }

        td {
            padding: 8px;
            border: 2px solid white;
            font-size: 18px;
        }

        .tour-link {
            font-weight: bold;
            font-size: 18px;
            color: blue;
            text-decoration: underline;
        }

        .tour-link:hover {
            color: darkblue;
        }

        .row-green {
            background-color: #8ff0c5;
        }

        .row-blue {
            background-color: #bfeff5;
        }

        .tour-name {
            font-weight: bold;
            font-size: 28px;
            color: blue;
            text-decoration: underline;
        }

        .tour-duration {
            margin-top: 5px;
            font-size: 18px;
        }

        .price {
            font-size: 18px;
            font-weight: bold;
            text-align: center;
        }

        .btn-book {
            background: linear-gradient(#4f8edc, #2d5fa8);
            color: white;
            font-weight: bold;
            border: 2px solid #2b4d85;
            border-radius: 4px;
            padding: 8px 15px;
            cursor: pointer;
            font-size: 16px;
            text-decoration: none;
        }

        .btn-book:hover {
            opacity: 0.9;
        }

        .center {
            text-align: center;
        }

    </style>

</head>

<body>

<h1>Các Chương trình DU LỊCH</h1>

<table>

    <tr>
        <th width="52%">Chương trình</th>
        <th width="22%">Lịch Khởi hành</th>
        <th width="15%">Giá</th>
        <th width="11%">Đặt</th>
    </tr>

    <c:forEach var="tour" items="${tours}" varStatus="status">

        <tr class="${status.index % 2 == 0 ? 'row-green' : 'row-blue'}">

            <td>
                <div class="tour-description">
                    <a href="/tourDetails/${tour.id}" class="tour-link">
                        ${tour.description}
                    </a>
                </div>

                <div class="tour-days">
                    ${tour.days}
                </div>
            </td>

            <td>
                ${tour.departureSchedule}
            </td>

            <td class="price">
                <fmt:formatNumber value="${tour.price}" pattern="#,###"/>
            </td>

            <td class="center">
                <a href="/bookTour/${tour.id}" class="btn-book">
                    Đặt tour
                </a>
            </td>

        </tr>

    </c:forEach>

</table>

</body>
</html>