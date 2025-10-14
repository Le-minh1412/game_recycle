<%@ page import="java.sql.*" %>
<%@ page import="com.example.db.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
  .board {
    width: 100%;
    max-width: 700px;
    margin: 0 auto;
    background: rgba(11, 18, 32, 0.9);
    border-radius: 12px;
    box-shadow: 0 6px 30px rgba(0,0,0,.6);
    overflow: hidden;
  }
  .board h2 {
    margin: 0;
    padding: 20px 24px;
    background: linear-gradient(90deg,#0ea5a4,#6366f1);
    font-size: 20px;
    color: #fff;
  }
  table {
    width: 100%;
    border-collapse: collapse;
    color: #e6eef8;
  }
  th, td {
    padding: 12px 16px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,.06);
  }
  th {
    background: rgba(255,255,255,.05);
    font-weight: 700;
  }
  .rank { width: 60px; font-weight: 700; }
  .player { text-align: left; }
  .avatar {
    width: 32px;
    height: 32px;
    border-radius: 50%;
    background: #1f2937;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    margin-right: 8px;
    font-weight: 700;
  }
  tr.top1 { background: rgba(255, 215, 0, .12); }
  tr.top2 { background: rgba(192, 192, 192, .12); }
  tr.top3 { background: rgba(205, 127, 50, .12); }
</style>
</head>
<body>
<div class="container">
  <div class="board">
    <h2>🏆 Game Leaderboard</h2>
    <table>
      <thead>
        <tr>
          <th class="rank">Rank</th>
          <th>Player</th>
          <th>Wins</th>
          <th>Games</th>
          <th>Best Score</th>
        </tr>
      </thead>
      <tbody>
        <%
          try (Connection conn = DBConnection.getConnection()) {
              String sql = "SELECT fullname, wins, total_matches, best_score " +
                           "FROM user_profiles " +
                           "ORDER BY wins DESC, best_score DESC LIMIT 10";
              PreparedStatement ps = conn.prepareStatement(sql);
              ResultSet rs = ps.executeQuery();

              int rank = 1;
              while (rs.next()) {
                  String fullname = rs.getString("fullname");
                  int wins = rs.getInt("wins");
                  int total = rs.getInt("total_matches");
                  int best = rs.getInt("best_score");

                  String rowClass = "";
                  if (rank == 1) rowClass = "top1";
                  else if (rank == 2) rowClass = "top2";
                  else if (rank == 3) rowClass = "top3";
        %>
        <tr class="<%= rowClass %>">
          <td><%= rank %></td>
          <td class="player"><span class="avatar"><%= fullname.charAt(0) %></span> <%= fullname %></td>
          <td><%= wins %></td>
          <td><%= total %></td>
          <td><%= best %></td>
        </tr>
        <%
                  rank++;
              }
          } catch (Exception e) {
              out.println("<tr><td colspan='5'>Lỗi: " + e.getMessage() + "</td></tr>");
          }
        %>
      </tbody>
    </table>
  </div>
</div>
</body>
</html>
