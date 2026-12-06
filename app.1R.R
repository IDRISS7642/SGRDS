
# SGRDS - SYSTEME DE GESTION DES RESULTATS ET DES SOUTENANCES
# Universite Peleforo GON COULIBALY (UPGC)

library(shiny)
library(bslib)
library(DT)
library(shinydashboard)
library(readxl)
library(writexl)
# ---------------------------
# THEME ET STYLE GENERAL
# ---------------------------

theme_sgrds <- bs_theme(
  version = 5,
  bootswatch = "flatly",
  primary = "#174A72",
  secondary = "#6C8498",
  success = "#198754",
  info = "#0DCAF0",
  base_font = font_google("Roboto"),
  heading_font = font_google("Roboto")
)

style_sgrds <- "
  body {
    background-color: #F3F6F9;
    color: #263746;
    font-family: 'Roboto', sans-serif;
  }

  .entete {
    background: linear-gradient(115deg, #123B5D, #1E668A);
    color: white;
    padding: 22px 28px;
    border-radius: 12px;
    margin-bottom: 22px;
    display: flex;
    align-items: center;
    gap: 22px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.10);
  }

  .entete img {
    width: 105px;
    max-height: 105px;
    object-fit: contain;
    background: white;
    padding: 7px;
    border-radius: 10px;
  }

  .entete-texte {
    flex: 1;
    text-align: center;
  }

  .entete h2 {
    font-size: 22px;
    font-weight: 800;
    margin: 0 0 5px 0;
  }

  .entete h4 {
    font-size: 16px;
    margin: 4px 0;
  }

  .entete h3 {
    font-size: 17px;
    margin: 9px 0 0 0;
    font-weight: 700;
  }

  .connexion {
    max-width: 470px;
    margin: 35px auto;
    padding: 30px;
    background: white;
    border-radius: 14px;
    box-shadow: 0 5px 22px rgba(0,0,0,0.09);
  }

  .connexion h3 {
    color: #174A72;
    text-align: center;
    font-weight: 800;
    margin-bottom: 8px;
  }

  .connexion .btn {
    width: 100%;
    margin-top: 10px;
  }

  .sidebar {
    background: white;
    padding: 16px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.05);
  }
/* NOUVEAU CODE POUR LE MENU */
.shiny-input-radiogroup .radio input[type='radio'] {
  display: none !important; /* Fait disparaître les cercles */
}

.shiny-input-radiogroup .radio label {
  display: flex;
  align-items: center;
  padding: 12px 10px;
  margin-bottom: 10px; /* Espace entre les icônes */
  font-size: 14px; /* Écriture plus petite */
  border-radius: 6px;
  cursor: pointer;
}

.shiny-input-radiogroup .radio label:hover {
  background-color: #f0f4f8; /* Effet au survol */
  color: #174A72;
}

