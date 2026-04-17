function debounce(fn, delay) {
    let timeout;
    return function (...args) {
        const context = this;
        clearTimeout(timeout);
        timeout = setTimeout(() => fn.apply(context, args), delay);
    };
}

// ===== Helper =====
function setState(input, notify, isValid, message) {
    input.removeClass("error ok");
    notify.removeClass("error ok");

    notify.text(message);
    notify.addClass(isValid ? "ok" : "error");
    input.addClass(isValid ? "ok" : "error");
}

// ===== Validate required =====
function validateRequired(input) {
    const notify = input.siblings(".notify");
    const value = input.val().trim();

    if (value === "") {
        setState(input, notify, false, "Bạn không thể để trống dữ liệu này");
        return false;
    }
    return true;
}

// ===== Email =====
function validateEmailFormat(input) {
    const notify = input.siblings(".notify");
    const email = input.val().trim();

    let regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!regex.test(email)) {
        setState(input, notify, false, "Email không hợp lệ. Thử lại.");
        return false;
    }

    return true;
}

const checkEmailExists = debounce(function (input) {
    const notify = input.siblings(".notify");
    const email = input.val().trim();

    fetch(`/api/validate?email=${email}`, {method: "POST"})
        .then(res => res.json())
        .then(data => {
            if (data.exists) {
                setState(input, notify, false, "Email này đã có người đăng ký. Thử lại");
            } else {
                setState(input, notify, true, "OK");
            }
        })
        .catch(() => {
            setState(input, notify, false, "Lỗi server");
        });
}, 800);

// ===== Password =====
function validatePassword(input) {
    const notify = input.siblings(".notify");
    const val = input.val();

    if (val.length < 8) {
        setState(input, notify, false, "Mật khẩu có ít nhất 8 ký tự. Thử lại.");
        return false;
    }

    setState(input, notify, true, "OK");
    return true;
}

// ===== Confirm Password =====
function validateConfirmPassword(input) {
    const notify = input.siblings(".notify");
    const pass = $("#password").val();
    const confirm = input.val();

    if (confirm.length < 8) {
        setState(input, notify, false, "Mật khẩu có ít nhất 8 ký tự. Thử lại.");
        return false;
    }

    if (pass !== confirm) {
        setState(input, notify, false, "Mật khẩu không tương ứng. Thử lại.");
        return false;
    }

    setState(input, notify, true, "OK");
    return true;
}

// ===== Birthday =====
function validateBirthday(input) {
    const notify = input.siblings(".notify");
    const val = input.val().trim();

    let regex = /^\d{2}\/\d{2}\/\d{4}$/;

    if (!regex.test(val)) {
        setState(input, notify, false, "Ngày không hợp lệ. Thử lại.");
        return false;
    }

    setState(input, notify, true, "OK");
    return true;
}

// ===== MAIN =====
$(document).ready(function () {

    // ===== Required (blur) =====
    $("input.required").on("blur", function () {
        validateRequired($(this));
    });

    // ===== Email =====
    $("#email").on("input", function () {
        let input = $(this);
        let notify = input.siblings(".notify");

        if (!validateRequired(input)) return;

        if (!validateEmailFormat(input)) return;

        setState(input, notify, true, "Đang kiểm tra...");
        checkEmailExists(input);
    });

    // ===== Password =====
    $("#password").on("input blur", function () {
        validateRequired($(this)) && validatePassword($(this));
    });

    // ===== Confirm Password =====
    $("#confirm-password").on("input blur", function () {
        validateRequired($(this)) && validateConfirmPassword($(this));
    });

    // ===== Full Name =====
    $("#fullName").on("input blur", function () {
        if (validateRequired($(this))) {
            setState($(this), $(this).siblings(".notify"), true, "OK");
        }
    })

    // ===== Birthday =====
    $("#birthday").on("input blur", function () {
        validateRequired($(this)) && validateBirthday($(this));
    });

    // ===== Submit =====
    $("#submit-btn").click(function (e) {
        e.preventDefault();

        let isValid = true;

        $(".required").each(function () {
            let input = $(this);

            if (!validateRequired(input)) {
                isValid = false;
                return;
            }

            // validate theo type
            if (input.attr("id") === "email") {
                if (!validateEmailFormat(input)) isValid = false;
            }

            if (input.attr("id") === "password") {
                if (!validatePassword(input)) isValid = false;
            }

            if (input.attr("id") === "confirm-password") {
                if (!validateConfirmPassword(input)) isValid = false;
            }

            if (input.attr("id") === "birthday") {
                if (!validateBirthday(input)) isValid = false;
            }
        });

        if (!isValid) return;

        $("#registration-form").submit();
    });
});