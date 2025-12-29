<%@ page language="java" contentType="text/html; charset=UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Teacher Dashboard</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                body {
                    background: #f4f6f9;
                }

                .navbar {
                    background: #2c3e50;
                }

                .navbar-brand {
                    color: #fff !important;
                }
            </style>
        </head>

        <body>

            <nav class="navbar navbar-dark">
                <div class="container">
                    <span class="navbar-brand">Teacher Dashboard</span>
                </div>
            </nav>

            <div class="container mt-4">

                <h3>Pending Attendance Requests</h3>

                <!-- ACTION BUTTONS -->
                <div class="d-flex gap-2 mb-3">
                    <a href="markAttendance" class="btn btn-secondary">Mark Attendance</a>
                </div>

                <!-- REQUESTS TABLE -->
                <table class="table table-bordered">
                    <thead class="table-dark">
                        <tr>
                            <th>Student</th>
                            <th>Date</th>
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="req" items="${pending}">
                            <tr>
                                <td>${req.studentName}</td>
                                <td>${req.date}</td>
                                <td>${req.reason}</td>
                                <td>${req.status}</td>
                                <td>
                                    <c:if test="${req.status == 'PENDING'}">
                                        <a href="approve?id=${req.id}" class="btn btn-success btn-sm">Approve</a>
                                        <a href="reject?id=${req.id}" class="btn btn-danger btn-sm">Reject</a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty pending}">
                            <tr>
                                <td colspan="5" class="text-center text-muted">No requests</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>

            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>