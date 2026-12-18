# Tests verständlich erklärt

Diese Seite erklärt ohne Fachwissen, was in diesem Projekt gemessen wurde und wie
man die Zahlen liest. Zurück zur Übersicht: [README](../README.md).

## Grundbegriffe: Gewichte, Bits, Quantisierung

Ein Sprachmodell besteht aus sehr vielen Zahlen, den **Gewichten** (auch
**Parameter**). Qwen 3.8 27B hat rund 27 Milliarden davon. Beim Antworten
multipliziert das Modell immer wieder Eingaben mit diesen Gewichten.

Wie viel Speicher ein Modell braucht, hängt davon ab, **wie genau jede Zahl
gespeichert wird**:

| Speicherform | Bits pro Gewicht | Qwen 3.8 27B braucht ca. |
|---|---|---|
| Original (BF16) | 16 | 54 GB |
| 4-Bit-Quantisierung | ~4,5 | 16–18 GB |
| 2-Bit-Quantisierung (IQ2_XXS) | ~2 | 9 GB |
| Ternär (Loyal, Bonsai) | ~1,6–1,7 | 6–8 GB |

**Quantisierung** heißt: Die Zahlen werden gröber gespeichert, damit das Modell
in weniger Speicher passt – wie ein Foto mit weniger Farben. Je gröber, desto
eher leidet die Qualität.

Meine Grafikkarte (RTX 4070) hat 12 GB Speicher (**VRAM**). Das Original passt
also nicht, die stark verkleinerten Varianten schon.

## Binär und ternär

- **Binär** = zwei mögliche Werte, z. B. 0 und 1 (wie ein Lichtschalter: aus/an).
  Ein Bit speichert genau so einen Wert.
- **Ternär** = drei mögliche Werte. Bei Loyal und Bonsai ist jedes Gewicht nur
  noch **−1, 0 oder +1** (wie ein Regler: links / Mitte / rechts). Dazu kommt pro
  Gruppe von Gewichten ein gemeinsamer Skalierungsfaktor.

Drei Werte brauchen rechnerisch log₂(3) ≈ **1,58 Bit**; mit den Faktoren und
der Verpackung landet man bei ~1,7 Bit pro Gewicht.

Der wichtige Unterschied zur normalen Quantisierung:

- **Normale Quantisierung** (z. B. IQ2_XXS) rundet ein fertig trainiertes Modell
  nachträglich grob – das Modell „weiß“ nichts davon.
- **Ternäre Modelle** werden **auf diese drei Werte trainiert bzw. nachtrainiert**.
  Das Modell lernt, mit der groben Darstellung umzugehen.

Genau diesen Unterschied prüft das Projekt: Ist ternäres Training besser als
grobes Runden bei gleichem Speicher?

Weitere Begriffe:
- **bpw** – Bits pro Gewicht (bits per weight)
- **GGUF** – Dateiformat, in dem die Modelle für llama.cpp gespeichert sind
- **Token** – Wortstück; ein Wort sind meist 1–3 Tokens
- **Rotation (Hadamard)** – Gewichte werden vor dem Verkleinern „gedreht“, damit
  einzelne Ausreißer-Werte verteilt werden. Loyal und Bonsai nutzen das.

## Stufe 0 und 1: Läuft es, und wie schnell?

**Smoke-Test:** Modell starten, eine Frage im Browser stellen. Kommt sinnvoller
Text heraus, rechnet das Modell richtig.

**Speed-Test** (Werkzeug `llama-bench`, jede Messung 5-mal):
- **pp512** – wie schnell das Modell einen Text mit 512 Tokens *einliest*
  (den Prompt). Wichtig bei langen Eingaben.
- **tg128** – wie schnell es 128 neue Tokens *schreibt*. Das ist das Tempo, das
  man beim Chatten spürt.

Angegeben in **Tokens pro Sekunde (t/s)** – mehr ist besser.

Zusätzlich die **Bandbreitennutzung**: Beim Schreiben muss die Grafikkarte für
jedes Token praktisch alle Gewichte aus dem Speicher lesen. Die RTX 4070 schafft
~504 GB/s. Ein Modell, das davon nur 46 % nutzt (Loyal), verschenkt Tempo – meist
weil das Entpacken der Gewichte Rechenzeit kostet.

## Stufe 2: Perplexity

