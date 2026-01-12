<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Meciuri Echipă - Roster League</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .header-blue {
            background-color: #007bff; /* Albastrul cerut în cerință */
            color: white;
            text-transform: uppercase;
            font-weight: bold;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="MainServlet">ROSTER LEAGUE</a>
        <div class="navbar-nav">
            <a class="nav-link" href="MainServlet">Înapoi la Clasament</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="card shadow border-0">
        <div class="card-header header-blue text-center py-3">
            <h3 class="mb-0">MECIURILE ECHIPEI: ${teamName}</h3>
        </div>
        <div class="card-body p-0">
            <table class="table table-striped table-hover mb-0">
                <thead class="table-dark text-center">
                <tr>
                    <th>Echipa Gazdă</th>
                    <th>Scor</th>
                    <th>Echipa Oaspete</th>
                </tr>
                </thead>
                <tbody class="text-center">
                <c:forEach var="game" items="${matches}">
                    <tr class="align-middle">
                        <td class="fw-bold">${game.homeTeam.name}</td>
                        <td>
                            <span class="badge bg-success fs-5 px-3">
                                ${game.homeGoals} - ${game.awayGoals}
                            </span>
                        </td>
                        <td class="fw-bold">${game.awayTeam.name}</td>
                    </tr>
                </c:forEach>

                <c:if test="${empty matches}">
                    <tr>
                        <td colspan="3" class="py-5 text-muted">
                            Nu s-au găsit meciuri înregistrate pentru această echipă.
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
        <div class="card-footer bg-white text-center py-2">
            <small class="text-muted">Parametru primit: <strong>${teamName}</strong></small>
        </div>
    </div>
</div>
</body>
</html>