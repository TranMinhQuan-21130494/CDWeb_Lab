<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Đặt Tour Thành Công</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f3f3f3;
        }

        .container {
            width: 700px;
            margin: 60px auto;
            background: white;
            padding: 40px;
            border-radius: 8px;
            text-align: center;
        }

        .success-icon {
            font-size: 70px;
            color: green;
        }

        .title {
            font-size: 36px;
            font-weight: bold;
            margin-top: 20px;
            margin-bottom: 30px;
            color: green;
        }

        .message {
            font-size: 22px;
            line-height: 1.8;
        }

        .booking-id {
            font-size: 28px;
            font-weight: bold;
            color: #2d89ef;
            margin-top: 20px;
        }

        .btn-home {
            display: inline-block;
            margin-top: 40px;

            padding: 12px 25px;

            background-color: #2d89ef;
            color: white;

            text-decoration: none;

            border-radius: 5px;
            font-size: 18px;
        }

        .btn-home:hover {
            background-color: #1b5fbf;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="success-icon">
        ✓
    </div>

    <div class="title">
        Đặt Tour Thành Công
    </div>

    <div class="message">

        Cảm ơn
        <strong>${booking.customer.name}</strong>

        đã đặt tour

        <strong>${booking.tour.description}</strong>

    </div>

    <div class="booking-id">

        Mã booking của bạn là:
        ${booking.id}

    </div>

    <a href="/listTours" class="btn-home">
        Về trang danh sách tour
    </a>

</div>

</body>
</html>