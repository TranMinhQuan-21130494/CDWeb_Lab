<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<fmt:setLocale value="vi_VN"/>

<!DOCTYPE html>
<html>
<head>
    <title>${tour.description}</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #ffffff;
        }

        h1 {
            font-size: 32px;
            font-weight: bold;
        }

        h2 {
            font-size: 18px;
            font-weight: bold;
        }

        .tour-simple-details {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .tour-simple-details p {
            margin: 0;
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
    </style>

</head>

<body>
    <h2>${tour.description}</h2>
    <div class="tour-simple-details">
        <p><strong>Số ngày:</strong> ${tour.days}</p>
        <p><strong>Phương tiện khởi hành:</strong> ${tour.transportation}</p>
        <p><strong>Lịch khởi hành:</strong> ${tour.departureSchedule}</p>
    </div>
    <h1>Chương trình chi tiết:</h1>
    <div>${tour.details}</div>
    <div style="margin: 20px 20px; display: flex; justify-content: space-between; align-items: center;">
        <a href="/bookTour/${tour.id}" class="btn-book">Đặt Tour</a>
        <a href="/listTours" class="tour-link">CHƯƠNG TRÌNH TOUR</a>
    </div>

</body>
</html>