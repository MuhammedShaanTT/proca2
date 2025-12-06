<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Web App</title>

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
            color: #fff;
        }

        .navbar {
            background: rgba(0, 0, 0, 0.25);
            backdrop-filter: blur(10px);
        }

        .card {
            border-radius: 20px;
            padding: 30px;
            background: rgba(255, 255, 255, 0.95);
            color: #000;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        .footer {
            margin-top: 60px;
            text-align: center;
            opacity: 0.8;
        }

        .fade-in {
            animation: fadeIn 0.9s ease-in-out;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(20px); }
            100% { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark px-4">
    <a class="navbar-brand fw-bold" href="#">MyJavaWebApp</a>
</nav>

<!-- Main Container -->
<div class="container mt-5 fade-in">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card">

                <h2 class="text-center fw-bold mb-4" style="color:#2575fc;">Dynamic Servlet Demo</h2>

                <form action="hello" method="get">
                    <label class="form-label fw-semibold">Enter your name:</label>
                    <input type="text" name="name" class="form-control mb-3" placeholder="Your name">

                    <button class="btn btn-primary w-100 py-2">
                        Submit
                    </button>
                </form>

                <!-- Error Message -->
                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null) {
                %>
                <div class="alert alert-danger mt-3 fade-in text-center">
                    <%= error %>
                </div>
                <% } %>

                <!-- Success Message -->
                <%
                    String msg = (String) request.getAttribute("message");
                    if (msg != null) {
                %>
                <div class="alert alert-success mt-3 fade-in text-center">
                    <%= msg %>
                </div>
                <% } %>

            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<div class="footer">
    <p>© 2025 My Company — Built with Servlets + JSP + Jetty and shaan and maybe that one person</p>
</div>

</body>
</html>
