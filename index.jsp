<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="conexion.jsp"%>
<%
request.setCharacterEncoding("UTF-8");
String usuarioSesion=(String)session.getAttribute("usuario");
String rolSesion=(String)session.getAttribute("rol");
String seccion=request.getParameter("seccion")==null?"":request.getParameter("seccion");
String buscar=request.getParameter("buscar")==null?"":request.getParameter("buscar").trim();
String categoriaFiltro="";
if("aprendizaje".equals(seccion)) categoriaFiltro="Aprendizaje";
else if("tips".equals(seccion)) categoriaFiltro="Tips y Consejos";
else if("normas".equals(seccion)) categoriaFiltro="Normatividades";
PreparedStatement ps=null; ResultSet rs=null; boolean hay=false;
%>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>IA Aprende</title><link rel="stylesheet" href="css/bootstrap.min.css"><link rel="stylesheet" href="css/font-awesome.min.css"><link rel="stylesheet" href="css/style.css"></head><body>
<nav class="topbar"><a class="brand" href="index.jsp">IA Aprende</a><div class="top-actions"><a href="index.jsp">Inicio</a><%if(usuarioSesion==null){%><a href="login.jsp">Iniciar sesión</a><%}else{%><span><i class="fa fa-user"></i> <%=h(usuarioSesion)%></span><a href="cerrarSesion.jsp">Cerrar sesión</a><%}%></div></nav>
<div class="app-shell"><aside class="sidebar"><div class="side-brand">IA Aprende</div><div class="side-label">Menú principal</div>
<a class="side-link <%=seccion.isEmpty()?"active":""%>" href="index.jsp">Inicio</a><a class="side-link <%="aprendizaje".equals(seccion)?"active":""%>" href="index.jsp?seccion=aprendizaje">Aprendizaje</a><a class="side-link <%="tips".equals(seccion)?"active":""%>" href="index.jsp?seccion=tips">Tips y Consejos</a><a class="side-link <%="normas".equals(seccion)?"active":""%>" href="index.jsp?seccion=normas">Normatividades</a>
<%if("ADMIN".equalsIgnoreCase(rolSesion)){%><div class="side-label">Administración</div><a class="side-link" href="admin.jsp">Gestionar recursos</a><%}%></aside><main class="main-content">
<div class="welcome-box"><h1>Bienvenido a IA Aprende</h1><p>Aprende sobre inteligencia artificial generativa y agéntica mediante cursos breves, consejos y recomendaciones sencillas.</p></div>
<form method="get" action="index.jsp" class="search-form"><input class="form-control" type="search" name="buscar" placeholder="Buscar contenido..." value="<%=h(buscar)%>"><button class="btn btn-primary" type="submit">Buscar</button></form>
<div class="category-row"><a href="index.jsp?seccion=aprendizaje">Aprendizaje</a><a href="index.jsp?seccion=tips">Tips y Consejos</a><a href="index.jsp?seccion=normas">Normatividades</a></div>
<h2 class="section-title"><%=!buscar.isEmpty()?"Resultados de búsqueda":(!categoriaFiltro.isEmpty()?h(categoriaFiltro):"Catálogo de contenidos")%></h2><div class="card-grid">
<% if(conn==null){ %><div class="empty-state">No se pudo conectar con la base de datos. Revisa conexion.jsp.</div><% } else {
String sql="SELECT c.id_contenido,c.titulo,c.descripcion,c.imagen,cat.nombre AS categoria FROM contenidos c INNER JOIN categorias cat ON c.id_categoria=cat.id_categoria WHERE c.estado=1 AND (?='' OR cat.nombre=?) AND (?='' OR c.titulo LIKE ? OR c.descripcion LIKE ? OR c.contenido LIKE ?) ORDER BY c.fecha_creacion DESC";
try { ps=conn.prepareStatement(sql); ps.setString(1,categoriaFiltro); ps.setString(2,categoriaFiltro); String q="%"+buscar+"%"; ps.setString(3,buscar); ps.setString(4,q); ps.setString(5,q); ps.setString(6,q); rs=ps.executeQuery();
while(rs.next()){ hay=true; String imagen=rs.getString("imagen"); if(imagen==null||imagen.trim().isEmpty()){ String cat=rs.getString("categoria"); imagen="img/ia-generativa.svg"; if("Tips y Consejos".equals(cat)) imagen="img/tips-ia.svg"; if("Normatividades".equals(cat)) imagen="img/normas-ia.svg"; } %>
<article class="content-card"><a href="detalle.jsp?id=<%=rs.getInt("id_contenido")%>"><img class="card-image" src="<%=h(imagen)%>" alt="Imagen de <%=h(rs.getString("titulo"))%>"></a><div class="card-info"><span class="pill"><%=h(rs.getString("categoria"))%></span><h3><a href="detalle.jsp?id=<%=rs.getInt("id_contenido")%>"><%=h(rs.getString("titulo"))%></a></h3><p><%=h(rs.getString("descripcion"))%></p><a class="text-link" href="detalle.jsp?id=<%=rs.getInt("id_contenido")%>">Ver contenido</a></div></article>
<% } if(!hay){ %><div class="empty-state">No se encontraron contenidos.</div><% } } catch(SQLException e){ application.log("Error al consultar contenidos",e); %><div class="empty-state">Ocurrió un problema al consultar los contenidos.</div><% } finally { try{if(rs!=null)rs.close();}catch(Exception e){} try{if(ps!=null)ps.close();}catch(Exception e){} try{conn.close();}catch(Exception e){} } } %>
</div></main></div><script src="js/jquery.min.js"></script><script src="js/bootstrap.min.js"></script></body></html>
