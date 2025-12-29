<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        body { background: #f4f6f9; }
        .navbar { background: #2c3e50; }
        .navbar-brand { color: #fff !important; }
    </style>
</head>
<body>

<nav class="navbar navbar-dark">
    <div class="container">
        <span class="navbar-brand">Teacher Dashboard - Mark Attendance</span>
    </div>
</nav>

<div class="container mt-4">

    <h3>Mark Attendance</h3>

    <form action="submitAttendance" method="post" id="attendanceForm">
        <div class="mb-3">
            <label>Date</label>
            <input type="date" name="date" class="form-control" required>
        </div>

        <table class="table table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>Roll Number</th>
                    <th>Name</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody id="studentsTable">
                <tr>
                    <td colspan="3" class="text-center">Loading students...</td>
                </tr>
            </tbody>
        </table>

        <button type="submit" class="btn btn-success">Submit Attendance</button>
    </form>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
$(document).ready(function() {
    // Fetch students via AJAX
    $.ajax({
        url: '/students',
        method: 'GET',
        success: function(data) {
            let html = '';
            if(data.length === 0){
                html = '<tr><td colspan="3" class="text-center text-muted">No students found</td></tr>';
            } else {
                data.forEach(function(s){
                    html += '<tr>' +
                        '<td>' + s.roll_number + '</td>' +
                        '<td>' + s.name + '</td>' +
                        '<td>' +
                        '<select name="status_' + s.id + '" class="form-control">' +
                        '<option value="PRESENT">Present</option>' +
                        '<option value="ABSENT">Absent</option>' +
                        '</select>' +
                        '</td>' +
                        '</tr>';
                });
            }
            $('#studentsTable').html(html);
        },
        error: function() {
            $('#studentsTable').html('<tr><td colspan="3" class="text-center text-danger">Failed to load students</td></tr>');
        }
    });

    // Optional: log form submission via JS before POST
    $('#attendanceForm').on('submit', function() {
        console.log('Submitting attendance...');
    });
});
</script>

</body>
</html>
