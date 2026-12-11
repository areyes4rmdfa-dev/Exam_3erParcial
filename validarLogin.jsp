<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="conexion.jsp"%>
<%
request.setCharacterEncoding("UTF-8");
String correo = request.getParameter("correo");
String password = request.getParameter("password");
if (conn == null) { response.sendRedirect("login.jsp?db=1"); return; }
if (correo == null || password == null || correo.trim().isEmpty() || password.isEmpty()) {
    conn.close(); response.sendRedirect("login.jsp?error=1"); return;
}
String sql = "SELECT id_usuario, nombre, correo, rol FROM usuarios WHERE correo = ? AND password = ? AND estado = 1";
try (PreparedStatement ps = conn.prepareStatement(sql)) {
    ps.setString(1, correo.trim()); ps.setString(2, password);
    try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            session.setAttribute("id_usuario", rs.getInt("id_usuario"));
            session.setAttribute("usuario", rs.getString("nombre"));
            session.setAttribute("correo", rs.getString("correo"));
            session.setAttribute("rol", rs.getString("rol"));
            response.sendRedirect("ADMIN".equalsIgnoreCase(rs.getString("rol")) ? "admin.jsp" : "index.jsp");
        } else response.sendRedirect("login.jsp?error=1");
    }
} catch (SQLException e) {
    application.log("Error al validar el inicio de sesion", e);
    response.sendRedirect("login.jsp?db=1");
} finally { try { conn.close(); } catch (Exception ignored) {} }
%>
