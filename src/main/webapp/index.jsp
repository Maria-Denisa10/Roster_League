<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Roster League - Clasament</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .header-blue {
            background-color: #007bff;
            color: white;
            text-transform: uppercase;
            font-weight: bold;
            letter-spacing: 1px;
        }
        .navbar-brand {
            font-weight: bold;
            text-transform: uppercase;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4 shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="MainServlet">ROSTER LEAGUE</a>
        <div class="collapse navbar-collapse">
            <div class="navbar-nav">
                <a class="nav-link active" href="MainServlet">Clasament</a>
                <a class="nav-link" href="MainServlet">Refresh Date</a>
            </div>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="card shadow border-0">
        <div class="card-header header-blue text-center py-3">
            <h2 class="mb-0">CLASAMENT </h2>
        </div>

        <div class="card-body p-0">
            <table class="table table-hover mb-0 text-center">
                <thead class="table-dark">
                <tr>
                    <th>Loc</th>
                    <th>Echipă</th>
                    <th>Oraș</th>
                    <th>Meciuri</th>
                    <th>Puncte</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="team" items="${standings}" varStatus="status">
                    <tr class="align-middle">
                        <td><strong>${status.index + 1}</strong></td>
                        <td>
                            <a href="TeamMatches?teamName=${team.name}" class="text-decoration-none fw-bold text-primary">
                                    ${team.name}
                            </a>
                        </td>
                        <td>${team.city}</td>
                        <td>${team.gamesPlayed}</td>
                        <td>
                            <span class="badge bg-success px-3 py-2 fs-6">
                                ${team.points} Puncte
                            </span>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty standings}">
                    <tr>
                        <td colspan="5" class="py-5 text-muted">
                            Nu există date în clasament.<br>
                            <a href="MainServlet" class="btn btn-sm btn-outline-primary mt-2">Apasă aici pentru a inițializa datele</a>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
        <div class="card-footer bg-white text-center py-2">
            <small class="text-muted">Sistem dezvoltat pe Jakarta EE & GlassFish 7.0.25</small>
        </div>
    </div>
</div>

</body>
</html>