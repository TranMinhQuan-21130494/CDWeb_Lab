<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Xác nhận đặt tour</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f3f3f3;
        }

        .container {
            width: 800px;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
        }

        h1 {
            margin-bottom: 30px;
        }

        .section-title {
            font-size: 24px;
            font-weight: bold;
            margin-top: 30px;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
        }

        td {
            padding: 10px;
            font-size: 18px;
            vertical-align: top;
        }

        .label {
            width: 250px;
            font-weight: bold;
        }

        .value {
            color: #333;
        }

        .button-group {
            margin-top: 40px;
            text-align: center;
        }

        .btn {
            padding: 10px 20px;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
        }

        .btn-confirm {
            background-color: #2d89ef;
            color: white;
        }

        .btn-back {
            background-color: #888;
            color: white;
            margin-left: 10px;
        }

    </style>
</head>

<body>

<div class="container">

    <h1>Xác nhận thông tin đặt tour</h1>

    <div class="section-title">
        Thông tin khách hàng
    </div>

    <table>

        <tr>
            <td class="label">Họ tên:</td>
            <td class="value">${bookingRequest.fullName}</td>
        </tr>

        <tr>
            <td class="label">Địa chỉ:</td>
            <td class="value">${bookingRequest.address}</td>
        </tr>

        <tr>
            <td class="label">E-mail:</td>
            <td class="value">${bookingRequest.email}</td>
        </tr>

        <tr>
            <td class="label">Điện thoại:</td>
            <td class="value">${bookingRequest.phone}</td>
        </tr>

    </table>

    <div class="section-title">
        Thông tin chuyến đi
    </div>

    <table>

        <tr>
            <td class="label">Mã tour:</td>
            <td class="value">${bookingRequest.tourId} - ${tour.description}</td>
        </tr>

        <tr>
            <td class="label">Ngày khởi hành:</td>
            <td class="value">${bookingRequest.departureDate}</td>
        </tr>

        <tr>
            <td class="label">Số người lớn:</td>
            <td class="value">${bookingRequest.adultCount}</td>
        </tr>

        <tr>
            <td class="label">Số trẻ em:</td>
            <td class="value">${bookingRequest.childCount}</td>
        </tr>

    </table>

    <div class="button-group">

        <form action="/confirmSuccess" method="post">

            <input type="hidden" name="tourId" value="${bookingRequest.tourId}">
            <input type="hidden" name="fullName" value="${bookingRequest.fullName}">
            <input type="hidden" name="address" value="${bookingRequest.address}">
            <input type="hidden" name="email" value="${bookingRequest.email}">
            <input type="hidden" name="phone" value="${bookingRequest.phone}">
            <input type="hidden" name="departureDate" value="${bookingRequest.departureDate}">
            <input type="hidden" name="adultCount" value="${bookingRequest.adultCount}">
            <input type="hidden" name="childCount" value="${bookingRequest.childCount}">

            <button type="submit" class="btn btn-confirm">
                Xác nhận
            </button>

            <button type="button"
                    class="btn btn-back"
                    onclick="history.back()">

                Hủy

            </button>

        </form>

    </div>

</div>

</body>
</html>