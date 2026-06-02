<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <title>Đặt Tour</title>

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
            margin-bottom: 25px;
        }

        .tour-title {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 40px;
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
            padding: 8px;
            vertical-align: middle;
            font-size: 18px;
        }

        .label {
            width: 220px;
        }

        input {
            width: 300px;
            padding: 8px;
            font-size: 16px;
            border: 1px solid #999;
        }

        .small-input {
            width: 80px;
        }

        .required {
            color: red;
        }

        .button-group {
            margin-top: 30px;
            text-align: center;
        }

        .btn {
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
            border: none;
        }

        .btn-submit {
            background-color: #2d89ef;
            color: white;
        }

        .btn-cancel {
            background-color: #999;
            color: white;
            margin-left: 10px;
        }

        .error-box {
            background-color: #ffdddd;
            border: 1px solid red;
            color: darkred;

            padding: 15px;
            margin-bottom: 20px;

            display: none;
        }

        .error-box ul {
            margin: 0;
            padding-left: 20px;
        }

    </style>
</head>

<body>

<div class="container">

    <h1>Đặt tour : ${tour.description}</h1>

    <div id="errorBox" class="error-box">
        <ul id="errorList"></ul>
    </div>

    <form action="/confirm" method="post" onsubmit="return validateForm()">

        <input type="hidden" name="tourId" value="${tour.id}">

        <div class="section-title">
            Thông tin khách hàng
        </div>

        <table>

            <tr>
                <td class="label">
                    Họ tên: <span class="required">(*)</span>
                </td>

                <td>
                    <input type="text" id="fullName" name="fullName">
                </td>
            </tr>

            <tr>
                <td class="label">
                    Địa chỉ:
                </td>

                <td>
                    <input type="text" id="address" name="address">
                </td>
            </tr>

            <tr>
                <td class="label">
                    E-mail: <span class="required">(*)</span>
                </td>

                <td>
                    <input type="text" id="email" name="email">
                </td>
            </tr>

            <tr>
                <td class="label">
                    Điện thoại:
                </td>

                <td>
                    <input type="text" id="phone" name="phone">
                </td>
            </tr>

        </table>

        <div class="section-title">
            Thông tin chuyến đi
        </div>

        <table>

            <tr>
                <td class="label">
                    Ngày khởi hành: <span class="required">(*)</span>
                </td>

                <td>
                    <input type="date" id="departureDate" name="departureDate">
                </td>
            </tr>

            <tr>
                <td class="label">
                    Số người lớn: <span class="required">(*)</span>
                </td>

                <td>
                    <input type="number"
                           id="adultCount"
                           name="adultCount"
                           class="small-input"
                           min="1">
                </td>
            </tr>

            <tr>
                <td class="label">
                    Số trẻ em:
                </td>

                <td>
                    <input type="number"
                           id="childCount"
                           name="childCount"
                           class="small-input"
                           min="0">
                </td>
            </tr>

        </table>

        <div class="button-group">

            <button type="submit" class="btn btn-submit">
                Gửi
            </button>

            <button type="button"
                    class="btn btn-cancel"
                    onclick="window.location.href='/listTours'">

                Hủy

            </button>

        </div>

    </form>

</div>

<script>

    function validateForm() {

        let errors = [];

        let fullName = document.getElementById("fullName").value.trim();
        let email = document.getElementById("email").value.trim();
        let departureDate = document.getElementById("departureDate").value.trim();
        let adultCount = document.getElementById("adultCount").value.trim();

        if (fullName === "") {
            errors.push("Họ tên không được để trống");
        }

        if (email === "") {
            errors.push("Email không được để trống");
        }
        else {

            let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!emailRegex.test(email)) {
                errors.push("Email không hợp lệ");
            }
        }

        if (departureDate === "") {
            errors.push("Ngày khởi hành không được để trống");
        }

        if (adultCount === "") {
            errors.push("Số người lớn không được để trống");
        }
        else if (parseInt(adultCount) <= 0) {
            errors.push("Số người lớn phải lớn hơn 0");
        }

        let errorBox = document.getElementById("errorBox");
        let errorList = document.getElementById("errorList");

        if (errors.length > 0) {

            errorList.innerHTML = "";

            errors.forEach(function(error) {

                let li = document.createElement("li");
                li.innerText = error;

                errorList.appendChild(li);

            });

            errorBox.style.display = "block";

            window.scrollTo(0, 0);

            return false;
        }

        errorBox.style.display = "none";

        return true;
    }

</script>

</body>
</html>