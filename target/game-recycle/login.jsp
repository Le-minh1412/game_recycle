<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - Game</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #000;
        }

        /* Khối container giữa, 2 bên để trống 300px */
        .container {
            width: calc(100% - 300px);
            height: 100%;
            background: url("img/anh12.jpg") no-repeat center center;
            background-size: cover;
            position: relative;
        }

        /* lớp mờ trên ảnh */
        .overlay {
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.4);
        }

        /* form đăng nhập */
        .login-box {
            position: relative;
            z-index: 1;
            width: 320px;
            margin: 100px auto;
            padding: 25px;
            background: rgba(255,255,255,0.95);
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0,0,0,0.5);
            text-align: center;
        }

        .login-box h2 {
            margin-bottom: 20px;
            font-size: 26px;
            color: #000;
        }

        .login-box input {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .login-box button {
            width: 100%;
            padding: 10px;
            background: #007bff;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
        }

        .login-box button:hover {
            background: #0056b3;
        }

        .forgot {
            margin-top: 10px;
            font-size: 14px;
        }

        .forgot a {
            color: #007bff;
            text-decoration: none;
        }

        .forgot a:hover {
            text-decoration: underline;
        }

        .message {
            color: red;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="overlay"></div>

        <div class="login-box">
            <h2>Đăng nhập</h2>
            <!-- giữ nguyên logic: POST đến servlet "login" -->
            <form method="post" action="login">
                <input type="text" name="username" placeholder="Tên đăng nhập" required/><br/>
                <input type="password" name="password" placeholder="Mật khẩu" required/><br/>
                <button type="submit">Đăng nhập</button>
            </form>

            <div class="forgot">
                <a href="#">Quên mật khẩu?</a>
            </div>

            <!-- hiển thị thông báo lỗi từ servlet -->
            <p class="message">
                <%= request.getAttribute("message") != null ? request.getAttribute("message") : "" %>
            </p>
        </div>
    </div>
</body>
</html>
