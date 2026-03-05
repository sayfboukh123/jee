<%@page import="java.util.Date"%> 

<%@ page language="java" contentType="text/html; charset=ISO-8859-1" 
pageEncoding="ISO-8859-1"%> 
<!DOCTYPE html> 
<html> 
<head> 
<meta charset="ISO-8859-1"> 
<title>Insert title here</title> 
</head> 
<body> 
                Première JSP 
    <h2><% out.println(new Date()); %></h2>
    <h2><%= new Date() %></h2>
    <%  for (int i=1; i<=5; i++)  
{ %>    
      <h<%=i %>> Titre de niveau :<%=i %> </h<%=i %>>    
 <%} %> 
 
 <table border= "1"> 
        <%for (int i= 1; i<=4 ; i++) {%> 
        <tr> 
             <%for (int j= 1; j<=3 ; j++) {%> 
              
             <td> <%=i*j %></td> 
             <%} %> 
        </tr> 
        <%} %> </table>
         <h1>exercice:</h1>
        
        <table border="1">

<%
int L = 4;   // lignes
int C = 3;   // colonnes

for (int i = 1; i <= L; i++) {
%>

<tr>

<%
    for (int j = 1; j <= C; j++) {
        int valeur = i * j;

        // vérifier pair ou impair
        String couleur;
        if (valeur % 2 == 0) {
            couleur = "blue";   // pair
        } else {
            couleur = "red";    // impair
        }
%>

<td style="color:<%= couleur %>;">
    <%= valeur %>
</td>

<%
    }
%>

</tr>

<%
}
%>

</table>
        

 
                
</body> 
</html>