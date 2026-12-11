<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.SQLException"%>
<%!
public String h(String valor) {
    if (valor == null) return "";
    return valor.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;")
                .replace("'", "&#x27;");
}
%>
<%
/* Conexion JDBC siguiendo el estilo del ZIP original de referencia. */
Connection conn = null;
String dbError = null;
try {
    Class.forName("com.mysql.jdbc.Driver");
    String url = "jdbc:mysql://localhost:3306/ia_aprende_exam?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    conn = DriverManager.getConnection(url, "root", "");
} catch (Exception e) {
    dbError = e.getMessage();
    application.log("IA Aprende - Error de conexion a MySQL: " + e.getMessage(), e);
}
%>
