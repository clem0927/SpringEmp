<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> 사원 정보 수정 </title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="./resources/css/global.css">
    <script src="https://code.jquery.com/jquery-3.5.1.min.js" type="text/javascript"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/js/bootstrap.min.js"></script>
    <script src="./resources/js/jquery.validate.min.js" type="text/javascript"></script>
    <script src="./resources/js/dept_validity.js" type="text/javascript"></script>
</head>
<body>
<header id="main-header" class="py-2 btn-dark text-white">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h1> 사원 정보 수정 </h1>
            </div>
        </div>
    </div>
</header>
<section id="actions" class="py-4 mb-4 bg-light"></section>
<section id="details">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5> 사원 수정 </h5>
                    </div>
                    <div class="card-body">
                        <%--action을 생략해도 되지만, readonly 기능이 적용되지 않을 수도 있으므로 생략하지 않는다.--%>
                        <form action="./EmpUpdate" method="post" id="sign_dept">
                            <fieldset>
                                <div class="form-group row">
                                    <label for="empno" class="ml-sm-3 col-form-label"> 사원 번호 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="empno" id="empno" class="form-control form-control-sm bg-white"
                                               value="${param.empno}" readonly>
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="ename" class="ml-sm-3 col-form-label"> 사원 이름 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="ename" id="ename" class="form-control form-control-sm"
                                               value="${empDTO.ename}">
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="job" class="ml-sm-3 col-form-label"> 사원 직업 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="job" id="job" class="form-control form-control-sm"
                                               value="${empDTO.job}">
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="mgr" class="ml-sm-3 col-form-label"> 상사 번호 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="mgr" id="mgr" class="form-control form-control-sm"
                                               value="${empDTO.mgr}">
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="hiredate" class="ml-sm-3 col-form-label"> 고용일 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="hiredate" id="hiredate" class="form-control form-control-sm"
                                               value="${empDTO.hiredate}">
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="sal" class="ml-sm-3 col-form-label"> 사원 급여 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="sal" id="sal" class="form-control form-control-sm"
                                               value="${empDTO.sal}">
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="comm" class="ml-sm-3 col-form-label"> 사원 성과급 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="comm" id="comm" class="form-control form-control-sm"
                                               value="${empDTO.comm}">
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <label for="deptno" class="ml-sm-3 col-form-label"> 부서 번호 </label>
                                    <div class="ml-sm-3">
                                        <input type="text" name="deptno" id="deptno" class="form-control form-control-sm"
                                               value="${empDTO.deptno}">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <button type="submit" class="btn btn-secondary"> 등록 </button>
                                    <button type="reset" class="btn btn-secondary"> 취소 </button>
                                </div>
                            </fieldset>
                        </form>
                        <div class="row">
                            <div class="col-md-4">
                                <a href="./EmpSelect" class="btn btn-primary btn-block">
                                    사원 목록
                                </a>
                            </div>
                            <div class="col-md-4">
                                <a href="./EmpInsert" class="btn btn-success btn-block">
                                    사원 입력
                                </a>
                            </div>
                            <div class="col-md-4">
                                <a href="./EmpDelete?empno=${param.empno}" class="btn btn-danger btn-block">
                                    사원 삭제
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
</body>
</html>