Das Modell bekommt einen langen Wikipedia-Text und muss **Wort für Wort
vorhersagen**, was als Nächstes kommt. Die **Perplexity** sagt, wie „überrascht“
es im Schnitt ist.

- Perplexity 8 heißt grob: Das Modell schwankt im Mittel zwischen ~8 gleich
  wahrscheinlichen Kandidaten. **Kleiner ist besser.**
- Es misst allgemeines Sprachgefühl auf normalem Text – **nicht**, ob das Modell
  Aufgaben gut löst.

In diesem Projekt zeigt sich genau das: Die **beste** Perplexity hat Qwen IQ2_XXS
(8,72), das bei Aufgaben am **schwächsten** ist. Die **schlechteste** hat
Bonsai 2.5 (12,23), das bei Aufgaben gleichauf mit dem Original liegt.
Modelle, die auf Chat- und Agentenaufgaben nachtrainiert sind, „sprechen“ eben
weniger wie Wikipedia.

## Stufe 3: IFEval – Anweisungen befolgen

**IFEval** (Instruction Following Evaluation, von Google) besteht aus 541
Aufgaben mit **überprüfbaren Regeln**. Ein Beispiel im Stil von IFEval:

> Schreibe eine kurze Produktbeschreibung für eine Kaffeemühle.
> Verwende genau 3 Absätze, trenne sie mit `***` und benutze kein einziges Komma.

Ein Programm prüft automatisch: 3 Absätze? Trenner korrekt? Kein Komma?
Kein Mensch und keine KI bewertet – das macht den Test objektiv.

**Vier Wertungen:**
- **prompt strict** – *alle* Regeln einer Aufgabe exakt erfüllt (Hauptzahl)
- **prompt loose** – etwas toleranter (ignoriert z. B. Markdown-Sternchen)
- **inst strict / loose** – Anteil der einzelnen erfüllten Regeln

**So wurde getestet:**
- **200 der 541 Aufgaben**, zufällig, aber fest ausgewählt (Seed 1234) – alle
  Modelle bekommen exakt dieselben 200 Aufgaben.
- **Lauf A:** alle Modelle mit denselben Einstellungen → faire Bedingungen.
- **Lauf B:** jedes Modell mit den Einstellungen seines Herstellers → Bestform.
- **Referenz:** das Originalmodell (54 GB) über den Cloud-Dienst OpenRouter,
  mit denselben Aufgaben und demselben Prüfprogramm.
- **Leere Antworten:** Die Modelle „denken“ erst nach, bevor sie antworten.
  Kommt nach 16.384 Tokens noch keine Antwort, hat sich das Modell festgedacht –
  das zählt als falsch.

## Gegenprobe: Ist der Vergleich fair?

Loyal läuft nur mit einer **veränderten Version** von llama.cpp (einem „Patch“).
Alle anderen Modelle laufen auf der **unveränderten** Version. Wäre der Patch
unfair, würden die Vergleiche hinken.

Prüfung in zwei Schritten:
1. **Gemessen:** Bonsai auf *beiden* Versionen laufen lassen. Ergebnis:
   Perplexity **bitgenau gleich** (9,2484), Tempo innerhalb der Messschwankung.
2. **Nachgelesen:** Der Code des Patches greift nur für Loyals Datenformat
   (`TQ1_0`). Details: [patch_review.md](patch_review.md).

## Statistik: Was heißt „± 2,1“?

Bei 200 Aufgaben hängt das Ergebnis auch ein bisschen vom Zufall ab: Mit 200
*anderen* Aufgaben käme vielleicht 89 % statt 90,5 % heraus.

Das **± (Standardfehler)** gibt an, wie stark der Wert dadurch schwanken kann.
Bei 90,5 % ± 2,1 liegt der „wahre“ Wert sehr wahrscheinlich irgendwo zwischen
etwa 86 % und 95 % (± 2 Standardfehler).

Daraus folgt: **Zwei Modelle mit 87,5 % und 90,5 % sind nicht automatisch
verschieden.** Ob ein Unterschied echt ist, prüft der McNemar-Test.

## Der McNemar-Test – die Idee

Beide Modelle haben **dieselben 200 Aufgaben** gelöst. Für jede Aufgabe gibt es
vier Möglichkeiten:

