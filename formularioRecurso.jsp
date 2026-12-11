<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="conexion.jsp"%>
<%
if(!"ADMIN".equalsIgnoreCase((String)session.getAttribute("rol"))){response.sendRedirect("login.jsp");return;}
String id=request.getParameter("id"); String titulo="",categoria="Aprendizaje",descripcion="",contenido="",tipo="LECCION";
PreparedStatement ps=null;ResultSet rs=null;
if(id!=null&&conn!=null){try{ps=conn.prepareStatement("SELECT c.titulo,c.descripcion,c.contenido,c.tipo,cat.nombre AS categoria FROM contenidos c INNER JOIN categorias cat ON c.id_categoria=cat.id_categoria WHERE c.id_contenido=?");ps.setInt(1,Integer.parseInt(id));rs=ps.executeQuery();if(rs.next()){titulo=rs.getString("titulo");categoria=rs.getString("categoria");descripcion=rs.getString("descripcion");contenido=rs.getString("contenido");tipo=rs.getString("tipo");}}catch(Exception e){application.log("Error al cargar recurso",e);}finally{try{if(rs!=null)rs.close();}catch(Exception e){}try{if(ps!=null)ps.close();}catch(Exception e){}try{conn.close();}catch(Exception e){}}}
%>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title><%=id==null?"Agregar":"Editar"%> recurso - IA Aprende</title><link rel="stylesheet" href="css/bootstrap.min.css"><link rel="stylesheet" href="css/style.css"></head><body>
<nav class="topbar"><a class="brand" href="index.jsp">IA Aprende</a><div class="top-actions"><a href="admin.jsp">Administración</a><a href="cerrarSesion.jsp">Cerrar sesión</a></div></nav>
<div class="form-page"><div class="form-heading"><h1><%=id==null?"Agregar recurso":"Editar recurso"%></h1><p>Completa los datos del contenido que deseas publicar.</p></div><div class="panel-card resource-form"><form action="guardarRecurso.jsp" method="post">
<%if(id!=null){%><input type="hidden" name="id" value="<%=h(id)%>"><%}%>
<div class="form-group"><label>Título del recurso</label><input class="form-control" type="text" name="titulo" maxlength="180" value="<%=h(titulo)%>" placeholder="Escribe el título" required></div>
<div class="form-group"><label>Categoría</label><select class="form-control" name="categoria" required><option value="Aprendizaje" <%="Aprendizaje".equals(categoria)?"selected":""%>>Aprendizaje</option><option value="Tips y Consejos" <%="Tips y Consejos".equals(categoria)?"selected":""%>>Tips y Consejos</option><option value="Normatividades" <%="Normatividades".equals(categoria)?"selected":""%>>Normatividades</option></select></div>
<div class="form-group"><label>Descripción del contenido</label><textarea class="form-control" name="descripcion" rows="3" maxlength="500" required><%=h(descripcion)%></textarea></div>
<div class="form-group"><label>Contenido</label><textarea class="form-control" name="contenido" rows="6" required><%=h(contenido)%></textarea></div>
<div class="form-actions"><button class="btn btn-primary" type="submit">Guardar recurso</button><a class="btn btn-default" href="admin.jsp">Cancelar</a></div></form></div></div></body></html>
