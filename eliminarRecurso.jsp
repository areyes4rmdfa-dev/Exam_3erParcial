<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="conexion.jsp"%>
<%
if(!"ADMIN".equalsIgnoreCase((String)session.getAttribute("rol"))){response.sendRedirect("login.jsp");return;}
String id=request.getParameter("id");
try{if(conn!=null&&id!=null){try(PreparedStatement ps=conn.prepareStatement("DELETE FROM contenidos WHERE id_contenido=?")){ps.setInt(1,Integer.parseInt(id));ps.executeUpdate();}}response.sendRedirect("admin.jsp?eliminado=1");}
catch(Exception e){application.log("Error al eliminar contenido",e);response.sendRedirect("admin.jsp?error=1");}
finally{try{if(conn!=null)conn.close();}catch(Exception ignored){}}
%>