.shiny-input-radiogroup .radio label i {
  margin-right: 12px; /* Espace entre l'icône et le texte */
  width: 20px;
  text-align: center;
}
.shiny-input-radiogroup .radio label:has(input[type='radio']:checked) {
  background-color: #E3F2FD;
  color: #174A72;
  font-weight: bold;
}

  .bloc-principal {
    background: white;
    padding: 22px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.05);
    margin-bottom: 18px;
  }

  .titre-section {
    color: #174A72;
    font-weight: 800;
    border-bottom: 2px solid #DCE7EF;
    padding-bottom: 10px;
    margin-bottom: 18px;
  }

  .carte-indicateur {
    background: white;
    border-left: 5px solid #1E668A;
    padding: 18px;
    border-radius: 10px;
    min-height: 112px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.05);
    margin-bottom: 15px;
  }

  .carte-indicateur .libelle {
    color: #617587;
    font-size: 13px;
    font-weight: 700;
    text-transform: uppercase;
  }

  .carte-indicateur .valeur {
    color: #174A72;
    font-size: 29px;
    font-weight: 800;
    margin-top: 8px;
  }

  /* Cartes des calculs de délibération */
  .carte-calcul {
    background: #FFFFFF;
    border: 1px solid #DCE7EF;
    border-left: 5px solid #1E668A;
    border-radius: 10px;
    padding: 16px 18px;
    min-height: 126px;
    margin-bottom: 15px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.05);
  }

  .carte-calcul .calcul-libelle {
    color: #617587;
    font-size: 12px;
    font-weight: 800;
    text-transform: uppercase;
    line-height: 1.4;
    min-height: 34px;
  }

  .carte-calcul .calcul-valeur {
    color: #174A72;
    font-size: 27px;
    font-weight: 800;
    margin-top: 8px;
  }

  .carte-calcul .calcul-detail {
    color: #718096;
    font-size: 11px;
    margin-top: 4px;
  }

  .carte-calcul-finale {
    background: #EAF6EF;
    border: 2px solid #198754;
    border-left: 7px solid #198754;
  }

  .carte-calcul-finale .calcul-libelle,
  .carte-calcul-finale .calcul-valeur {
    color: #146C43;
  }

  .carte-calcul-finale .calcul-valeur {
    font-size: 32px;
  }

  .etiquette-finale {
    display: inline-block;
    background: #198754;
    color: #FFFFFF;
    border-radius: 20px;
    padding: 4px 10px;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: .4px;
    margin-bottom: 8px;
  }

  .pied {
    color: #718096;
    text-align: center;
    font-size: 12px;
    margin: 22px 0 8px 0;
  }

  /* Actions compactes dans les tableaux */
  .sgrds-action {
    width: 27px; height: 25px; padding: 2px 0; margin: 0 2px;
    line-height: 20px; font-size: 11px; border-radius: 5px;
  }
  .sgrds-matricule { color: #0D6EFD; font-weight: 700; text-decoration: underline; cursor: pointer; }
  /* Icône œil superposée dans le champ, sans modifier ses dimensions */
  .password-field {
    position: relative;
    width: 100%;
  }
  .password-field .form-group {
    margin-bottom: 0;
    width: 100%;
  }
  .password-field input {
    width: 100%;
    box-sizing: border-box;
    padding-right: 42px;
  }
  .password-toggle {
    position: absolute;
    right: 10px;
    top: 39px;
    z-index: 10;
    width: auto !important;
    margin: 0 !important;
    padding: 4px;
    border: 0;
    background: transparent;
    color: #526575;
    cursor: pointer;
    line-height: 1;
  }

  .aide {
    color: #66788A;
    font-size: 12px;
    font-style: italic;
  }

  .btn-espace {
    margin: 4px;
  }

  @media (max-width: 700px) {
    .entete {
      display: block;
      text-align: center;
    }
    .entete img {
      margin-bottom: 12px;
    }
    .entete h2 {
      font-size: 18px;
    }
  }
"

# ---------------------------
# DONNEES DE DEMONSTRATION
# ---------------------------
# Ces tableaux sont temporaires. Ils seront remplaces ou alimentes
# par la base de donnees du projet lors de l'integration.

candidats_demo <- data.frame(
  Matricule = character(),
  Nom = character(),
  Prenom = character(),
  Nationalite = character(),
  Date_naissance = character(),
  Lieu_naissance = character(),
  Contact = character(),
  Email = character(),
  Genre = character(),
  Niveau = character(),
  Filiere = character(),
  Master_de = character(),
  Option = character(),
  Theme_memoire = character(),
  Structure_accueil_stage = character(),
  Annee = character(),
  stringsAsFactors = FALSE
)

notes_demo <- data.frame(
  Matricule = character(),
  M1S1 = numeric(),
  M1S2 = numeric(),
  M2S1 = numeric(),
  Note_stage_sur_20 = numeric(),
  Note_soutenance_sur_40 = numeric(),
  TSS_sur_60 = numeric(),
  MSS_sur_20 = numeric(),
  MT_sur_60 = numeric(),
  MD_sur_20 = numeric(),
  stringsAsFactors = FALSE
)

soutenances_demo <- data.frame(
  Matricule = character(),
  Date = character(),
  Lieu = character(),
  Numero_ordre = character(),
  Statut = character(),
  stringsAsFactors = FALSE
)

resultats_demo <- data.frame(
  Matricule = character(),
  Note_finale = numeric(),
  Mention = character(),
  Deliberation = character(),
  Decision_finale = character(),
  stringsAsFactors = FALSE
)

# ---------------------------
# INTERFACE UTILISATEUR
# ---------------------------

ui <- fluidPage(
  theme = theme_sgrds,

  tags$head(
    tags$meta(charset = "UTF-8"),
    tags$style(HTML(style_sgrds)),
    tags$script(HTML("$(document).on('click', '.sgrds-edit, .sgrds-delete', function(){
      var action = $(this).hasClass('sgrds-edit') ? 'edit' : 'delete';
      Shiny.setInputValue('sgrds_row_action', {action: action, table: $(this).data('table'), row: $(this).data('row'), nonce: Math.random()}, {priority: 'event'});
    });
    $(document).on('click', '.sgrds-matricule', function(e){
      e.preventDefault();
      Shiny.setInputValue('candidat_matricule_selectionne', $(this).data('matricule'), {priority: 'event'});
    });
    $(document).on('click', '.password-toggle', function(){
      var input = $('#motdepasse');
      var visible = input.attr('type') === 'password';
      input.attr('type', visible ? 'text' : 'password');
      $(this).find('i').toggleClass('fa-eye fa-eye-slash');
      $(this).attr('aria-label', visible ? 'Masquer le mot de passe' : 'Afficher le mot de passe');
    });"))
  ),

  uiOutput("page")
)

# ---------------------------
# SERVEUR
# ---------------------------

server <- function(input, output, session) {
  `%||%` <- function(x, y) if (is.null(x) || length(x) == 0) y else x


  # Sources de données de la session (maquette frontend).
  # Elles seront remplacées par les tables persistantes de la base E2.
  candidats_data <- reactiveVal(candidats_demo)
  notes_data <- reactiveVal(notes_demo)
  soutenances_data <- reactiveVal(soutenances_demo)
  resultats_data <- reactiveVal(resultats_demo)
  historique_excel <- reactiveVal(data.frame())
  table_en_edition <- reactiveVal(NULL)
  ligne_en_edition <- reactiveVal(NULL)

  # Etat temporaire de connexion
  authentifie <- reactiveVal(FALSE)

  # Journal d'activites de demonstration
  activites <- reactiveVal(character(0))

  ajouter_activite <- function(message) {
    ancienne_liste <- activites()
    heure <- format(Sys.time(), "%d/%m/%Y %H:%M")
    activites(c(paste0(heure, " - ", message), ancienne_liste))
  }


  # Calculs suivant la fiche officielle de PV de délibération.
  valeurs_notes <- reactive({
    m1s1 <- input$note_m1s1
    m1s2 <- input$note_m1s2
    m2s1 <- input$note_m2s1
    stage <- input$note_stage
    soutenance <- input$note_soutenance

    valeurs_semestres <- c(m1s1, m1s2, m2s1)
    valeurs_soutenance <- c(stage, soutenance)

    mt <- if (length(valeurs_semestres) == 3 && all(is.finite(valeurs_semestres))) {
      sum(valeurs_semestres)
    } else NA_real_

    tss <- if (length(valeurs_soutenance) == 2 && all(is.finite(valeurs_soutenance))) {
      sum(valeurs_soutenance)
    } else NA_real_

    mss <- if (is.finite(tss)) tss / 3 else NA_real_
    md <- if (all(is.finite(c(mt, mss)))) (mt + mss) / 4 else NA_real_

    list(mt = mt, tss = tss, mss = mss, md = md)
  })

  calculs_enregistres <- reactiveVal(NULL)

  calcul_resultat <- reactive({
    if (is.null(calculs_enregistres())) valeurs_notes() else calculs_enregistres()
  })

  format_note <- function(x, bareme) {
    if (length(x) == 0 || !is.finite(x)) "À renseigner" else
      paste0(format(round(x, 2), nsmall = 2), " / ", bareme)
  }

  output$calc_tss <- renderText(format_note(valeurs_notes()$tss, 60))
  output$calc_mss <- renderText(format_note(valeurs_notes()$mss, 20))
  output$calc_mt  <- renderText(format_note(valeurs_notes()$mt, 60))
  output$calc_md  <- renderText(format_note(valeurs_notes()$md, 20))
  output$resultat_md <- renderText(format_note(calcul_resultat()$md, 20))

  mention_automatique <- reactive({
    md <- calcul_resultat()$md
    if (length(md) == 0 || !is.finite(md)) return("À déterminer")
    if (md < 10) return("Non renseignée")
    if (md < 12) return("Passable")
    if (md < 14) return("Assez bien")
    if (md < 16) return("Bien")
    if (md < 18) return("Très bien")
    if (md <= 20) return("Excellent")
    "À vérifier"
  })
  output$mention_auto <- renderText(mention_automatique())

  # ---------------------------
  # ENTETE DE L'APPLICATION
  # ---------------------------

  entete_application <- function() {
    div(
      class = "entete",
      
      # Logo de l'université à gauche
      img(
        src = "logo_upgc.png",
        alt = "Logo UPGC",
        class = "logo-entete"
      ),
      
      # Texte au centre
      div(
        class = "entete-texte",
        h2("UNIVERSITE PELEFORO GON COULIBALY"),
        h4("UFR SCIENCES BIOLOGIQUES"),
        h3("SYSTEME DE GESTION DES RESULTATS ET DES SOUTENANCES"),
        p("CONSEIL SCIENTIFIQUE")
      ),
      
      # Logo de l'UFR à droite
      img(
        src = "logo_ufr",
        alt = "Logo UFR Sciences Biologiques",
        class = "logo-entete"
      )
    )
  }
  

  # ---------------------------
  # PAGE DE CONNEXION
  # ---------------------------

  page_connexion <- function() {
    tagList(
      entete_application(),

      div(
        class = "connexion",
        h3("Bienvenue"),
        p(
          "Veuillez vous identifier pour accéder a votre espace.",
          style = "text-align:center; color:#66788A;"
        ),

        textInput(
          "identifiant",
          "Identifiant",
          placeholder = "Saisissez votre identifiant"
        ),

        div(
          class = "password-field",
          passwordInput(
            "motdepasse",
            "Mot de passe",
            placeholder = "Saisissez votre mot de passe"
          ),
          tags$button(type = "button", class = "password-toggle", `aria-label` = "Afficher le mot de passe", icon("eye"))
        ),

        actionButton(
          "connexion",
          "Se connecter",
          icon = icon("right-to-bracket"),
          class = "btn-primary"
        ),

        p(
          "Accès reservé aux utilisateurs autorisés.",
          class = "pied"
        )
      ),

      p(
        "© 2026 - UPGC | UFR Sciences Biologiques",
        class = "pied"
      )
    )
  }

  # ---------------------------
  # STRUCTURE DE L'APPLICATION
  # ---------------------------

  page_principale <- function() {
    tagList(
      entete_application(),

      sidebarLayout(
        sidebarPanel(
          width = 3,

          div(
            class = "sidebar",

            h4("MENU PRINCIPAL", class = "titre-section"),

            radioButtons(
              "menu",
              label = NULL,

              choiceNames = list(
                tagList(icon("house"), " Accueil"),
                tagList(icon("users"), " Gestion des candidats"),
                tagList(icon("book-open"), " Saisie des notes"),
                tagList(icon("calendar-check"), " Gestion des soutenances"),
                tagList(icon("clipboard-check"), " Résultats et délibérations"),
                tagList(icon("file-pdf"), " Procès-verbaux et fiches"),
                tagList(icon("chart-column"), " Statistiques")
              ),

              choiceValues = c(
                "accueil",
                "candidats",
                "notes",
                "soutenances",
                "resultats",
                "documents",
                "statistiques"
              ),

              selected = "accueil"
            ),

            tags$hr(),

            actionButton(
              "deconnexion",
              "Se déconnecter",
              icon = icon("right-from-bracket"),
              class = "btn-outline-danger",
              width = "100%"
            )
          )
        ),

        mainPanel(
          width = 9,
          uiOutput("contenu")
        )
      ),

      p(
        "© 2026 - UPGC | SGRDS | UFR Sciences Biologiques",
        class = "pied"
      )
    )
  }

  # ---------------------------
  # AFFICHAGE CONNEXION / APPLICATION
  # ---------------------------

  output$page <- renderUI({
    if (!authentifie()) {
      page_connexion()
    } else {
      page_principale()
    }
  })

  # ---------------------------
  # TABLEAU DE BORD
  # ---------------------------

  page_accueil <- function() {
    tagList(
      h3("Tableau de bord", class = "titre-section"),

      fluidRow(
        column(
          4,
          div(
            class = "carte-indicateur",
            div(class = "libelle", "Candidats enregistrés"),
            div(class = "valeur", nrow(candidats_data()))
          )
        ),

        column(
          4,
          div(
            class = "carte-indicateur",
            div(class = "libelle", "Soutenances enregistrées"),
            div(class = "valeur", nrow(soutenances_data()))
          )
        ),

        column(
          4,
          div(
            class = "carte-indicateur",
            div(class = "libelle", "Résultats renseignés"),
            div(class = "valeur", nrow(resultats_data()))
          )
        )
      ),

      div(
        class = "bloc-principal",
        h4("Accès rapide", class = "titre-section"),

        actionButton(
          "aller_candidats",
          "Enregistrer un candidat",
          icon = icon("user-plus"),
          class = "btn-primary btn-espace"
        ),

        actionButton(
          "aller_notes",
          "Saisir des notes",
          icon = icon("book"),
          class = "btn-primary btn-espace"
        ),

        actionButton(
          "aller_soutenances",
          "Programmer une soutenance",
          icon = icon("calendar-plus"),
          class = "btn-primary btn-espace"
        ),

        actionButton(
          "aller_resultats",
          "Renseigner les délibérations",
          icon = icon("clipboard-check"),
          class = "btn-primary btn-espace"
        )
      ),

      div(
        class = "bloc-principal",
        h4("Activités récentes", class = "titre-section"),
        uiOutput("liste_activites")
      ),

      div(
        class = "bloc-principal",
        h4("Informations académiques", class = "titre-section"),
        p("Année universitaire : 2026 - 2027"),
        p("Structure : UFR Sciences Biologiques"),
        p("Institution : Université Peleforo GON COULIBALY"),
        p(class = "aide",
          "Les indicateurs seront alimentés automatiquement après connexion à la base de données.")
      )
    )
  }

  # ---------------------------
  # GESTION DES CANDIDATS
  # ---------------------------

  page_candidats <- function() {
    tagList(
      h3("Gestion des candidats / impétrants", class = "titre-section"),

      div(
        class = "bloc-principal",
        h4("Informations du candidat"),

        fluidRow(
          column(6, textInput("cand_matricule", "Matricule")),
          column(6, textInput("cand_nom", "Nom"))
        ),

        fluidRow(
          column(6, textInput("cand_prenom", "Prénom")),
          column(6, textInput("cand_nationalite", "Nationalité", placeholder = "Ex. : Ivoirienne"))
        ),

        fluidRow(
          column(6, dateInput(
            "cand_naissance",
            "Date de naissance",
            language = "fr",
            format = "dd/mm/yyyy"
          )),
          column(6, textInput("cand_lieu_naissance", "Lieu de naissance", placeholder = "Ville et pays de naissance"))
        ),

        fluidRow(
          column(6, textInput("cand_contact", "Contact téléphonique")),
          column(6, textInput(
            "cand_email",
            "Adresse e-mail",
            placeholder = "exemple@gmail.com"
          ))
        ),

        fluidRow(
          column(6, selectInput(
            "cand_genre",
            "Genre",
            choices = c("Choisir..." = "", "Féminin" = "F", "Masculin" = "M")
          )),
          column(6, selectInput(
            "cand_niveau",
            "Niveau",
            choices = c("Choisir..." = "", "Master" = "Master", "Doctorat" = "Doctorat")
          )),
        ),

        fluidRow(
          
          column(6, textInput("cand_filiere", "Département")),
          column(6, numericInput(
            "cand_annee",
            "Année d'inscription",
            value = 2026,
            min = 2000,
            max = 2100,
            step = 1
          )),
          
        ),

        fluidRow(
          
          column(6, fileInput(
            "cand_photo",
            "Photo du candidat",
            accept = c("image/png", "image/jpeg")
          ))
        ),

        tags$hr(),
        h4("Informations du mémoire et du stage"),

        fluidRow(
          column(6, textInput(
            "cand_master_de",
            "Master de",
            value = "",
            placeholder = "Ex. : Master 2"
          )),
          column(6, textInput(
            "cand_option",
            "Option / spécialité",
            value = "",
            placeholder = "Préciser l'option ou la spécialité"
          ))
        ),

        fluidRow(
          column(6, textInput(
            "cand_structure_stage",
            "Structure d'accueil du stage",
            value = "",
            placeholder = "Nom de l'entreprise, du laboratoire ou de l'établissement"
          ))
        ),

        textAreaInput(
          "cand_theme_memoire",
          "Thème du mémoire",
          value = "",
          rows = 3,
          placeholder = "Saisir l'intitulé complet du mémoire"
        ),

        actionButton(
          "enregistrer_candidat",
          "Enregistrer le candidat",
          icon = icon("floppy-disk"),
          class = "btn-success"
        ),

        p(
          class = "aide",
          "Interface de saisie : l'enregistrement définitif sera relié au module base de données."
        )
      ),

      div(
        class = "bloc-principal",
        h4("Liste des candidats"),
        DTOutput("table_candidats"),
        br(), actionButton("vider_candidats", "Supprimer toutes les données de ce tableau", icon = icon("trash"), class = "btn-danger")
      )
    )
  }

  # ---------------------------
  # SAISIE DES MOYENNES ET DES NOTES DE SOUTENANCE
  # ---------------------------

  page_notes <- function() {
    tagList(
      h3("Saisie des notes", class = "titre-section"),

      div(
        class = "bloc-principal",
        h4("Informations académiques"),

        fluidRow(
          column(6, textInput("note_matricule", "Matricule du candidat")),
          column(6, numericInput(
            "note_m1s1", "Moyenne M1 - Semestre 1 (/20)",
            value = NA, min = 0, max = 20, step = 0.25
          ))
        ),

        fluidRow(
          column(6, numericInput(
            "note_m1s2", "Moyenne M1 - Semestre 2 (/20)",
            value = NA, min = 0, max = 20, step = 0.25
          )),
          column(6, numericInput(
            "note_m2s1", "Moyenne M2 - Semestre 1 (/20)",
            value = NA, min = 0, max = 20, step = 0.25
          ))
        ),

        tags$hr(),
        h4("Notes de stage et de soutenance"),

        fluidRow(
          column(6, numericInput(
            "note_stage", "Note de stage - Maître de stage (/20)",
            value = NA, min = 0, max = 20, step = 0.25
          )),
          column(6, numericInput(
            "note_soutenance", "Note de soutenance - Jury (/40)",
            value = NA, min = 0, max = 40, step = 0.25
          ))
        ),

        tags$hr(),
        h4("Calculs automatiques"),

        fluidRow(
          column(6, div(
            class = "carte-calcul",
            div(class = "calcul-libelle", "Total stage + soutenance (TSS)"),
            div(class = "calcul-valeur", textOutput("calc_tss", inline = TRUE)),
            div(class = "calcul-detail", "Note de stage (/20) + note de soutenance (/40) — résultat sur 60")
          )),
          column(6, div(
            class = "carte-calcul",
            div(class = "calcul-libelle", "Moyenne stage + soutenance (MSS)"),
            div(class = "calcul-valeur", textOutput("calc_mss", inline = TRUE)),
            div(class = "calcul-detail", "TSS divisé par 3 — résultat sur 20")
          ))
        ),
        fluidRow(
          column(6, div(
            class = "carte-calcul",
            div(class = "calcul-libelle", "Moyenne théorique (MT)"),
            div(class = "calcul-valeur", textOutput("calc_mt", inline = TRUE)),
            div(class = "calcul-detail", "M1S1 + M1S2 + M2S1 — résultat sur 60")
          )),
          column(6, div(
            class = "carte-calcul carte-calcul-finale",
            div(class = "etiquette-finale", "MOYENNE FINALE"),
            div(class = "calcul-libelle", "Moyenne délibérative (MD)"),
            div(class = "calcul-valeur", textOutput("calc_md", inline = TRUE)),
            div(class = "calcul-detail", "(MT + MSS) divisé par 4 — résultat final sur 20")
          ))
        ),

        actionButton(
          "enregistrer_note",
          "Enregistrer les moyennes et les notes",
          icon = icon("floppy-disk"),
          class = "btn-success"
        ),

        p(
          class = "aide",
          "Les moyennes semestrielles sont saisies directement. Les totaux et moyennes de délibération sont calculés automatiquement selon la fiche officielle de PV."
        )
      ),

      div(
        class = "bloc-principal",
        h4("Moyennes et notes enregistrées"),
        DTOutput("table_notes"),
        br(), actionButton("vider_notes", "Supprimer toutes les données de ce tableau", icon = icon("trash"), class = "btn-danger")
      )
    )
  }

  # ---------------------------
  # GESTION DES SOUTENANCES
  # ---------------------------

  page_soutenances <- function() {
    tagList(
      h3("Gestion des soutenances", class = "titre-section"),

      div(
        class = "bloc-principal",
        h4("Informations générales"),

        fluidRow(
          column(6, textInput("sout_matricule", "Matricule du candidat")),
          column(6, dateInput(
            "sout_date",
            "Date de soutenance",
            language = "fr",
            format = "dd/mm/yyyy"
          ))
        ),

        textInput(
          "sout_lieu",
          "Lieu de la soutenance",
          placeholder = "Ex. : Salle de conférence de l'UFR Sciences Biologiques"
        ),

        fluidRow(
          column(6, textInput("sout_numero", "Numéro d'ordre")),
          column(6, selectInput(
            "sout_statut",
            "Statut de la soutenance",
            choices = c(
              "Programmée" = "Programmée",
              "Effectuée" = "Effectuée",
              "Validée" = "Validée"
            )
          ))
        )
      ),

      div(
        class = "bloc-principal",
        h4("Composition du jury"),

        h5("Président"),
        fluidRow(
          column(4, textInput("jury_president_nom", "Nom et prénoms")),
          column(4, textInput("jury_president_qualite", "Qualité")),
          column(4, textInput("jury_president_affiliation", "Affiliation"))
        ),

        tags$hr(),

        h5("Superviseur"),
        fluidRow(
          column(4, textInput("jury_superviseur_nom", "Nom et prénoms")),
          column(4, textInput("jury_superviseur_qualite", "Qualité")),
          column(4, textInput("jury_superviseur_affiliation", "Affiliation"))
        ),

        tags$hr(),

        h5("Co-encadrant"),
        fluidRow(
          column(4, textInput("jury_coencadrant_nom", "Nom et prénoms")),
          column(4, textInput("jury_coencadrant_qualite", "Qualité")),
          column(4, textInput("jury_coencadrant_affiliation", "Affiliation"))
        ),

        tags$hr(),

        h5("Examinateur / Instructeur"),
        fluidRow(
          column(4, textInput("jury_examinateur_nom", "Nom et prénoms")),
          column(4, textInput("jury_examinateur_qualite", "Qualité")),
          column(4, textInput("jury_examinateur_affiliation", "Affiliation"))
        ),

        actionButton(
          "enregistrer_soutenance",
          "Enregistrer les informations de soutenance",
          icon = icon("floppy-disk"),
          class = "btn-success"
        ),

        p(
          class = "aide",
          "Les fonctions des membres du jury correspondent aux rubriques de la fiche officielle de PV."
        )
      ),

      div(
        class = "bloc-principal",
        h4("Suivi des soutenances"),
        DTOutput("table_soutenances"),
        br(), actionButton("vider_soutenances", "Supprimer toutes les données de ce tableau", icon = icon("trash"), class = "btn-danger")
      )
    )
  }

  # ---------------------------
  # RESULTATS ET DELIBERATIONS
  # ---------------------------

  page_resultats <- function() {
    tagList(
      h3("Résultats et délibérations", class = "titre-section"),

      div(
        class = "bloc-principal",
        h4("Décision du jury"),

        textInput("res_matricule", "Matricule du candidat"),

        fluidRow(
          column(6, div(
            strong("Moyenne délibérative calculée (/20) : "),
            textOutput("resultat_md", inline = TRUE)
          )),
          column(6, div(
            strong("Mention : "),
            textOutput("mention_auto", inline = TRUE),
            p(class = "aide", "Mention attribuée automatiquement selon la moyenne délibérative.")
          ))
        ),

        selectInput(
          "res_deliberation",
          "Délibération",
          choices = c(
            "Choisir..." = "",
            "Admis" = "Admis",
            "Ajourné" = "Ajourné",
            "Admis sous réserve" = "Admis sous réserve",
            "Délibération en attente" = "En attente"
          )
        ),

        selectInput(
          "res_decision",
          "Décision finale",
          choices = c(
            "Choisir..." = "",
            "Autorisé à soutenir" = "Autorisé à soutenir",
            "Diplôme validé" = "Diplôme validé",
            "Reprise / complément demandé" = "Reprise / complément demandé",
            "Décision en attente" = "Décision en attente"
          )
        ),

        textAreaInput(
          "res_observation",
          "Observations du Conseil scientifique",
          rows = 3,
          placeholder = "Saisir une observation éventuelle..."
        ),

        actionButton(
          "enregistrer_resultat",
          "Enregistrer la délibération",
          icon = icon("check-circle"),
          class = "btn-success"
        ),

        p(
          class = "aide",
          "Les valeurs proposées sont des choix d'interface à valider avec le Conseil scientifique avant la mise en production."
        )
      ),

      div(
        class = "bloc-principal",
        h4("Tableau des résultats et décisions"),
        DTOutput("table_resultats"),
        br(), actionButton("vider_resultats", "Supprimer toutes les données de ce tableau", icon = icon("trash"), class = "btn-danger")
      )
    )
  }

  # ---------------------------
  # DOCUMENTS ET EXPORTS
  # ---------------------------

  page_documents <- function() {
    tagList(
      h3("Procès-verbaux et fiches individuelles", class = "titre-section"),

      div(
        class = "bloc-principal",
        tabsetPanel(
          type = "tabs",

          tabPanel(
            title = tagList(icon("file-pdf"), " Procès-verbal"),
            br(),
            h4("Génération du procès-verbal"),
            textInput("doc_matricule_pv", "Matricule pour le procès-verbal"),
            actionButton(
              "generer_pv",
              "Générer le procès-verbal (PDF)",
              icon = icon("file-pdf"),
              class = "btn-primary"
            )
          ),

          tabPanel(
            title = tagList(icon("file-lines"), " Fiche individuelle"),
            br(),
            h4("Génération de la fiche individuelle"),
            textInput("doc_matricule_fiche", "Matricule pour la fiche individuelle"),
            actionButton(
              "generer_fiche",
              "Générer la fiche individuelle (PDF)",
              icon = icon("file-lines"),
              class = "btn-primary"
            )
          ),

          tabPanel(
            title = tagList(icon("bullhorn"), " Avis de soutenance"),
            br(),
            h4("Génération de l'avis de soutenance"),
            p(class = "aide", "Saisir le matricule du candidat. Le Master, l'option, le thème, l'auteur, le lieu et la date sont récupérés depuis Gestion des candidats et Gestion des soutenances."),
            textInput(
              "avis_matricule",
              "Matricule du candidat",
              placeholder = "Saisir le matricule de l'étudiant"
            ),
            downloadButton(
              "telecharger_avis",
              "Télécharger l'avis de soutenance (PDF)",
              class = "btn-primary"
            ),
            p(class = "aide", "Le lieu et la date sont repris automatiquement depuis Gestion des soutenances. Aucune autre saisie n'est nécessaire.")
          )
        )
      ),

      div(
        class = "bloc-principal",
        h4("Tableau récapitulatif et échanges Excel", class = "titre-section"),
        tabsetPanel(
          type = "tabs",
          tabPanel(
            title = tagList(icon("file-import"), " Importer depuis Excel"),
            br(),
            p("Importer le fichier historique du Conseil scientifique (.xlsx ou .xls). Les lignes importées seront ajoutées au tableau récapitulatif de cette page."),
            fileInput("import_excel_file", "Choisir le fichier Excel", accept = c(".xlsx", ".xls")),
            actionButton("importer_excel", "Importer les données", icon = icon("upload"), class = "btn-success"),
            p(class = "aide", "Vérifiez les colonnes du fichier avant l'importation. Les données importées sont conservées dans la session de démonstration ; la persistance définitive nécessitera la connexion à la base de données.")
          ),
          tabPanel(
            title = tagList(icon("file-export"), " Exporter vers Excel"),
            br(),
            p("Vérifiez le tableau récapitulatif ci-dessous, puis téléchargez les données au format Excel."),
            downloadButton("telecharger_excel_recap", "Exporter les données vers Excel", class = "btn-success"),
            downloadButton("telecharger_csv_recap", "Exporter les données vers CSV", class = "btn-outline-primary")
          )
        )
      ),
      div(
        class = "bloc-principal",
        h4("Tableau récapitulatif des étudiants", class = "titre-section"),
        p(class = "aide", "Ce tableau rassemble les informations des différents modules. Les tableaux des autres écrans restent indépendants dans leur présentation."),
        DTOutput("table_recapitulatif"),
        br(),
        actionButton("vider_recapitulatif", "Supprimer toutes les lignes du tableau récapitulatif", icon = icon("trash"), class = "btn-danger")
      ),
      div(
        class = "bloc-principal",
        h4("Exports complémentaires"),
        actionButton("export_excel", "Exporter vers Excel", icon = icon("file-excel"), class = "btn-outline-success btn-espace"),
        actionButton("export_csv", "Exporter vers CSV", icon = icon("file-csv"), class = "btn-outline-primary btn-espace")
      )
    )
  }

  # ---------------------------
  # STATISTIQUES
  # ---------------------------

  page_statistiques <- function() {
    tagList(
      h3("Tableau statistique", class = "titre-section"),

      fluidRow(
        column(
          6,
          div(
            class = "bloc-principal",
            h4("Résultats par filière"),
            plotOutput("graphique_filiere", height = "250px")
          )
        ),

        column(
          6,
          div(
            class = "bloc-principal",
            h4("Répartition par genre"),
            plotOutput("graphique_genre", height = "250px")
          )
        )
      ),

      fluidRow(
        column(
          6,
          div(
            class = "bloc-principal",
            h4("Taux de réussite"),
            plotOutput("graphique_reussite", height = "250px")
          )
        ),

        column(
          6,
          div(
            class = "bloc-principal",
            h4("Évolution par promotion"),
            plotOutput("graphique_promotion", height = "250px")
          )
        )
      ),

      p(
        class = "aide",
        "Les graphiques seront alimentés par les données réelles et les indicateurs calculés dans le module statistiques."
      )
    )
  }

  # ---------------------------
  # NAVIGATION ENTRE LES PAGES
  # ---------------------------

  output$contenu <- renderUI({
    req(authentifie())
    req(input$menu)

    switch(
      input$menu,
      accueil = page_accueil(),
      candidats = page_candidats(),
      notes = page_notes(),
      soutenances = page_soutenances(),
      resultats = page_resultats(),
      documents = page_documents(),
      statistiques = page_statistiques()
    )
  })

  # ---------------------------
  # TABLEAUX INTERACTIFS DT
  # ---------------------------

  # Tableaux interactifs avec actions par ligne.
  construire_table <- function(donnees, nom_table) {
    if (nom_table == "candidats" && "Matricule" %in% names(donnees) && nrow(donnees) > 0) {
      donnees$Matricule <- vapply(donnees$Matricule, function(m) {
        paste0('<a href="#" class="sgrds-matricule" data-matricule="', htmltools::htmlEscape(as.character(m)), '">', htmltools::htmlEscape(as.character(m)), '</a>')
      }, character(1))
    }
    if (nrow(donnees) == 0) {
      donnees$Actions <- character(0)
    } else {
      donnees$Actions <- vapply(seq_len(nrow(donnees)), function(i) {
        paste0(
          '<button type="button" class="btn btn-success sgrds-action sgrds-edit" title="Modifier" aria-label="Modifier" data-table="', nom_table, '" data-row="', i, '"><i class="fa fa-pen"></i></button>',
          '<button type="button" class="btn btn-danger sgrds-action sgrds-delete" title="Supprimer" aria-label="Supprimer" data-table="', nom_table, '" data-row="', i, '"><i class="fa fa-trash"></i></button>'
        )
      }, character(1))
    }
    datatable(donnees, rownames = FALSE, escape = FALSE,
      selection = "none",
      options = list(pageLength = 5, scrollX = TRUE, autoWidth = TRUE,
        language = list(url = "//cdn.datatables.net/plug-ins/1.13.6/i18n/fr-FR.json")))
  }

  output$table_candidats <- renderDT(construire_table(candidats_data(), "candidats"))
  output$table_notes <- renderDT(construire_table(notes_data(), "notes"))
  output$table_soutenances <- renderDT(construire_table(soutenances_data(), "soutenances"))
  output$table_resultats <- renderDT(construire_table(resultats_data(), "resultats"))

  tableau_recapitulatif <- reactive({
    c <- candidats_data(); n <- notes_data(); s <- soutenances_data(); r <- resultats_data()
    # Jointure par matricule sans modifier les tableaux des autres écrans.
    base <- c
    if (nrow(base) == 0 && nrow(n) > 0) base <- data.frame(Matricule = n$Matricule, stringsAsFactors = FALSE)
    if (nrow(base) == 0 && nrow(s) > 0) base <- data.frame(Matricule = s$Matricule, stringsAsFactors = FALSE)
    if (nrow(base) == 0 && nrow(r) > 0) base <- data.frame(Matricule = r$Matricule, stringsAsFactors = FALSE)
    if (nrow(base) > 0 && "Matricule" %in% names(base)) {
      if (nrow(n) > 0) base <- merge(base, n, by = "Matricule", all.x = TRUE, suffixes = c("", "_notes"))
      if (nrow(s) > 0) base <- merge(base, s, by = "Matricule", all.x = TRUE, suffixes = c("", "_soutenance"))
      if (nrow(r) > 0) base <- merge(base, r, by = "Matricule", all.x = TRUE, suffixes = c("", "_resultat"))
    }
    # Colonnes correspondant au tableau historique fourni par le Conseil scientifique.
    correspondances <- c(Nom = "Nom", Prenom = "Prénom", Genre = "Genre", Theme_memoire = "Thème de recherche",
      Encadrant = "Encadrant", Origine = "Origine", Superviseur = "Superviseur", Refere = "Référé",
      President = "Président", Avis_instruction = "Avis d'instruction", Date = "Date de soutenance",
      Note_finale = "Note", Numero_ordre = "N° ordre", Mention = "Mention", Contact = "Contact")
    out <- data.frame(check.names = FALSE)
    out[["N° ordre"]] <- if ("Numero_ordre" %in% names(base)) base$Numero_ordre else seq_len(nrow(base))
    out[["N° CE"]] <- if ("Matricule" %in% names(base)) base$Matricule else character(nrow(base))
    for (nm in names(correspondances)) {
      label <- correspondances[[nm]]
      if (nm %in% names(base)) out[[label]] <- base[[nm]]
      else if (label %in% names(base)) out[[label]] <- base[[label]]
      else if (label %in% c("Note", "Date de soutenance")) out[[label]] <- rep(NA, nrow(base))
      else out[[label]] <- rep("", nrow(base))
    }
    if (nrow(historique_excel()) > 0) {
      hist <- historique_excel()
      # Alignement des colonnes du fichier historique sur celles du tableau de consultation.
      for (col in names(out)) if (!col %in% names(hist)) hist[[col]] <- NA
      out <- rbind(out, hist[, names(out), drop = FALSE])
    }
    out
  })

  output$table_recapitulatif <- renderDT({
    d <- tableau_recapitulatif()
    d$Actions <- if (nrow(d)) vapply(seq_len(nrow(d)), function(i) paste0(
      '<button type="button" class="btn btn-success sgrds-action sgrds-edit" title="Modifier" aria-label="Modifier" data-table="recapitulatif" data-row="', i, '"><i class="fa fa-pen"></i></button>',
      '<button type="button" class="btn btn-danger sgrds-action sgrds-delete" title="Supprimer" aria-label="Supprimer" data-table="recapitulatif" data-row="', i, '"><i class="fa fa-trash"></i></button>'
    ), character(1)) else character(0)
    datatable(d, rownames = FALSE, escape = FALSE, selection = "none",
      options = list(pageLength = 10, scrollX = TRUE,
        language = list(url = "//cdn.datatables.net/plug-ins/1.13.6/i18n/fr-FR.json")))
  })

  # ---------------------------
  # JOURNAL D'ACTIVITES
  # ---------------------------

  output$liste_activites <- renderUI({
    if (length(activites()) == 0) {
      p("Aucune activité enregistrée pour le moment.")
    } else {
      tags$ul(
        lapply(head(activites(), 8), tags$li)
      )
    }
  })


  # Suppression globale avec confirmation, tableau par tableau.
  for (tbl in c("candidats", "notes", "soutenances", "resultats")) local({
    t <- tbl
    observeEvent(input[[paste0("vider_", t)]], {
      showModal(modalDialog(title = "Confirmation", paste("Supprimer toutes les lignes du tableau", t, "?"),
        footer = tagList(modalButton("Annuler"), actionButton(paste0("confirmer_vider_", t), "Tout supprimer", class = "btn-danger")), easyClose = FALSE))
    })
    observeEvent(input[[paste0("confirmer_vider_", t)]], {
      if (t == "candidats") candidats_data(candidats_demo)
      if (t == "notes") notes_data(notes_demo)
      if (t == "soutenances") soutenances_data(soutenances_demo)
      if (t == "resultats") resultats_data(resultats_demo)
      removeModal(); showNotification(paste("Tableau", t, "vidé."), type = "warning")
    })
  })

  # ---------------------------
  # CONNEXION PROVISOIRE
  # ---------------------------

  observeEvent(input$connexion, {
    req(input$identifiant, input$motdepasse)

    # Identifiants de demonstration uniquement.
    # A remplacer par l'authentification securisee du projet.
    if (
      identical(input$identifiant, "conseil") &&
      identical(input$motdepasse, "UPGC2026!")
    ) {
      authentifie(TRUE)
      ajouter_activite("Connexion à l'application.")
      showNotification(
        "Connexion réussie.",
        type = "message"
      )
    } else {
      showNotification(
        "Identifiant ou mot de passe incorrect.",
        type = "error"
      )
    }
  })

  observeEvent(input$deconnexion, {
    ajouter_activite("Déconnexion de l'application.")
    authentifie(FALSE)
  })

  # ---------------------------
  # BOUTONS D'ACCES RAPIDE
  # ---------------------------

  observeEvent(input$aller_candidats, {
    updateRadioButtons(session, "menu", selected = "candidats")
  })

  observeEvent(input$aller_notes, {
    updateRadioButtons(session, "menu", selected = "notes")
  })

  observeEvent(input$aller_soutenances, {
    updateRadioButtons(session, "menu", selected = "soutenances")
  })

  observeEvent(input$aller_resultats, {
    updateRadioButtons(session, "menu", selected = "resultats")
  })

  # ---------------------------
  # ACTIONS DE LA MAQUETTE
  # ---------------------------
  # Les notifications ci-dessous confirment uniquement le clic.
  # Elles ne signifient pas que les donnees sont deja sauvegardees.

  observeEvent(input$candidat_matricule_selectionne, {
    matricule <- as.character(input$candidat_matricule_selectionne)
    d <- candidats_data()
    ligne <- d[as.character(d$Matricule) == matricule, , drop = FALSE]
    req(nrow(ligne) == 1)
    updateTextInput(session, "cand_matricule", value = ligne$Matricule[1])
    updateTextInput(session, "cand_nom", value = ligne$Nom[1])
    updateTextInput(session, "cand_prenom", value = ligne$Prenom[1])
    updateTextInput(session, "cand_nationalite", value = ligne$Nationalite[1])
    updateDateInput(session, "cand_naissance", value = if (nzchar(ligne$Date_naissance[1])) as.Date(ligne$Date_naissance[1]) else NA)
    updateTextInput(session, "cand_lieu_naissance", value = ligne$Lieu_naissance[1])
    updateTextInput(session, "cand_contact", value = ligne$Contact[1])
    updateTextInput(session, "cand_email", value = ligne$Email[1])
    updateSelectInput(session, "cand_genre", selected = ligne$Genre[1])
    updateSelectInput(session, "cand_niveau", selected = ligne$Niveau[1])
    updateTextInput(session, "cand_filiere", value = ligne$Filiere[1])
    updateTextInput(session, "cand_master_de", value = ligne$Master_de[1])
    updateTextInput(session, "cand_option", value = ligne$Option[1])
    updateTextAreaInput(session, "cand_theme_memoire", value = ligne$Theme_memoire[1])
    updateTextInput(session, "cand_structure_stage", value = ligne$Structure_accueil_stage[1])
    annee <- suppressWarnings(as.numeric(ligne$Annee[1]))
    updateNumericInput(session, "cand_annee", value = if (is.finite(annee)) annee else 2026)
    updateRadioButtons(session, "menu", selected = "candidats")
    showNotification(paste("Informations de", matricule, "chargées dans le formulaire. Vous pouvez les modifier."), type = "message", duration = 6)
  })

  observeEvent(input$enregistrer_candidat, {
    req(nzchar(trimws(input$cand_matricule)), nzchar(trimws(input$cand_nom)))
    d <- candidats_data()
    ligne <- data.frame(Matricule = input$cand_matricule, Nom = input$cand_nom, Prenom = input$cand_prenom,
      Nationalite = input$cand_nationalite, Date_naissance = as.character(input$cand_naissance),
      Lieu_naissance = input$cand_lieu_naissance, Contact = input$cand_contact, Email = input$cand_email,
      Genre = input$cand_genre, Niveau = input$cand_niveau, Filiere = input$cand_filiere,
      Master_de = input$cand_master_de, Option = input$cand_option, Theme_memoire = input$cand_theme_memoire,
      Structure_accueil_stage = input$cand_structure_stage, Annee = as.character(input$cand_annee), stringsAsFactors = FALSE)
    if (nrow(d) && input$cand_matricule %in% d$Matricule) d[d$Matricule == input$cand_matricule, names(ligne)] <- ligne
    else d <- rbind(d, ligne)
    candidats_data(d); ajouter_activite(paste("Candidat enregistré :", input$cand_matricule))
    showNotification("Candidat ajouté ou mis à jour dans la session.", type = "message")
  })

  observeEvent(input$enregistrer_note, {
    req(nzchar(trimws(input$note_matricule)))
    calculs_enregistres(valeurs_notes()); v <- valeurs_notes(); d <- notes_data()
    ligne <- data.frame(Matricule = input$note_matricule, M1S1 = input$note_m1s1, M1S2 = input$note_m1s2,
      M2S1 = input$note_m2s1, Note_stage_sur_20 = input$note_stage, Note_soutenance_sur_40 = input$note_soutenance,
      TSS_sur_60 = v$tss, MSS_sur_20 = v$mss, MT_sur_60 = v$mt, MD_sur_20 = v$md)
    if (nrow(d) && input$note_matricule %in% d$Matricule) d[d$Matricule == input$note_matricule, ] <- ligne else d <- rbind(d, ligne)
    notes_data(d); showNotification("Notes enregistrées dans la session.", type = "message")
  })

  observeEvent(input$enregistrer_soutenance, {
    req(nzchar(trimws(input$sout_matricule)))
    d <- soutenances_data()
    ligne <- data.frame(Matricule = input$sout_matricule, Date = as.character(input$sout_date), Lieu = input$sout_lieu,
      Numero_ordre = input$sout_numero, Statut = input$sout_statut, stringsAsFactors = FALSE)
    if (nrow(d) && input$sout_matricule %in% d$Matricule) d[d$Matricule == input$sout_matricule, ] <- ligne else d <- rbind(d, ligne)
    soutenances_data(d); showNotification("Soutenance enregistrée dans la session.", type = "message")
  })

  observeEvent(input$enregistrer_resultat, {
    req(nzchar(trimws(input$res_matricule)))
    d <- resultats_data(); md <- calcul_resultat()$md
    ligne <- data.frame(Matricule = input$res_matricule, Note_finale = md, Mention = mention_automatique(),
      Deliberation = input$res_deliberation, Decision_finale = input$res_decision, stringsAsFactors = FALSE)
    if (nrow(d) && input$res_matricule %in% d$Matricule) d[d$Matricule == input$res_matricule, ] <- ligne else d <- rbind(d, ligne)
    resultats_data(d); showNotification("Délibération enregistrée dans la session.", type = "message")
  })

  observeEvent(input$generer_pv, {
    showNotification(
      "Le bouton de génération du procès-verbal est prêt pour l'intégration du module PDF.",
      type = "message",
      duration = 5
    )
  })

  observeEvent(input$generer_fiche, {
    showNotification(
      "Le bouton de génération de la fiche individuelle est prêt pour l'intégration du module PDF.",
      type = "message",
      duration = 5
    )
  })

  output$telecharger_avis <- downloadHandler(
    filename = function() {
      matricule <- gsub("[^A-Za-z0-9_-]", "_", input$avis_matricule %||% "Candidat")
      paste0("Avis_de_soutenance_", matricule, ".pdf")
    },
    content = function(file) {
      matricule <- trimws(input$avis_matricule %||% "")

      if (!nzchar(matricule)) {
        stop("Veuillez saisir le matricule du candidat.")
      }

      candidat <- candidats_data()[candidats_data()$Matricule == matricule, , drop = FALSE]
      soutenance <- soutenances_data()[soutenances_data()$Matricule == matricule, , drop = FALSE]

      if (nrow(candidat) == 0) {
        stop("Aucun candidat correspondant à ce matricule n'est disponible. Vérifiez son enregistrement dans Gestion des candidats.")
      }
      if (nrow(soutenance) == 0) {
        stop("Aucune soutenance enregistrée pour ce candidat. Enregistrez d'abord sa date dans Gestion des soutenances.")
      }

      master <- if ("Master_de" %in% names(candidat)) candidat$Master_de[1] else ""
      option <- if ("Option" %in% names(candidat)) candidat$Option[1] else ""
      theme <- if ("Theme_memoire" %in% names(candidat)) candidat$Theme_memoire[1] else ""
      auteur <- paste(trimws(candidat$Prenom[1]), trimws(candidat$Nom[1]))
      lieu <- trimws(as.character(soutenance$Lieu[1]))
      date_soutenance <- as.character(soutenance$Date[1])

      champs <- c(master, option, theme, auteur, lieu, date_soutenance)
      if (any(is.na(champs)) || any(!nzchar(trimws(champs)))) {
        stop("Certaines informations du candidat ou de sa soutenance sont manquantes. Vérifiez Gestion des candidats et Gestion des soutenances, notamment le lieu de soutenance.")
      }

      grDevices::pdf(file, width = 8.27, height = 11.69, paper = "a4")
      on.exit(grDevices::dev.off(), add = TRUE)
      par(mar = c(0.5, 0.6, 0.5, 0.6), family = "serif")
      plot.new()
      plot.window(xlim = c(0, 1), ylim = c(0, 1))

      text(0.25, 0.94, "Ministère de l'Enseignement Supérieur et", cex = 0.88, font = 2)
      text(0.25, 0.91, "de la Recherche Scientifique", cex = 0.88, font = 2)
      text(0.75, 0.94, "REPUBLIQUE DE COTE D'IVOIRE", cex = 0.88, font = 2)
      text(0.75, 0.91, "Union-Discipline-Travail", cex = 0.82, font = 2)
      text(0.5, 0.80, "UNIVERSITE PELEFORO GON COULIBALY", cex = 0.85, font = 2)
      text(0.5, 0.77, "UFR SCIENCES BIOLOGIQUES", cex = 0.85, font = 2)
      text(0.5, 0.65, "AVIS DE SOUTENANCE", cex = 1.65, font = 4)

      text(0.12, 0.54, "Le public est cordialement invité à la soutenance de", adj = 0, cex = 0.95, font = 2)
      text(0.12, 0.505, paste("Mémoire de MASTER de", master), adj = 0, cex = 0.95, font = 2)
      text(0.12, 0.465, paste("Option :", option), adj = 0, cex = 0.95, font = 2)

      text(0.12, 0.38, "THEME :", adj = 0, cex = 1.0, font = 2)
      theme_lines <- strwrap(theme, width = 75)
      y_theme <- 0.345
      for (ligne in theme_lines) {
        text(0.12, y_theme, ligne, adj = 0, cex = 0.88)
        y_theme <- y_theme - 0.035
      }

      y_infos <- y_theme - 0.055
      text(0.12, y_infos, paste("LIEU :", lieu), adj = 0, cex = 0.95, font = 2)
      text(0.12, y_infos - 0.055, paste("DATE :", date_soutenance), adj = 0, cex = 0.95, font = 2)
      text(0.12, y_infos - 0.11, paste("AUTEUR(E) :", auteur), adj = 0, cex = 0.95, font = 2)
      box()
    }
  )

  observeEvent(input$importer_excel, {
    req(input$import_excel_file)
    imported <- tryCatch(as.data.frame(readxl::read_excel(input$import_excel_file$datapath), check.names = FALSE), error = function(e) NULL)
    if (is.null(imported)) { showNotification("Lecture impossible. Vérifiez le fichier Excel.", type = "error"); return() }
    # Conversion des intitulés historiques vers les colonnes du tableau récapitulatif.
    noms <- names(imported)
    names(imported) <- trimws(noms)
    historique_excel(imported)
    ajouter_activite("Importation d'un fichier Excel historique.")
    showNotification(paste(nrow(imported), "ligne(s) importée(s). Vérifiez le tableau récapitulatif."), type = "message", duration = 7)
  })

  output$telecharger_excel_recap <- downloadHandler(
    filename = function() paste0("SGRDS_recapitulatif_", Sys.Date(), ".xlsx"),
    content = function(file) writexl::write_xlsx(tableau_recapitulatif(), file)
  )
  output$telecharger_csv_recap <- downloadHandler(
    filename = function() paste0("SGRDS_recapitulatif_", Sys.Date(), ".csv"),
    content = function(file) utils::write.csv(tableau_recapitulatif(), file, row.names = FALSE, fileEncoding = "UTF-8")
  )

  observeEvent(input$vider_recapitulatif, {
    showModal(modalDialog(title = "Confirmer la suppression", "Voulez-vous vraiment vider les données importées du tableau récapitulatif ? Les données des autres modules ne seront pas supprimées.", footer = tagList(modalButton("Annuler"), actionButton("confirmer_vider_recap", "Confirmer la suppression", class = "btn-danger")), easyClose = FALSE))
  })
  observeEvent(input$confirmer_vider_recap, { historique_excel(data.frame()); removeModal(); showNotification("Les lignes importées du tableau récapitulatif ont été supprimées.", type = "warning") })

  # Edition/suppression par ligne dans les tableaux de chaque écran.
  observeEvent(input$sgrds_row_action, {
    a <- input$sgrds_row_action; tbl <- a$table; idx <- as.integer(a$row)
    source <- switch(tbl, candidats = candidats_data(), notes = notes_data(), soutenances = soutenances_data(), resultats = resultats_data(), recapitulatif = tableau_recapitulatif(), NULL)
    req(!is.null(source), idx >= 1, idx <= nrow(source))
    if (a$action == "delete") {
      showModal(modalDialog(title = "Confirmer la suppression", paste("Supprimer la ligne", idx, "du tableau", tbl, "?"), footer = tagList(modalButton("Annuler"), actionButton("confirmer_suppression_ligne", "Supprimer", class = "btn-danger")), easyClose = FALSE))
      table_en_edition(tbl); ligne_en_edition(idx)
    } else {
      table_en_edition(tbl); ligne_en_edition(idx)
      showModal(modalDialog(title = "Modifier une ligne", p("Pour préserver les types de données, cette première version permet la modification des champs texte."),
        lapply(names(source), function(nm) if (is.character(source[[nm]]) || is.factor(source[[nm]])) textInput(paste0("edit_", make.names(nm)), nm, value = as.character(source[[nm]][idx])) else NULL),
        footer = tagList(modalButton("Annuler"), actionButton("confirmer_modification", "Enregistrer les modifications", class = "btn-primary")), size = "l", easyClose = FALSE))
    }
  })
  observeEvent(input$confirmer_suppression_ligne, {
    tbl <- table_en_edition(); idx <- ligne_en_edition()
    if (identical(tbl, "candidats")) { d <- candidats_data(); candidats_data(d[-idx, , drop = FALSE]) }
    if (identical(tbl, "notes")) { d <- notes_data(); notes_data(d[-idx, , drop = FALSE]) }
    if (identical(tbl, "soutenances")) { d <- soutenances_data(); soutenances_data(d[-idx, , drop = FALSE]) }
    if (identical(tbl, "resultats")) { d <- resultats_data(); resultats_data(d[-idx, , drop = FALSE]) }
    if (identical(tbl, "recapitulatif")) { d <- historique_excel(); if (idx > nrow(d)) idx <- idx - nrow(tableau_recapitulatif()) + nrow(d); if (idx >= 1 && idx <= nrow(d)) historique_excel(d[-idx, , drop = FALSE]) }
    removeModal(); showNotification("Ligne supprimée.", type = "warning")
  })
  observeEvent(input$confirmer_modification, {
    tbl <- table_en_edition(); idx <- ligne_en_edition()
    d <- switch(tbl, candidats = candidats_data(), notes = notes_data(), soutenances = soutenances_data(), resultats = resultats_data(), recapitulatif = historique_excel())
    if (!is.null(d) && nrow(d) >= idx) {
      for (nm in names(d)) { id <- paste0("edit_", make.names(nm)); val <- input[[id]]; if (!is.null(val) && is.character(d[[nm]])) d[[nm]][idx] <- val }
      if (tbl == "candidats") candidats_data(d) else if (tbl == "notes") notes_data(d) else if (tbl == "soutenances") soutenances_data(d) else if (tbl == "resultats") resultats_data(d) else historique_excel(d)
    }
    removeModal(); showNotification("Modifications enregistrées dans la session.", type = "message")
  })

  observeEvent(input$export_excel, { showNotification("Utilisez l'onglet Exporter vers Excel pour télécharger le tableau récapitulatif.", type = "message") })
  observeEvent(input$export_csv, { showNotification("Utilisez l'onglet Exporter vers Excel pour télécharger le tableau récapitulatif au format CSV.", type = "message") })
}

# ---------------------------
# LANCEMENT DE L'APPLICATION
# ---------------------------

shinyApp(ui = ui, server = server)
