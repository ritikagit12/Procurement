<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Stock Summary</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .header {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        table {
            border-collapse: collapse;
            width: 100%;
        }
        table th, table td {
            border: 1px solid #888;
            padding: 8px;
            text-align: left;
        }
        table th {
            background-color: #f2f2f2;
        }
        .no-data {
            color: red;
            font-weight: bold;
            margin-top: 15px;
        }
    </style>
</head>
<body>

    <!-- ✅ Stock Summary Table -->
    <c:if test="${not empty summary}">
        <div class="header"> Result</div>
        <table>
            <tr>
                <th>PL No</th>
                <th>NLU</th>
                <th>Description</th>
                <th>Avg BAR</th>
                <th>Total AAC</th>
                <th>AAC Value</th>
            </tr>
            <c:forEach var="row" items="${summary}">
                <tr>
                    <td>${row.pl_no}</td>
                    <td>${row.nlu}</td>
                    <td>${row.sdes}</td>
                    <td>${row.avg_bar}</td>
                    <td>${row.tot_aac}</td>
                    <td>${row.aac_value}</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

    <!-- ✅ Optional: No Data Message -->
    <c:if test="${empty summary && not empty param.plNo && not empty param.zone}">
        <div class="no-data">No data found for the given PL No and Zone.</div>
    </c:if>

</body>
</html>
