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
            background: #000; 
            font-family: Arial, Helvetica, sans-serif;
            color: #000;

            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* khung chính */
        .container {
            width: calc(100% - 300px);
            height: 100vh;
            display: flex;
            background: #111;
        }

        /* khung ảnh */
        .image-section {
            flex: 3; 
            background: url("img/anh12.jpg") no-repeat center center;
            background-size: cover;
        }

        /* nội dung */
        .content-section {
            flex: 1;
            display: flex;
            flex-direction: column;
            padding: 40px 20px;
            background: #fff; 
        }

        /* tiêu đề */
        .title {
            font-size: 34px; 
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

        .buttons {
            width: 100%;
            display: flex;
            flex-direction: column;
            
        }

        .btn {
            width: 80%; 
            padding: 14px;
            margin: 8px 0;
            font-size: 16px;
            font-weight: normal;  
            border: none;
            border-radius: 0;    
            cursor: pointer;
            background: #e0e0e0; 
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

        <div class="image-section"></div>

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
