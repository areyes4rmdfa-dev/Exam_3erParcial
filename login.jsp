<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
String usuarioSesion=(String)session.getAttribute("usuario");
%>
<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Acceso - IA Aprende</title><link rel="stylesheet" href="css/bootstrap.min.css"><link rel="stylesheet" href="css/style.css"></head><body>
<div class="auth-page"><div class="auth-card">
<h1 class="auth-title">Acceso a Plataforma IA</h1><p class="auth-sub">Inicia sesión como administrador</p>
<%if("1".equals(request.getParameter("error"))){%><div class="alert alert-danger">Correo o contraseña incorrectos.</div><%}%><%if("1".equals(request.getParameter("db"))){%><div class="alert alert-danger">No se pudo conectar con la base de datos. Revisa la configuración de MySQL.</div><%}%>
<form action="validarLogin.jsp" method="post">
<div class="form-group"><label>Correo electrónico</label><input class="form-control" type="email" name="correo" placeholder="admin@iaaprende.com" required></div>
<div class="form-group"><label>Contraseña</label><input class="form-control" type="password" name="password" placeholder="Contraseña" required></div>
<button class="btn btn-primary btn-block" type="submit">Entrar</button>
</form><div class="auth-foot"><a href="index.jsp">Volver al inicio</a></div>
<p class="demo-access">Acceso temporal de prueba:<br><strong>admin@iaaprende.com</strong><br><strong>admin123</strong></p>
</div></div></body></html>
