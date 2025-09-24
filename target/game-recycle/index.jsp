<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Login - Game</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: #000; /* nền ngoài */
            font-family: Arial, Helvetica, sans-serif;
            color: #000;

            display: flex;
            justify-content: center; /* căn giữa khung chính */
            align-items: center;
        }

        /* khung chính */
        .container {
            width: calc(100% - 300px); /* trừ 150px lề mỗi bên */
            height: 100vh;
            display: flex;
            background: #111;
        }

        /* khung ảnh */
        .image-section {
            flex: 3; /* chiếm 3/4 */
            background: url("img/anh12.jpg") no-repeat center center;
            background-size: cover;
        }

        /* khung nội dung */
        .content-section {
            flex: 1; /* chiếm 1/4 */
            display: flex;
            flex-direction: column;
            padding: 40px 20px;
            background: #fff; /* nền trắng */
        }

        /* tiêu đề */
        .title {
            font-size: 34px;   /* to hơn */
            font-weight: bold;
            color: #000;
            margin: 0 0 10px 0;
        }

        /* mô tả game */
        .subtitle {
            font-size: 16px;
            font-weight: normal;
            color: #444;
            margin-bottom: 20px;
        }

        /* nhóm nút */
        .buttons {
            width: 100%;
            display: flex;
            flex-direction: column;
            
        }

        .btn {
            width: 80%; /* nút vừa đẹp */
            padding: 14px;
            margin: 8px 0;
            font-size: 16px;
            font-weight: normal;  /* chữ nhẹ */
            border: none;
            border-radius: 0;     /* bỏ bo tròn */
            cursor: pointer;
            background: #e0e0e0;  /* xám nhạt */
            color: #333;          
            transition: 0.3s;
        }
        .btn:hover {
            background: #cfcfcf; /* xám đậm hơn khi hover */
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Ảnh bên trái -->
        <div class="image-section"></div>

        <!-- Nội dung bên phải -->
        <div class="content-section">
            <h1 class="title">Phân loại rác</h1>
            <p class="subtitle">Nhận biết và phân loại rác</p>

            <div class="buttons">
                <form action="login.jsp" method="get">
                    <button type="submit" class="btn">Đăng nhập</button>
                </form>
                <form action="register.jsp" method="get">
                    <button type="submit" class="btn">Đăng ký</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