| | Modell B richtig | Modell B falsch |
|---|---|---|
| **Modell A richtig** | beide richtig | **nur A richtig** |
| **Modell A falsch** | **nur B richtig** | beide falsch |

**„Beide richtig“ und „beide falsch“ verraten nichts** darüber, welches Modell
besser ist. Entscheidend sind nur die Aufgaben, bei denen sich die Modelle
**unterscheiden**.

Wären beide gleich gut, müssten sich diese Fälle **ungefähr 50 : 50** aufteilen –
wie beim Münzwurf. Der Test fragt also:

> Wie wahrscheinlich ist so eine ungleiche Aufteilung, wenn beide eigentlich
> gleich gut sind?

Diese Wahrscheinlichkeit ist der **p-Wert**. Ist er **kleiner als 0,05** (5 %),
gilt der Unterschied als **statistisch belastbar**.

## McNemar – Beispiel 1: Loyal gegen Original

| | Original richtig | Original falsch |
|---|---|---|
| **Loyal richtig** | 169 | **6** |
| **Loyal falsch** | **12** | 13 |

Loyal löst 175 Aufgaben (169 + 6), das Original 181 (169 + 12).

Es gibt **18 Aufgaben, bei denen sie sich unterscheiden**: 6-mal gewinnt Loyal,
12-mal das Original.

**Münzwurf-Vergleich:** Wirf eine faire Münze 18-mal. Wie oft bekommst du
6 oder weniger „Kopf“ (oder 6 oder weniger „Zahl“)? Das passiert in **24 %**
aller Versuche – also ziemlich oft.

→ **p = 0,24.** Das Ergebnis 6 : 12 kann gut Zufall sein.
→ **Nicht belastbar:** Wir können nicht sagen, dass Loyal schlechter ist –
aber auch nicht, dass es besser ist, wie der Hersteller angibt.

## McNemar – Beispiel 2: Bonsai 2 gegen Qwen IQ2_XXS

| | IQ2_XXS richtig | IQ2_XXS falsch |
|---|---|---|
| **Bonsai 2 richtig** | 142 | **39** |
| **Bonsai 2 falsch** | **8** | 11 |

Hier gibt es **47 Aufgaben mit Unterschied**: 39-mal gewinnt Bonsai, nur 8-mal
IQ2_XXS.

**Münzwurf-Vergleich:** 47 Würfe mit nur 8-mal „Kopf“ – das passiert bei einer
fairen Münze in **weniger als 0,01 %** der Fälle (seltener als 1 von 10.000).

→ **p < 0,0001.** So einseitig ist das kein Zufall.
→ **Belastbar:** Bonsai (ternär) ist wirklich besser als die normale
2-Bit-Quantisierung.

**Merksatz:** Nicht der Prozent-Abstand allein zählt, sondern wie **viele**
Aufgaben unterschiedlich ausgehen und wie **einseitig** sie verteilt sind.

## Warum nicht einfach Prozente vergleichen?

Weil der McNemar-Test **gepaart** ist: Er vergleicht die Modelle Aufgabe für
Aufgabe. Schwierige Aufgaben, an denen *beide* scheitern, und leichte, die
*beide* lösen, fallen heraus. Übrig bleibt der echte Unterschied.

Das macht den Test **schärfer** als zwei Prozentwerte mit ihrem ± nebeneinander.

**Wie viele Aufgaben bräuchte man für Loyal gegen Original?** Bliebe das
Verhältnis 1 : 2, wären es bei allen 541 Aufgaben etwa 16 : 32 Unterschiede –
dann läge p bei ~0,03 und der Unterschied wäre belastbar. Mit 200 Aufgaben
reicht es dafür nicht.

## Stufe 4: BFCL (noch offen)

**BFCL** (Berkeley Function Calling Leaderboard) prüft, ob ein Modell
**Werkzeuge richtig aufruft** – z. B. aus „Wie ist das Wetter in Rosenheim?“
den Aufruf `get_weather(city="Rosenheim")` erzeugt, mit korrekten Parametern.

Das ist wichtig für KI-Agenten, die selbstständig Programme bedienen – und genau
damit wirbt Loyal am stärksten. Dieser Test folgt als Nächstes.

Weitere Details: [Benchmark-Plan](benchmark_plan.md) ·
[Setup-Log](setup_log.md) · [IFEval-Zwischenstand](zwischenstand_ifeval.md)
