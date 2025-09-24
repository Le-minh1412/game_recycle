<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng ký - Game</title>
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

        .container {
            width: calc(100% - 300px);
            height: 100%;
            background: url("img/anh12.jpg") no-repeat center center;
            background-size: cover;
            position: relative;
        }

        .overlay {
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.4);
        }

        .register-box {
            position: relative;
            z-index: 1;
            width: 350px;
            margin: 80px auto;
            padding: 25px;
            background: rgba(255,255,255,0.95);
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0,0,0,0.5);
            text-align: center;
        }

        .register-box h2 {
            margin-bottom: 20px;
            font-size: 26px;
            color: #000;
        }

        .register-box input {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .register-box button {
            width: 100%;
            padding: 10px;
            background: #28a745;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
        }

        .register-box button:hover {
            background: #1e7e34;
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

    <div class="register-box">
        <h2>Đăng ký</h2>
        <form method="post" action="register">
            <input type="text" name="fullname" placeholder="Họ và tên" required/><br/>
            <input type="text" name="username" placeholder="Tên tài khoản" required/><br/>
            <input type="password" name="password" placeholder="Mật khẩu" required/><br/>
            <input type="text" name="phone" placeholder="Số điện thoại" required/><br/>
            <button type="submit">Xác nhận</button>
        </form>

        <p class="message">
            <%= request.getAttribute("message") != null ? request.getAttribute("message") : "" %>
        </p>
    </div>
</div>
</body>
</html>
