$(document).ready(function () {
    // ===== Load Thành phố =====
    $.get("/api/cities", function (data) {
        data.forEach(c => {
            $("#city").append(`<option value="${c.id}">${c.name}</option>`);
        });
    });

    // ===== Load Quận theo Thành phố =====
    $("#city").change(function () {
        let cityId = $(this).val();
        $("#district").html('<option value="0">Chọn...</option>');
        $("#ward").html('<option value="0">Chọn...</option>');

        if (!cityId) return;

        $.get(`/api/cities/${cityId}/districts`, function (data) {
            data.forEach(d => {
                $("#district").append(`<option value="${d.id}">${d.name}</option>`);
            });
        });
    });

    // ===== Load Phường theo Quận =====
    $("#district").change(function () {
        let districtId = $(this).val();
        $("#ward").html('<option value="0">Chọn...</option>');

        if (!districtId) return;

        $.get(`/api/districts/${districtId}/wards`, function (data) {
            data.forEach(w => {
                $("#ward").append(`<option value="${w.id}">${w.name}</option>`);
            });
        });
    });

})