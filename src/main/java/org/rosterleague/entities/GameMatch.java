package org.rosterleague.entities;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
public class GameMatch implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    private String team1;
    private String team2;
    private int score1;
    private int score2;
    private String leagueName;

}