#set document(title: "Eksempel på Simulinkmodell og MATLAB script", author: "Ole K. Helgedagsrud")
#set page(paper: "a4", numbering: "1")
#set text(font: "New Computer Modern", size: 11pt)
#set heading(numbering: "1.")

#align(center)[
  #text(size: 20pt, weight: "bold")[Eksempel på Simulink model og MATLAB script]
  
  #v(1em)
  
  Ole K. Helgedagsrud
  
  #datetime.today().display()
]

#v(2em)

= Introduksjon

Vedlagt er en `Simulink`modell og et `MATLAB` script som simulerer definerer variablene brukt i modellen. I tilleg kan scriptet kjøre modellen uten å åpne `Simulink`, samt plotte resultater. Dette dokumentet gir en kort oppsummering av modellen og scriptet.

= Simulinkmodell

`Simulink`modellen er basert på @fig:reguleringssystem ifra forelesningsnotatene.

#figure(
  image("figs/Reguleringssystem.png", width: 80%, height: auto),
  caption: [
    "Symbolene som inngår i et enkelt reguleringssystem med tilbakekobling", hentet fra #cite(<Sætre2024>, supplement: [s.10])
  ]
) <fig:reguleringssystem>

Slik dette er implementert i Simulink kan være litt overveldende, men vi skal ta for oss del for del. Selve modellen vises i @fig:simulinkmodell, og @fig:Inspisere_signaler og @fig:To_Workspace viser hvordan man kan inspisere signalene i modellen, samt lagre data.


== Selve modellen
Selve modellen er helt lik @fig:reguleringssystem, og hoveddelene er (1) regulatoren, (2) prosessen, og (3) målinger. I tillegg blir de fleste signalene merkelappet med gule Goto-blokker, slik at man lett kan inpisere eller lagre de. Goto- og From-blokker omtales i @sec:goto_from. I modellen generelt grukes det kun variabler, noe som er en fordel når man skal teste forskjellige verdier av parametrene.

Referansen til modellen kommer fra en `step`-blokk. Det er kommentert ut en `From Workspace`-blokk, `r`, som er et tidsvarierende signal. Dersom dere ønsker å bruke denne må dere fjerne kommentartegnet i `MATLAB` scriptet.

Videre trekkes signalet `y` fra `r` og avviket sendes til regulatoren. Pådraget går til modellen, og signalet `x` fra modellen sendes til målingensinstrumentet. 

Underveis legges det til forstyrrelse `v` og målestøy `w`. Disse er hardkodet i modellen til å være sinusformede signaler.

#figure(
  image("figs/Simulinkmodell.png", width: 80%, height: auto),
  caption: [
    "Symbolene som inngår i et enkelt reguleringssystem med tilbakekobling", hentet fra #cite(<Sætre2024>, supplement: [s.10])
  ]
) <fig:simulinkmodell>


== Inspisere signaler
Det kan være nyttig å inspisere signalene direkte i `Simulink` og da kan det være greit å bruke en `Scope`-blokk. Enten kan man gruke `Goto`- og `From`-blokker, eller man kan koble signalet rett inn i `Scope`-blokken. I modellen dere har fått utdelt gjøres dette med `Goto`- og `From`-blokker: @fig:Inspisere_signaler.


#figure(
  image("figs/Inspisere_signaler.png", width: 60%, height: auto),
  caption: [
    Inspisere signaler ved å bruke et Scope
  ]
) <fig:Inspisere_signaler>


== Lagre data
For å lett kunne analysere dataene, er det nyttig å lagre dem til `Workspace`. På den måten kan man bruke `MATLAB` til å prosessere dataene og generere figurer. I modellen dere har fått utdelt gjøres dette med `To Workspace`-blokker: @fig:To_Workspace.

#figure(
  image("figs/To_Workspace.png", width: 60%, height: auto),
  caption: [
    Lagring av data til Workspace
  ]
) <fig:To_Workspace>


== Notater om Simulinkmodellen

=== Bruk av farger
Simulinkmodellen bruker farger for å skille mellom ulike deler av modellen. #emph(text(blue)[Blå])) farge brukes for innganger og #emph(text(green)[grønn])) for utganger. I tillegg har integratorer fått fargen #emph(text(fuchsia)[rosa])), og variabler fått fargen #emph(text(orange)[oransje])). Goto/From-blokker er #emph(text(yellow)[gule])) og parametre som er hardkodet i modellen får fargen #emph(text(gray)[grå])).

=== Goto og From-blokker <sec:goto_from>
Systemet bruker `Goto` og `From`-blokker, @fig:Goto_From. Dette kan tenkes på som tunneller eller portaler. Man kan sende et signal inn i en `Goto`-blokk, og dette signalet kan senere hentes ut i en `From`-blokk, uten at det trekkes en strek imellom. Dette kan være nyttig for store modeller, hvor det fort kan oppstå signalspaghetti.

#figure(
  image("figs/Goto_From.png", width: 50%, height: auto),
  caption: [
    Goto og From-blokker
  ]
) <fig:Goto_From>

=== Initialisering av integratorer
Husk at det kan være nyttig å initialisere integratorer slik at tilstandene starter i et fornuftig punkt. Initialverdi for en integrator settes ved å høyreklikke: @fig:Initialisering_av_integratorer.

#figure(
  image("figs/Initialisering_av_integratorer.png", width: 80%, height: auto),
  caption: [
    Initialisering av integratorer
  ]
) <fig:Initialisering_av_integratorer>


= MATLAB script
Scriptet er delt inn i flere deler, som forhåpentligvis er ganske selvforklarende. Kort oppsummert gjør scriptet følgende:
1. Fjerner alle variabler fra `Workspace`, renser kommandovinduet og lukker alle figurer.
2. Setter variabler
4. Kjører simuleringen
5. Plotter resultater

== Sette variabler
Parametre settes under "Load parameters". Her settes variablene `a`og `b`, som brukes i modellen, og `K_p`, som er regulatorparameteren.

I scriptet er det 1 inngang, `U.r`, denne tildeles også en struktur `U`. For å vise at det er en inngang og ikke en konstakt, slik som parametrene i `P`. Det finnes flere måter å definere et signal på, og å bruke en `timeseries` er en av dem.

== Kjøre simuleringen
Her settes en del instillinger for simuleringen, som solver, samplingstid, toleranser, osv. Dette er ikke så viktig å sette seg inn i, men det kan være nyttig å endre på `t_end`, som er lengden på simuleringen.

== Plotte resultater
Resultatene plottes i to figurer, @fig:Sim_plot. Her brukes `subplot` til å plassere flere plott i samme figur, igjen er dette kun ett eksempel på hvordan man kan gjøre det.


#figure(
  grid(
    columns: 2,
    image("figs/Sim_plot1.png", width: 90%, height: auto),
    image("figs/Sim_plot2.png", width: 90%, height: auto),
  ),
  caption: [
    Regulatorytelse og forstyrrelse og målestøy
  ]
) <fig:Sim_plot>


#bibliography("references.bib", style: "ieee")