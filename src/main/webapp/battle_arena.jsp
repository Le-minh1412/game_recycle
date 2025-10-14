<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="com.example.model.User" %>

<%
    // Kiểm tra session đăng nhập
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    User user = (User) sess.getAttribute("user");
    String fullname = user.getUsername(); // hoặc fullname nếu User có trường fullname
%>

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Battle Arena</title>
<style>
  body {
    margin: 0;
    padding: 0;
    height: 100vh;
    font-family: Arial, Helvetica, sans-serif;
    background: #000;
    display: flex;
    justify-content: center;
    align-items: center;
  }
  .container {
    width: calc(100% - 600px);
    height: 100%;
    background: url("img/nen.jpg") no-repeat center center;
    background-size: cover;
    position: relative;
    padding: 20px;
    box-sizing: border-box;
    display: flex;
    flex-direction: column;
    margin: 0 auto;
    overflow: hidden;
  }
  .header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: rgba(11,18,32,0.85);
    padding: 12px 20px;
    border-radius: 10px;
    color: #fff;
    margin-bottom: 20px;
  }
  .player-info {
    display: flex;
    align-items: center;
    gap: 16px;
  }
  .player-info .icon { font-size: 28px; }
  .stats span { margin-right: 12px; }
  .header-icons { display: flex; gap: 16px; font-size: 22px; cursor: pointer; }
  .main {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: flex-end;
    padding-bottom: 20px;
  }
  .bins {
    display: flex;
    gap: 20px;
  }
  .bin {
    width: 200px;
    height: 150px;
    border-radius: 12px;
    display: flex;
    justify-content: center;
    align-items: center;
    cursor: pointer;
  }
  .bin img {
    width: 100%;
    height: 100%;
    object-fit: contain;
  }
  .trash {
    position: absolute;
    top: -80px;
    width: 60px;
    height: 60px;
    animation: fall linear forwards;
  }
  @keyframes fall {
    from { top: -80px; }
    to { top: 100vh; }
  }
</style>
</head>
<body>
<div class="container">

  <!-- Header -->
  <div class="header">
    <div class="player-info">
      <div class="icon">👤</div>
      <div class="name"><%= fullname %></div>
      <div class="stats">
        <span id="score">Điểm: 0</span>
      </div>
      <span id="timer">60</span>s
    </div>
    <div class="header-icons">
      <a href="setting.jsp" title="Settings">
        <div>⚙️</div>
      </a>
    </div>
  </div>

  <!-- Main -->
  <div class="main">
    <div class="bins">
      <div class="bin" data-bin="1"><img src="img/1.png" alt="Bin 1"></div>
      <div class="bin" data-bin="2"><img src="img/2.png" alt="Bin 2"></div>
      <div class="bin" data-bin="3"><img src="img/3.png" alt="Bin 3"></div>
      <div class="bin" data-bin="4"><img src="img/4.png" alt="Bin 4"></div>
    </div>
  </div>

  <!-- Overlay Game Over -->
  <div id="gameOverOverlay" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.8); color:#fff; display:flex; flex-direction:column; justify-content:center; align-items:center; z-index:1000;">
    <h1>Game Over</h1>
    <button id="playAgain" style="margin:10px; padding:10px 20px; font-size:18px;">Chơi lại</button>
    <button id="exitGame" style="margin:10px; padding:10px 20px; font-size:18px;">Thoát</button>
  </div>
</div>
</body>
</html>
