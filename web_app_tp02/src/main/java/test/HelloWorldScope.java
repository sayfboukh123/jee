package test; 
import java.io.IOException; 
import java.io.PrintWriter; 
import jakarta.servlet.ServletContext; 
import jakarta.servlet.ServletException; 
import jakarta.servlet.annotation.WebServlet; 
import jakarta.servlet.http.HttpServlet; 
import jakarta.servlet.http.HttpServletRequest; 
import jakarta.servlet.http.HttpServletResponse; 
import jakarta.servlet.http.HttpSession; 
 
@WebServlet("/HelloWorldScope") 
public class HelloWorldScope extends HttpServlet { 
 private static final long serialVersionUID = 1L; 
    
 protected void doGet(HttpServletRequest request, HttpServletResponse 
response) throws ServletException, IOException { 
  // Préciser le type du contenu à généré 
response.setContentType( "text/html" ); 
//Récupérer l'objet d'écriture de la réponse 
PrintWriter out = response.getWriter(); 
//Récupérer la valeur du paramètre prenom" 
String prenom = request.getParameter("prenom"); 
//Référencer à la session 
HttpSession session = request.getSession(true); 
//Placer la variable dans la session si elle est non nulle 
if (prenom !=null) 
session.setAttribute("prenom", prenom); 
//référencer au contexte  (portée application) 
ServletContext contexte = request.getServletContext(); 
//Placer la variable dans le contexte si elle est non nulle 
if (prenom !=null) 
contexte.setAttribute("prenom", prenom); 
//Paser à la page JSP "scope.jsp" 
request.getRequestDispatcher("scope.jsp").forward(request, response); 
} 
} 