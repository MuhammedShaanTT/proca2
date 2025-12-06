<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Web App - Home</title>

    <!-- Bootstrap CSS -->
    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <!-- Google Font -->
    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap">

    <style>
        body {
            background: linear-gradient(to right, #6a11cb, #2575fc);
            font-family: "Poppins", sans-serif;
            color: white;
            height: 100vh;
        }

        .navbar {
            background: rgba(0, 0, 0, 0.25);
            backdrop-filter: blur(10px);
        }

        .hero {
            margin-top: 10%;
            text-align: center;
            animation: fadeIn 1s ease-in-out;
        }

        .btn-custom {
            padding: 12px 25px;
            border-radius: 30px;
            font-size: 18px;
            background: white;
            color: #2575fc;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-custom:hover {
            background: #2575fc;
            color: white;
            transform: scale(1.05);
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark px-4">
    <a class="navbar-brand fw-bold" href="#">MyJavaWebApp</a>
</nav>

<!-- Hero Section -->
<div class="container hero">
    <h1 class="display-4 fw-bold">Welcome to My Java Web Application</h1>
    <p class="lead mt-3 mb-4">A modern website built using Servlets, JSP, Bootstrap, and Jetty.</p>

    <a href="hello" class="btn btn-custom">
        Go to Servlet Demo →
    </a>
</div>

</body>
</html>
