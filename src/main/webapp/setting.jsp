<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="com.example.model.User" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.db.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    User user = (User) sess.getAttribute("user");
    int accountId = user.getAccountId();

    // Logout logic
    if ("true".equals(request.getParameter("logout"))) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE user_profiles SET status=0 WHERE user_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, accountId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        sess.invalidate();
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Game Settings</title>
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
    padding: 20px;
    box-sizing: border-box;
    display: flex;
    flex-direction: column;
    margin: 0 auto;
  }
  .settings-box {
    width: 100%;
    max-width: 700px;
    margin: auto;
    background: rgba(11,18,32,0.9);
    border-radius: 12px;
    padding: 25px;
    color: #fff;
    text-align: center;
  }
  .settings-box h2 {
    margin: 0 0 20px 0;
    padding: 10px 0;
    font-size: 28px;
    background: linear-gradient(90deg,#0ea5a4,#6366f1);
    border-radius: 8px;
  }
  .volume-control {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;
    margin-bottom: 30px;
  }
  .volume-control span { font-size: 24px; }
  input[type="range"] { width: 200px; }
  .buttons {
    display: flex;
    justify-content: space-around;
    margin-top: 20px;
  }
  .buttons button {
    padding: 10px 20px;
    font-size: 16px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
  }
  .btn-back { background: #007bff; color: #fff; }
  .btn-back:hover { background: #0056b3; }
  .btn-logout { background: #dc3545; color: #fff; }
  .btn-logout:hover { background: #a71d2a; }
</style>
</head>
<body>
<div class="container">
  <div class="settings-box">
    <h2>⚙️ Game Settings</h2>

    <div class="volume-control">
      <span>🔈</span>
      <input type="range" min="0" max="100" value="50" id="volumeSlider">
      <span>🔊</span>
    </div>

    <div class="buttons">
      <button class="btn-back" onclick="window.location.href='home.jsp'">Quay lại</button>
      <button class="btn-logout" onclick="window.location.href='setting.jsp?logout=true'">Đăng xuất</button>
    </div>
  </div>
</div>

<script>
  const slider = document.getElementById('volumeSlider');
  slider.addEventListener('input', () => {
      console.log('Volume:', slider.value);
      // Gắn volume vào âm thanh game nếu cần
  });
</script>
</body>
</html>
