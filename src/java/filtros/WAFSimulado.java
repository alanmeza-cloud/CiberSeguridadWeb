package filtros;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class WAFSimulado implements Filter {

public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
throws IOException, ServletException {

HttpServletRequest req = (HttpServletRequest) request;
HttpServletResponse res = (HttpServletResponse) response;

String query = req.getQueryString();
String userAgent = req.getHeader("User-Agent");

// Detectar ataques
if(query != null && (
    query.toLowerCase().contains("select") ||
    query.toLowerCase().contains("drop") ||
    query.toLowerCase().contains("<script>") ||
    query.toLowerCase().contains("or 1=1")
)){
    res.sendRedirect("error.jsp?msg=⚠️ Ataque detectado (SQL/XSS)");
    return;
}

if(userAgent != null && userAgent.toLowerCase().contains("sqlmap")){
    res.sendRedirect("error.jsp?msg=⚠️ Herramienta de ataque detectada");
    return;
}

chain.doFilter(request, response);
}

public void init(FilterConfig f){}
public void destroy(){}

}