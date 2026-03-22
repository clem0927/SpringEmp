<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> 상세 사원 정보 </title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="./resources/css/global.css">
    <script src="https://code.jquery.com/jquery-3.5.1.min.js" type="text/javascript"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/js/bootstrap.min.js"></script>
</head>
<body>
<header id="main-header" class="py-2 btn-dark text-white">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h1> 상세 사원 정보 </h1>
            </div>
        </div>
    </div>
</header>
<section id="actions" class="py-4 mb-4 bg-light">
</section>
<section id="details">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5> 사원 상세 보기 </h5>
                    </div>
                    <div class="card-body">
                        <table class="table table-hover">
                            <thead class="thead-light">
                            <tr class="text-center">
                                <th> 사원 번호 </th> <th>이름 </th> <th>직업 </th> <th>상사이름</th>
                                <th>고용일</th><th>급여</th><th>성과급</th><th>부서번호</th>
                            </tr>
                            </thead>
                            <tbody>
                            <tr class="text-center">
                                <td>${empDTO.empno}</td>
                                <td>${empDTO.ename}</td>
                                <td>${empDTO.job}</td>
                                <td>${empDTO.mgr}</td>
                                <td>${empDTO.hiredate}</td>
                                <td>${empDTO.sal}</td>
                                <td>${empDTO.comm}</td>
                                <td>${empDTO.deptno}</td>
                            </tr>
                            </tbody>
                        </table>
                        <div class="row">
                            <div class="col-md-4">
                                <a href="./EmpSelect" class="btn btn-primary btn-block">
                                    사원 목록
                                </a>
                            </div>
                            <div class="col-md-4">
                                <a href="./EmpUpdate?empno=${empDTO.empno}" class="btn btn-warning btn-block">
                                    사원 정보 수정
                                </a>
                            </div>
                            <div class="col-md-4">
                                <a href="./EmpDelete?empno=${empDTO.empno}" class="btn btn-danger btn-block">
                                    사원 정보 삭제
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
