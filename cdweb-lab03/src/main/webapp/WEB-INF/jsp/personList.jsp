<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="UTF-8" />
  <title>Person List</title>
</head>
<body>
  <h1>Person List</h1>

  <table border="1">
    <tr>
      <th>First Name</th>
      <th>Last Name</th>
    </tr>

    <c:forEach items="${persons}" var="person">
      <tr>
        <td>${person.firstName}</td>
        <td>${person.lastName}</td>
      </tr>
    </c:forEach>

  </table>
</body>
</html>