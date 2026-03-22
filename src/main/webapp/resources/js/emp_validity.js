$(function() {
    $.validator.setDefaults({
        onkeyup: false,
        onclick: false,
        onfocusout: false,
        showErrors: function(errorMap, errorList) {
            if (this.numberOfInvalids()) {
                alert(errorList[0].message);
            }
        },
        submitHandler: function (form) {
            form.submit();                // 유효성 통과 시 form 제출
        }
    });

    $.validator.addMethod("regex", function(value, element, regexpr) {
        return regexpr.test(value);
    });

    $("#sign_emp").validate({
        rules: {
            empno: {
                required: true,
                digits: true
            },
            ename: {
                required: true,
                minlength: 2,
                maxlength: 20,
                regex: /^[가-힣a-zA-Z\s]+$/
            },
            job: {
                required: true,
                minlength: 2,
                maxlength: 20,
                regex: /^[가-힣a-zA-Z\s]+$/
            },
            mgr: {
                required: true,
                digits: true
            },
            hiredate: {
                required: true,
                dateISO: true // 'YYYY-MM-DD' 형식 검사
            },
            sal: {
                required: true,
                digits: true
            },
            comm: {
                required: true,
                digits: true
            },
            deptno: {
                required: true,
                digits: true,
                maxlength: 2
            }
        },
        messages: {
            empno: {
                required: "사원 번호를 입력하세요.",
                digits: "숫자로만 입력하세요."
            },
            ename: {
                required: "사원 이름을 입력하세요.",
                minlength: "최소 {0} 글자입니다.",
                maxlength: "최대 {0} 글자입니다.",
                regex: "한글 또는 영문만 입력 가능합니다."
            },
            job: {
                required: "직업을 입력하세요.",
                minlength: "최소 {0} 글자입니다.",
                maxlength: "최대 {0} 글자입니다.",
                regex: "한글 또는 영문만 입력 가능합니다."
            },
            mgr: {
                required: "상사 번호를 입력하세요.",
                digits: "숫자로만 입력하세요."
            },
            hiredate: {
                required: "고용일을 입력하세요.",
                dateISO: "날짜 형식(YYYY-MM-DD)으로 입력하세요."
            },
            sal: {
                required: "급여를 입력하세요.",
                digits: "숫자로만 입력하세요."
            },
            comm: {
                required: "성과급을 입력하세요.",
                digits: "숫자로만 입력하세요."
            },
            deptno: {
                required: "부서 번호를 입력하세요.",
                digits: "숫자로만 입력하세요.",
                maxlength: "최대 {0}자리 숫자입니다."
            }
        }
    });
});