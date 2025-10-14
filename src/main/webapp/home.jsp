<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="com.example.db.DBConnection" %>

<%
    HttpSession sess = request.getSession(false);
    User user = null;
    if (sess != null) {
        user = (User) sess.getAttribute("user");
    }

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int accountId = user.getAccountId();

    String fullname = "";
    int wins = 0, totalMatches = 0, bestScore = 0;

    try (Connection conn = DBConnection.getConnection()) {
        String sql = "SELECT fullname, wins, total_matches, best_score " +
                     "FROM user_profiles WHERE user_id=?";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, accountId);
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            fullname = rs.getString("fullname");
            wins = rs.getInt("wins");
            totalMatches = rs.getInt("total_matches");
            bestScore = rs.getInt("best_score");
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
%>


<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Game Leaderboard</title>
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
    width: calc(100% - 300px);
    height: 100%;
    background: url("img/anh12.jpg") no-repeat center center;
    background-size: cover;
    position: relative;
    padding: 20px;
    box-sizing: border-box;
    display: flex;
    flex-direction: column;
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
  .main { flex: 1; display: flex; gap: 20px; }
  .practice button {
    padding: 20px 40px;
    font-size: 20px;
    font-weight: bold;
    background: linear-gradient(90deg,#0ea5a4,#6366f1);
    color: #fff;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    transition: 0.3s;
  }
  .practice { display: flex; justify-content: center; align-items: center; }
  .online-list {
    flex: 3;
    background: rgba(11,18,32,0.9);
    border-radius: 12px;
    overflow: hidden;
    color: #e6eef8;
    display: flex;
    flex-direction: column;
  }
  .online-list h2 {
    margin: 0;
    padding: 16px;
    background: linear-gradient(90deg,#0ea5a4,#6366f1);
    font-size: 18px;
    color: #fff;
  }
  .online-list table { width: 100%; border-collapse: collapse; }
  .online-list th, .online-list td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,.06);
  }
  .online-list th { background: rgba(255,255,255,.05); }
  .challenge-btn {
    padding: 6px 14px;
    border: none;
    border-radius: 8px;
    background: #0ea5a4;
    color: #fff;
    cursor: pointer;
    transition: 0.3s;
  }
  .challenge-btn:hover { background: #6366f1; }
</style>
</head>
<body>
<div class="container">

  <!-- Header -->
  <div class="header">
    <div class="player-info">
      <div class="icon">👤</div>
      <div class="name">Người chơi: <%= fullname %></div>
      <div class="stats">
        <span>Wins: <%= wins %></span>
        <span>Games: <%= totalMatches %></span>
        <span>Best: <%= bestScore %></span>
      </div>
    </div>
    <div class="header-icons">
      <a href="rankings.jsp" title="Bảng xếp hạng">
        <div>📊</div>
      </a>
      <a href="setting.jsp" title="Cài đặt">
        <div>⚙️</div>
      </a>

    </div>
  </div>

  <!-- Main -->
  <div class="main">
    <!-- Nút đấu luyện -->
    <div class="practice">
        <a href="battle_arena.jsp">
            <button type="button">Đấu luyện</button>
        </a>
    </div>

    <!-- Danh sách online -->
    <div class="online-list">
      <h2>Danh sách người chơi hoạt động</h2>
      <table>
        <thead>
          <tr>
            <th>Người chơi</th>
            <th>Trạng thái</th>
            <th>Wins</th>
            <th>Games</th>
            <th>Điểm</th>
            <th>Thách đấu</th>
          </tr>
        </thead>
        <tbody>
          <%
            try (Connection conn = DBConnection.getConnection()) {
                String sql = "SELECT fullname, best_score, wins, total_matches, status " +
                            "FROM user_profiles WHERE status=1 AND user_id<>?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setInt(1, accountId);
                ResultSet rs = stmt.executeQuery();
                while (rs.next()) {
                    String name = rs.getString("fullname");
                    int score = rs.getInt("best_score");
                    int winsOther = rs.getInt("wins");
                    int totalOther = rs.getInt("total_matches");
                    int st = rs.getInt("status");
                    String stText = (st == 1 ? "Online" : (st == 2 ? "In game" : "Offline"));
          %>
          <tr>
            <td><%= name %></td>
            <td><%= stText %></td>
            <td><%= winsOther %></td>
            <td><%= totalOther %></td>
            <td><%= score %></td>
            <td><button class="challenge-btn">Thách đấu</button></td>
          </tr>
          <%
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
          %>
        </tbody>
      </table>
    </div>
  </div>
</div>
</body>
</html>
