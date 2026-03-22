<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title> 부서 입력 </title>
    <c:forEach var="list" items="${list}">
        <%--객체값과 파라미터값이 같은지를 확인하고 반환한다.--%>
        <c:if test="${list.empno==empDTO.empno}">
            <script type="text/javascript">
                alert("입력하신 ${empDTO.empno}번의 사원 번호가 존재합니다. 다시 입력하세요");
                location.href="./EmpInsert";
            </script>
        </c:if>
    </c:forEach>
</head>
<body>
<script type="text/javascript">
    alert("입력하신 ${empDTO.empno}번의 부서 번호를 등록하였습니다.")
    location.href="./EmpSelect"
</script>
</body>
</html>