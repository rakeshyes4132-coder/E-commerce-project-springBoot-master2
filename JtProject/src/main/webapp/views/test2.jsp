
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html>
 <body>
  <h1>test page</h1>
  
   <%
   //String name=(String)request.getAttribute("name");
   //Integer id= (Integer)request.getAttribute("id");
     
   %>
   <h1>
    Name: ${name}, id= ${id}
   </h1>
   <hr>
   
  
      <c:forEach var="item" items="${marks }">
      <h1>${item }</h1>
      </c:forEach>
   
   
   
   
   
   
   
    
    
  
 
 
 </body>
</html>// Activity generated on 2025-09-16 16:52:29
// Activity generated on 2025-09-16 16:53:28






// Activity generated on 2025-09-17 14:45:38
// Activity generated on 2025-09-17 14:45:59


