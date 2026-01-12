package org.rosterleague.entities;

import jakarta.ejb.EJB;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import org.rosterleague.common.Request;
import org.rosterleague.entities.Game;

@WebServlet(name = "TeamMatches", value = "/TeamMatches")
public class TeamMatches extends HttpServlet {

    @EJB
    private Request requestBean;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String teamName = request.getParameter("teamName");

        if (teamName != null && !teamName.isEmpty()) {
            List<Game> matches = requestBean.getMatchesForTeam(teamName);

            request.setAttribute("teamName", teamName);
        }

        request.getRequestDispatcher("/matches.jsp").forward(request, response);
    }
}