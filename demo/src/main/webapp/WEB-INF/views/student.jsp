<%@ page language="java" contentType="text/html; charset=UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Student Dashboard</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                body {
                    background: #eef2f3;
                }

                .navbar {
                    background: #54de48;
                }

                .navbar-brand {
                    color: #fff !important;
                }
            </style>
        </head>

        <body>
            <nav class="navbar navbar-dark">
                <div class="container">
                    <span class="navbar-brand">Student Dashboard</span>
                </div>
            </nav>

            <div class="container mt-4">

                <!-- Submit Attendance Request -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5>Submit Attendance Exception</h5>
                    </div>
                    <div class="card-body">
                        <form action="applyAttendance" method="post">

                            <div class="mb-3">
                                <label>Student ID</label>
                                <input type="number" name="studentId" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label>Date</label>
                                <input type="date" name="date" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label>Reason</label>
                                <select name="reason" class="form-select" required>
                                    <option>Medical</option>
                                    <option>Sports</option>
                                    <option>Official</option>
                                </select>
                            </div>

                            <button class="btn btn-primary">Submit</button>
                        </form>
                    </div>
                </div>

            </div>

        </body>

        </html>