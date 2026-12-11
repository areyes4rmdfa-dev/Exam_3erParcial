<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="conexion.jsp"%>
<%
request.setCharacterEncoding("UTF-8");
if(!"ADMIN".equalsIgnoreCase((String)session.getAttribute("rol"))){response.sendRedirect("login.jsp");return;}
String titulo=request.getParameter("titulo"),categoria=request.getParameter("categoria"),descripcion=request.getParameter("descripcion"),contenido=request.getParameter("contenido"),id=request.getParameter("id");
if(titulo==null||categoria==null||descripcion==null||contenido==null||titulo.trim().isEmpty()||contenido.trim().isEmpty()||conn==null){response.sendRedirect("formularioRecurso.jsp?error=1");return;}
String tipo="LECCION"; if("Tips y Consejos".equals(categoria))tipo="TIP"; else if("Normatividades".equals(categoria))tipo="NORMATIVIDAD";
String imagen="img/ia-generativa.svg";if("Tips y Consejos".equals(categoria))imagen="img/tips-ia.svg";if("Normatividades".equals(categoria))imagen="img/normas-ia.svg";
try{
 int idCategoria; try(PreparedStatement pc=conn.prepareStatement("SELECT id_categoria FROM categorias WHERE nombre=? AND estado=1")){pc.setString(1,categoria);try(ResultSet rc=pc.executeQuery()){if(!rc.next())throw new SQLException("No existe la categoria seleccionada.");idCategoria=rc.getInt(1);}}
 if(id!=null&&!id.trim().isEmpty()){
  String sql="UPDATE contenidos SET titulo=?,descripcion=?,contenido=?,tipo=?,imagen=?,id_categoria=?,fecha_actualizacion=CURRENT_TIMESTAMP WHERE id_contenido=?";
  try(PreparedStatement ps=conn.prepareStatement(sql)){ps.setString(1,titulo.trim());ps.setString(2,descripcion.trim());ps.setString(3,contenido.trim());ps.setString(4,tipo);ps.setString(5,imagen);ps.setInt(6,idCategoria);ps.setInt(7,Integer.parseInt(id));ps.executeUpdate();}
 }else{
  String sql="INSERT INTO contenidos(titulo,descripcion,contenido,tipo,imagen,id_categoria,id_autor,estado) VALUES(?,?,?,?,?,?,?,1)";
  try(PreparedStatement ps=conn.prepareStatement(sql)){ps.setString(1,titulo.trim());ps.setString(2,descripcion.trim());ps.setString(3,contenido.trim());ps.setString(4,tipo);ps.setString(5,imagen);ps.setInt(6,idCategoria);Object autor=session.getAttribute("id_usuario");if(autor==null)ps.setNull(7,Types.INTEGER);else ps.setInt(7,((Integer)autor).intValue());ps.executeUpdate();}
 }
 response.sendRedirect("admin.jsp?guardado=1");
}catch(Exception e){application.log("Error al guardar contenido",e);response.sendRedirect("formularioRecurso.jsp?error=1");}finally{try{conn.close();}catch(Exception ignored){}}
%>
