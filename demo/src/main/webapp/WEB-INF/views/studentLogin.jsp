<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Login | Smart Attendance</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(120deg, #16a085, #27ae60);
            height: 100vh;
        }
        .login-card {
            max-width: 420px;
            margin: auto;
            margin-top: 120px;
            padding: 30px;
            border-radius: 12px;
            background: white;
        }
    </style>
</head>

<body>

<div class="login-card shadow">
    <h3 class="text-center mb-4">Student Login</h3>

    <form action="studentLogin" method="post">
        <div class="mb-3">
            <label>Roll Number</label>
            <input type="text" name="rollNo" class="form-control" placeholder="Enter Roll Number" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button class="btn btn-success w-100">Login</button>
    </form>

    <div class="text-center mt-3">
        <a href="/" class="text-decoration-none">← Back to Home</a>
    </div>
</div>

</body>
</html>
