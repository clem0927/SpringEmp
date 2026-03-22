<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title> 사원 관리 </title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" >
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
                <h1> 사원 관리 </h1>
            </div>
        </div>
    </div>
</header>
<section id="dept" class="py-4 mb-4 bg-light">
</section>
<section id="details">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h5> 사원 목록 </h5>
                    </div>
                    <div class="card-body">
                        <table class="table table-hover">
                            <thead class="thead-light">
                            <tr class="text-center">
                                <th> 사원 번호 </th> <th>이름 </th> <th>직업 </th> <th>상사이름</th>
                                <th>고용일</th><th>급여</th><th>성과급</th><th>부서번호</th><th></th>
                            </tr>
                            </thead>
                            <tbody>
                            <%--객체를 호출하고 파라미터에 저장하여 반복한다.--%>
                            <c:forEach var="list" items="${list}">
                                <tr class="text-center">
                                    <td>${list.empno}</td>
                                    <td>${list.ename}</td>
                                    <td>${list.job}</td>
                                    <td>${list.mgr}</td>
                                    <td>${list.hiredate}</td>
                                    <td>${list.sal}</td>
                                    <td>${list.comm}</td>
                                    <td>${list.deptno}</td>
                                    <td>
                                        <a href="./EmpSelectDetail?empno=${list.empno}" class="btn btn-outline-info">
                                            사원 상세 보기
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <%--객체값이 null일 경우에 반환한다.--%>
                            <c:if test="${empty list}">
                                <tr>
                                    <td colspan="4"> 등록된 사원이 없습니다. </td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                        <div>
                            <a href="./EmpInsert" class="btn btn-success btn-block">
                                사원 입력
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
</body>
</html>
