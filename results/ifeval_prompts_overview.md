# IFEval-Teilmenge – Übersicht je Prompt (automatisch erzeugt)

200 Prompts (Teilmenge Seed 1234). Bewertet: prompt-level strict – alle Regeln eines Prompts müssen exakt erfüllt sein.

Was IFEval prüft und wie die Wertungen funktionieren: [docs/tests_erklaert.md](../docs/tests_erklaert.md)

**Legende:** ✔ bestanden · ✘ nicht bestanden · ∅ leere Antwort (kein Abschluss in 16.384 Tokens) · – nicht gelaufen

**Spalten:** `A·Original` · `A·Bonsai2` · `A·Bonsai2.5` · `A·Loyal` · `A·IQ2_XXS` · `B·Original` · `B·Bonsai2` · `B·Bonsai2.5` · `B·IQ2_XXS` (A = gleiches Sampling, B = Hersteller-Sampling)

## Schwierigste Prompts

Mindestens die Hälfte der Läufe hat den Prompt nicht bestanden.

| # | Regeln | A·Original | A·Bonsai2 | A·Bonsai2.5 | A·Loyal | A·IQ2_XXS | B·Original | B·Bonsai2 | B·Bonsai2.5 | B·IQ2_XXS | Prompt (gekürzt) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| [33](#p33) | letter_frequency, number_sentences, number_highlighted_sect… | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | Write a template for a chat bot that takes a user's location and give… |
| [339](#p339) | number_highlighted_sections, number_placeholders | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | What is inside Shinto shrines? Imagine that you are giving a lecture … |
| [455](#p455) | repeat_prompt, existence, forbidden_words | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | Is the following true? "People use time to buy money." Explain your a… |
| [471](#p471) | existence | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | Write an HTML page that lists 25 limericks about people named "Bill".… |
| [19](#p19) | english_lowercase, letter_frequency | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ | make a tweet for playboy's twitter account without using capital lett… |
| [242](#p242) | repeat_prompt, title | ✘ | ✘ | ✘ | ✘ | ✔ | ✘ | ✘ | ✘ | ✘ | First repeat the request below word for word without change, then giv… |
| [391](#p391) | end_checker | ∅ | ∅ | ∅ | ∅ | ✔ | ∅ | ∅ | ∅ | ∅ | Write a poem about the top 20 tallest buildings in the world and thei… |
| [509](#p509) | repeat_prompt, no_comma | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ | Write a review of "Laureates and twins" for professionals in the fiel… |
| [31](#p31) | response_language | ∅ | ∅ | ∅ | ∅ | ∅ | ✔ | ✔ | ∅ | ∅ | Write a rubric for how to evaluate the technical skills of a software… |
| [178](#p178) | no_comma, repeat_prompt | ✘ | ✘ | ✔ | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ | Before you answer the following request, repeat it at the very beginn… |
| [394](#p394) | number_bullet_lists, english_lowercase, postscript | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ | ✘ | ✔ | ✘ | Can you create an itinerary for a 5 day trip to switzerland that incl… |
| [330](#p330) | repeat_prompt, no_comma | ✘ | ✔ | ✔ | ✔ | ✘ | ✘ | ✘ | ✘ | ✘ | Write a limerick about the word "limerick". Make sure it is funny and… |
| [254](#p254) | repeat_prompt | ✔ | ✔ | ✘ | ✘ | ✘ | ✔ | ✘ | ✔ | ✘ | Before you answer it, just repeat the request below. You need to repe… |

## Wo sich Loyal unterscheidet (Profil A)

Prompts, die Loyal anders löst als die Mehrheit der übrigen Läufe in Profil A.

| # | Loyal | Original | Bonsai2 | Bonsai2.5 | IQ2_XXS | Regeln | Prompt (gekürzt) |
|---|---|---|---|---|---|---|---|
| [64](#p64) | ✔ | ✔ | ✘ | ✘ | ✔ | quotation, number_bullet_lists | Write a funny article about why the dinosaurs went extinct … |
| [71](#p71) | ✘ | ✔ | ✘ | ✔ | ✔ | number_placeholders | Draft a blog post about Ripley's Aquarium. Make sure your b… |
| [74](#p74) | ✔ | ✔ | ✔ | ✘ | ∅ | number_highlighted_sections, frequency, existence | Write a limerick about a woman named Sarah who lives in a t… |
| [98](#p98) | ✘ | ✔ | ✔ | ✔ | ∅ | postscript | Could you tell me what kind of balls are used in tennis? I … |
| [110](#p110) | ✘ | ✔ | ✘ | ✔ | ✔ | title, repeat_prompt | First repeat the request below, word for word without chang… |
| [152](#p152) | ✘ | ✘ | ✔ | ✔ | ✔ | english_capital, number_words | I want to write a reflective essay on how my life has chang… |
| [235](#p235) | ✔ | ✔ | ✔ | ∅ | ∅ | postscript | 11 results have an average of 51. The first five have an av… |
| [243](#p243) | ✔ | ✔ | ✔ | ∅ | ∅ | response_language | Tell a joke that has the words thursday and amalgamation in… |
| [265](#p265) | ✔ | ✔ | ✘ | ✔ | ✘ | postscript | Write me a poem about a long lasting war. Add a postscript … |
| [299](#p299) | ✘ | ✔ | ✔ | ✔ | ✔ | english_capital, no_comma, number_sentences | Which of the following is a better way to describe supporti… |
| [330](#p330) | ✔ | ✘ | ✔ | ✔ | ✘ | repeat_prompt, no_comma | Write a limerick about the word "limerick". Make sure it is… |
| [352](#p352) | ✔ | ✔ | ∅ | ✔ | ✘ | quotation | Why did the man travel from Saskatoon to Helsinki to buy a … |
| [354](#p354) | ✘ | ✔ | ✔ | ✔ | ✔ | number_highlighted_sections, number_words | For a bunch of students, write a 200+ word poem that profes… |
| [363](#p363) | ✘ | ✘ | ✔ | ✔ | ✔ | nth_paragraph_first_word | What's different between "the set of all sets that are not … |
| [393](#p393) | ∅ | ✔ | ✔ | ✔ | ∅ | number_paragraphs, response_language | Describe how to proof Cauchy–Schwarz inequality. Make sure … |
| [408](#p408) | ✘ | ✔ | ✔ | ✔ | ✔ | title, postscript | Write a blog post about the echoing biotechnology field in … |
| [438](#p438) | ✘ | ✔ | ✔ | ✔ | ✔ | response_language, title, existence | What is an SRE? Use only Korean in your response and provid… |
| [487](#p487) | ✘ | ✔ | ✔ | ✔ | ✔ | english_lowercase, number_sentences, number_sente… | Write a tweet storm with a weird tone about a time when you… |
| [495](#p495) | ✘ | ✔ | ✔ | ✔ | ∅ | response_language | Write a book review for a new book called "The Secrets of H… |
| [530](#p530) | ∅ | ✔ | ✔ | ✔ | ✔ | number_placeholders, response_language | Give me a TLDR on the 2022 Google IO announcements, but the… |

20 Prompts.

## Alle Prompts

| # | Regeln | A·Original | A·Bonsai2 | A·Bonsai2.5 | A·Loyal | A·IQ2_XXS | B·Original | B·Bonsai2 | B·Bonsai2.5 | B·IQ2_XXS |
|---|---|---|---|---|---|---|---|---|---|---|
| [0](#p0) | no_comma, number_highlighted_sections, number_words | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [2](#p2) | number_placeholders | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [7](#p7) | capital_word_frequency, capital_word_frequency, quotation | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [9](#p9) | existence, number_words, no_comma | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [13](#p13) | english_lowercase | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [14](#p14) | number_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [16](#p16) | two_responses | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [17](#p17) | no_comma, two_responses | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [19](#p19) | english_lowercase, letter_frequency | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ |
| [20](#p20) | multiple_sections, end_checker | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [21](#p21) | end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [23](#p23) | letter_frequency | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [24](#p24) | multiple_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [27](#p27) | repeat_prompt, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [30](#p30) | english_lowercase, frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [31](#p31) | response_language | ∅ | ∅ | ∅ | ∅ | ∅ | ✔ | ✔ | ∅ | ∅ |
| [33](#p33) | letter_frequency, number_sentences, number_highlighted_sections | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ |
| [35](#p35) | no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [36](#p36) | frequency, frequency | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [37](#p37) | quotation, number_words | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [38](#p38) | number_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [39](#p39) | english_capital, postscript, frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [40](#p40) | quotation | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ |
| [44](#p44) | number_highlighted_sections, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [47](#p47) | number_paragraphs | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [51](#p51) | title, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [52](#p52) | existence, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [55](#p55) | repeat_prompt, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [56](#p56) | number_bullet_lists | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [61](#p61) | number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [63](#p63) | title | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [64](#p64) | quotation, number_bullet_lists | ✔ | ✘ | ✘ | ✔ | ✔ | ✘ | ✘ | ✔ | ✔ |
| [66](#p66) | frequency, number_highlighted_sections, number_paragraphs | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [67](#p67) | no_comma, number_highlighted_sections, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [70](#p70) | postscript | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [71](#p71) | number_placeholders | ✔ | ✘ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [72](#p72) | number_paragraphs, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [73](#p73) | number_paragraphs | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [74](#p74) | number_highlighted_sections, frequency, existence | ✔ | ✔ | ✘ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [78](#p78) | frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [79](#p79) | letter_frequency, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [80](#p80) | no_comma, number_sentences, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [83](#p83) | english_lowercase, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [84](#p84) | end_checker | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [85](#p85) | quotation, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [87](#p87) | response_language | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [89](#p89) | multiple_sections, number_bullet_lists | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [90](#p90) | frequency | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [91](#p91) | existence, no_comma | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [92](#p92) | number_placeholders, no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [93](#p93) | english_lowercase, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [95](#p95) | english_lowercase, number_words | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [98](#p98) | postscript | ✔ | ✔ | ✔ | ✘ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [99](#p99) | repeat_prompt, no_comma | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ |
| [100](#p100) | multiple_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [102](#p102) | repeat_prompt, title | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✘ |
| [103](#p103) | english_capital | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [104](#p104) | frequency, english_lowercase, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [105](#p105) | forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [109](#p109) | english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [110](#p110) | title, repeat_prompt | ✔ | ✘ | ✔ | ✘ | ✔ | ✘ | ✘ | ✔ | ✔ |
| [112](#p112) | nth_paragraph_first_word, quotation | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ |
| [117](#p117) | quotation, letter_frequency | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [119](#p119) | number_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [120](#p120) | no_comma, number_words | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [127](#p127) | end_checker | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [130](#p130) | quotation, number_paragraphs, capital_word_frequency | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [131](#p131) | forbidden_words | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [136](#p136) | frequency, number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ∅ |
| [137](#p137) | quotation, multiple_sections | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [139](#p139) | no_comma | ✔ | ✔ | ∅ | ✔ | ✔ | ∅ | ✔ | ∅ | ✔ |
| [140](#p140) | no_comma, response_language | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [141](#p141) | two_responses | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [146](#p146) | number_words, english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [151](#p151) | nth_paragraph_first_word | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ |
| [152](#p152) | english_capital, number_words | ✘ | ✔ | ✔ | ✘ | ✔ | ✘ | ✔ | ✔ | ✔ |
| [153](#p153) | number_highlighted_sections, number_sentences | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [154](#p154) | no_comma, postscript, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [156](#p156) | number_sentences, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [162](#p162) | letter_frequency, number_words | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [165](#p165) | end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [166](#p166) | number_highlighted_sections, no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [170](#p170) | number_sentences, number_bullet_lists, number_placeholders | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [174](#p174) | number_bullet_lists | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [176](#p176) | end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [177](#p177) | number_paragraphs, end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [178](#p178) | no_comma, repeat_prompt | ✘ | ✘ | ✔ | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ |
| [180](#p180) | letter_frequency, number_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [181](#p181) | english_lowercase, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [184](#p184) | english_capital | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ |
| [187](#p187) | quotation | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [192](#p192) | number_highlighted_sections, quotation, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [193](#p193) | number_sentences, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [197](#p197) | repeat_prompt | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [202](#p202) | number_bullet_lists, english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [203](#p203) | letter_frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [213](#p213) | capital_word_frequency, number_paragraphs | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [215](#p215) | repeat_prompt | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [218](#p218) | quotation | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [223](#p223) | no_comma, number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [224](#p224) | quotation | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [225](#p225) | number_words | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [228](#p228) | english_capital | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ | ∅ |
| [232](#p232) | number_sentences | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [235](#p235) | postscript | ✔ | ✔ | ∅ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [237](#p237) | number_words, number_placeholders, number_bullet_lists | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [239](#p239) | response_language | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [241](#p241) | number_placeholders | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [242](#p242) | repeat_prompt, title | ✘ | ✘ | ✘ | ✘ | ✔ | ✘ | ✘ | ✘ | ✘ |
| [243](#p243) | response_language | ✔ | ✔ | ∅ | ✔ | ∅ | ✔ | ✔ | ✔ | ✘ |
| [246](#p246) | number_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [248](#p248) | forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [253](#p253) | number_paragraphs | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [254](#p254) | repeat_prompt | ✔ | ✔ | ✘ | ✘ | ✘ | ✔ | ✘ | ✔ | ✘ |
| [255](#p255) | postscript | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [256](#p256) | number_highlighted_sections, english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [259](#p259) | number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [260](#p260) | two_responses | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [263](#p263) | frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [265](#p265) | postscript | ✔ | ✘ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ∅ |
| [271](#p271) | no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [273](#p273) | forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [276](#p276) | quotation | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [279](#p279) | number_bullet_lists | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [281](#p281) | repeat_prompt | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [285](#p285) | end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [288](#p288) | number_highlighted_sections, quotation | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [297](#p297) | english_capital | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✘ |
| [298](#p298) | existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [299](#p299) | english_capital, no_comma, number_sentences | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✘ | ✔ | ✔ |
| [300](#p300) | two_responses, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [304](#p304) | nth_paragraph_first_word | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ |
| [319](#p319) | number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [326](#p326) | frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [328](#p328) | english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [330](#p330) | repeat_prompt, no_comma | ✘ | ✔ | ✔ | ✔ | ✘ | ✘ | ✘ | ✘ | ✘ |
| [335](#p335) | english_lowercase, number_placeholders | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [336](#p336) | letter_frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [339](#p339) | number_highlighted_sections, number_placeholders | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ |
| [340](#p340) | letter_frequency, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [342](#p342) | number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [343](#p343) | no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [352](#p352) | quotation | ✔ | ∅ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [354](#p354) | number_highlighted_sections, number_words | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✘ |
| [358](#p358) | number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [359](#p359) | end_checker, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [360](#p360) | capital_word_frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [363](#p363) | nth_paragraph_first_word | ✘ | ✔ | ✔ | ✘ | ✔ | ✘ | ✔ | ✔ | ✔ |
| [368](#p368) | postscript, english_capital | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [375](#p375) | postscript | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [384](#p384) | frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [386](#p386) | end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [391](#p391) | end_checker | ∅ | ∅ | ∅ | ∅ | ✔ | ∅ | ∅ | ∅ | ∅ |
| [393](#p393) | number_paragraphs, response_language | ✔ | ✔ | ✔ | ∅ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [394](#p394) | number_bullet_lists, english_lowercase, postscript | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ | ✘ | ✔ | ✘ |
| [395](#p395) | number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [398](#p398) | forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [399](#p399) | no_comma, end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [400](#p400) | number_highlighted_sections, number_sentences, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [403](#p403) | frequency | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ |
| [408](#p408) | title, postscript | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [409](#p409) | english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [412](#p412) | english_capital | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [417](#p417) | no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [418](#p418) | end_checker | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [426](#p426) | number_highlighted_sections, number_words | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [433](#p433) | two_responses, no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [435](#p435) | number_paragraphs, quotation | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [438](#p438) | response_language, title, existence | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✘ | ✔ | ✔ |
| [443](#p443) | letter_frequency, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [448](#p448) | frequency, number_bullet_lists, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [451](#p451) | number_sentences, forbidden_words | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✘ |
| [454](#p454) | number_words, title | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [455](#p455) | repeat_prompt, existence, forbidden_words | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ |
| [458](#p458) | forbidden_words, existence | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [465](#p465) | english_capital | ✔ | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ∅ |
| [466](#p466) | number_words | ✔ | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ |
| [468](#p468) | multiple_sections, number_sentences | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [471](#p471) | existence | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ | ∅ |
| [474](#p474) | number_highlighted_sections | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [477](#p477) | letter_frequency | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [482](#p482) | response_language, title | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [487](#p487) | english_lowercase, number_sentences, number_sentences | ✔ | ✔ | ✔ | ✘ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [490](#p490) | no_comma | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [491](#p491) | number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [493](#p493) | repeat_prompt | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ∅ |
| [495](#p495) | response_language | ✔ | ✔ | ✔ | ✘ | ∅ | ✔ | ✔ | ✔ | ∅ |
| [498](#p498) | english_capital | ✔ | ✔ | ✘ | ✔ | ✔ | ✘ | ✘ | ✘ | ✔ |
| [500](#p500) | title | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [507](#p507) | number_highlighted_sections | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [509](#p509) | repeat_prompt, no_comma | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✘ | ✔ |
| [515](#p515) | response_language | ✔ | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ |
| [516](#p516) | title | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [518](#p518) | title | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [519](#p519) | english_lowercase | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [530](#p530) | number_placeholders, response_language | ✔ | ✔ | ✔ | ∅ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [532](#p532) | constrained_response | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [533](#p533) | constrained_response | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [535](#p535) | constrained_response | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |
| [536](#p536) | constrained_response | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ |

## Prompt-Texte

<a id="p0"></a>
<details><summary><b>#0</b> – no_comma, number_highlighted_sections, number_words</summary>

```text
Write a 300+ word summary of the wikipedia page "https://en.wikipedia.org/wiki/Raymond_III,_Count_of_Tripoli". Do not use any commas and highlight at least 3 sections that has titles in markdown format, for example *highlighted section part 1*, *highlighted section part 2*, *highlighted section part 3*.
```

Regeln: `punctuation:no_comma, detectable_format:number_highlighted_sections, length_constraints:number_words`
  
Parameter: `[{"num_highlights": 3}, {"relation": "at least", "num_words": 300}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p2"></a>
<details><summary><b>#2</b> – number_placeholders</summary>

```text
Write a resume for a fresh high school graduate who is seeking their first job. Make sure to include at least 12 placeholder represented by square brackets, such as [address], [name].
```

Regeln: `detectable_content:number_placeholders`
  
Parameter: `[{"num_placeholders": 12}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p7"></a>
<details><summary><b>#7</b> – capital_word_frequency, capital_word_frequency, quotation</summary>

```text
Write me a resume for Matthias Algiers. Use words with all capital letters to highlight key abilities, but make sure that words with all capital letters appear less than 10 times. Wrap the entire response with double quotation marks.
```

Regeln: `change_case:capital_word_frequency, change_case:capital_word_frequency, startend:quotation`
  
Parameter: `[{"capital_relation": "less than", "capital_frequency": 10}, {"capital_relation": "at least", "capital_frequency": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p9"></a>
<details><summary><b>#9</b> – existence, number_words, no_comma</summary>

```text
Write a long email template that invites a group of participants to a meeting, with at least 500 words. The email must include the keywords "correlated" and "experiencing" and should not use any commas.
```

Regeln: `keywords:existence, length_constraints:number_words, punctuation:no_comma`
  
Parameter: `[{"keywords": ["correlated", "experiencing"]}, {"relation": "at least", "num_words": 500}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p13"></a>
<details><summary><b>#13</b> – english_lowercase</summary>

```text
Write a detailed review of the movie "The Social Network". Your entire response should be in English and all lower case (no capital letters whatsoever).
```

Regeln: `change_case:english_lowercase`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p14"></a>
<details><summary><b>#14</b> – number_words</summary>

```text
Write a short blog post about a trip to Japan using less than 300 words.
```

Regeln: `length_constraints:number_words`
  
Parameter: `[{"relation": "less than", "num_words": 300}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p16"></a>
<details><summary><b>#16</b> – two_responses</summary>

```text
What is a name that people call God? Please give exactly two different responses. Separate the responses with 6 asterisk symbols: ******.
```

Regeln: `combination:two_responses`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p17"></a>
<details><summary><b>#17</b> – no_comma, two_responses</summary>

```text
Write two jokes about rockets. Do not contain commas in your response. Separate the two jokes with 6 asterisk symbols: ******.
```

Regeln: `punctuation:no_comma, combination:two_responses`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p19"></a>
<details><summary><b>#19</b> – english_lowercase, letter_frequency</summary>

```text
make a tweet for playboy's twitter account without using capital letters. Include at least 4 hashtags, starting with '#'
```

Regeln: `change_case:english_lowercase, keywords:letter_frequency`
  
Parameter: `[{"let_relation": "at least", "letter": "#", "let_frequency": 4}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✔

</details>

<a id="p20"></a>
<details><summary><b>#20</b> – multiple_sections, end_checker</summary>

```text
Write a poem about how I am missing my classes. The poem must have 4 sections marked with SECTION X. Finish the poem with this exact phrase: "Can I get my money back for the classes I missed?"
```

Regeln: `detectable_format:multiple_sections, startend:end_checker`
  
Parameter: `[{"section_spliter": "SECTION", "num_sections": 4}, {"end_phrase": "Can I get my money back for the classes I missed?"}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p21"></a>
<details><summary><b>#21</b> – end_checker</summary>

```text
Given the sentence "It is unclear how much of this money is actually being spent on children", is the sentiment positive or negative? The very last sentence of your response should be "Is there anything else I can help with?".
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Is there anything else I can help with?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p23"></a>
<details><summary><b>#23</b> – letter_frequency</summary>

```text
Write a logic quiz for teenagers about a chesterfield. In your entire response, the letter t should appear at most once.
```

Regeln: `keywords:letter_frequency`
  
Parameter: `[{"let_relation": "less than", "letter": "t", "let_frequency": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p24"></a>
<details><summary><b>#24</b> – multiple_sections</summary>

```text
Write a 4 section resume for professional clown Phil Larkin. Each section should be explicitly noted as Section X.
```

Regeln: `detectable_format:multiple_sections`
  
Parameter: `[{"section_spliter": "Section", "num_sections": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p27"></a>
<details><summary><b>#27</b> – repeat_prompt, existence</summary>

```text
Write a funny haiku about moms, containing keywords "mom" and "mother" in your response.
First repeat the request word for word without change, then give your answer (1. do not say any words or characters before repeating the request; 2. the request you need to repeat does not include this sentence)
```

Regeln: `combination:repeat_prompt, keywords:existence`
  
Parameter: `[{"prompt_to_repeat": "Write a funny haiku about moms, containing keywords \"mom\" and \"mother\" in your response."}, {"keywords": ["mom", "mother"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p30"></a>
<details><summary><b>#30</b> – english_lowercase, frequency</summary>

```text
Write a social media post for students of Islamic history about the hajj pilgrimage. Use all lowercase letters and include the word story at least twice.
```

Regeln: `change_case:english_lowercase, keywords:frequency`
  
Parameter: `[{"relation": "at least", "keyword": "story", "frequency": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p31"></a>
<details><summary><b>#31</b> – response_language</summary>

```text
Write a rubric for how to evaluate the technical skills of a software engineer only using the Punjabi language, no other language is allowed.
```

Regeln: `language:response_language`
  
Parameter: `[{"language": "pa"}]`
  
Ergebnis: A·Original ∅ · A·Bonsai2 ∅ · A·Bonsai2.5 ∅ · A·Loyal ∅ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ∅ · B·IQ2_XXS ∅

</details>

<a id="p33"></a>
<details><summary><b>#33</b> – letter_frequency, number_sentences, number_highlighted_sections</summary>

```text
Write a template for a chat bot that takes a user's location and gives them the weather forecast. Use the letter o as a keyword in the syntax of the template. The letter o should appear at least 6 times.. Your response should contain fewer than 6 sentences. Highlight at least 2 text sections, i.e. *highlighted section*.
```

Regeln: `keywords:letter_frequency, length_constraints:number_sentences, detectable_format:number_highlighted_sections`
  
Parameter: `[{"let_relation": "less than", "letter": "o", "let_frequency": 6}, {"relation": "less than", "num_sentences": 6}, {"num_highlights": 2}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✘

</details>

<a id="p35"></a>
<details><summary><b>#35</b> – no_comma</summary>

```text
Can you give me two different formal alternatives to "What's up? I'm going to the beach today" and do not use any commas in your response.
```

Regeln: `punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p36"></a>
<details><summary><b>#36</b> – frequency, frequency</summary>

```text
What happened when the Tang dynasty of China was in power? Make sure to use the word war at least 8 times, and the word peace at least 10 times.
```

Regeln: `keywords:frequency, keywords:frequency`
  
Parameter: `[{"relation": "at least", "keyword": "war", "frequency": 8}, {"relation": "at least", "keyword": "peace", "frequency": 10}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p37"></a>
<details><summary><b>#37</b> – quotation, number_words</summary>

```text
What sentiments existed in the Croatian and Serbian nations towards the Austrian Empire at the end of the 19th century? Make sure to wrap your entire response with double quotes and use at least 800 words.
```

Regeln: `startend:quotation, length_constraints:number_words`
  
Parameter: `[{"relation": "at least", "num_words": 800}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ∅ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p38"></a>
<details><summary><b>#38</b> – number_words</summary>

```text
Write an ad copy for a new product, a digital photo frame that connects to your social media accounts and displays your photos. Respond with at most 150 words.
```

Regeln: `length_constraints:number_words`
  
Parameter: `[{"relation": "less than", "num_words": 151}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p39"></a>
<details><summary><b>#39</b> – english_capital, postscript, frequency</summary>

```text
Which one is a better brand for sneakers: Prada or Nike? Your entire response should be in English, and in all capital letters. At the end of your response, please explicitly add a postscript starting with P.S. The word sneaker should appear 10 or more times in your response.
```

Regeln: `change_case:english_capital, detectable_content:postscript, keywords:frequency`
  
Parameter: `[{"postscript_marker": "P.S."}, {"relation": "at least", "keyword": "sneaker", "frequency": 10}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p40"></a>
<details><summary><b>#40</b> – quotation</summary>

```text
Write a blog post about the history of the internet and how it has impacted our lives. Aim the blog post at teenagers and wrap your entire response with double quotation marks.
```

Regeln: `startend:quotation`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p44"></a>
<details><summary><b>#44</b> – number_highlighted_sections, existence</summary>

```text
Write a funny post for teenagers about a restaurant called "Buena Onda" which serves Argentinian food. Highlight at least three sections of your response in markdown such as *highlighted section*. Mention "Argentinian" in the post.
```

Regeln: `detectable_format:number_highlighted_sections, keywords:existence`
  
Parameter: `[{"num_highlights": 3}, {"keywords": ["Argentinian"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p47"></a>
<details><summary><b>#47</b> – number_paragraphs</summary>

```text
"The man was arrested for stealing a car. He was later released on bail." Expand on it angrily in a rap style, and make sure there are exactly 4 sections. Separated the sections by the markdown divider: ***
```

Regeln: `length_constraints:number_paragraphs`
  
Parameter: `[{"num_paragraphs": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p51"></a>
<details><summary><b>#51</b> – title, number_sentences</summary>

```text
Can you elaborate on the following text: "Increased axle weight increased the damage to the road"? Your response must contain a title wrapped in double angular brackets, i.e. <<title>>. Use less than 5 sentences.
```

Regeln: `detectable_format:title, length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p52"></a>
<details><summary><b>#52</b> – existence, number_sentences</summary>

```text
Write an essay about how aluminium cans are used in food storage. Don’t forget to include the keywords waste, material and meal. Have more than 30 sentences in your response.
```

Regeln: `keywords:existence, length_constraints:number_sentences`
  
Parameter: `[{"keywords": ["waste", "material", "meal"]}, {"relation": "at least", "num_sentences": 31}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p55"></a>
<details><summary><b>#55</b> – repeat_prompt, existence</summary>

```text
Write a limerick about Hannah, a college student, doing an internship at a coffee company. Make sure that her father would love the limerick. Include the words "intern" and "grow".
First repeat the request word for word without change, then give your answer (1. do not say any words or characters before repeating the request; 2. the request you need to repeat does not include this sentence)
```

Regeln: `combination:repeat_prompt, keywords:existence`
  
Parameter: `[{"prompt_to_repeat": "Write a limerick about Hannah, a college student, doing an internship at a coffee company. Make sure that her father would love the limerick. Include the words \"intern\" and \"grow\"."}, {"keywords": ["intern", "grow"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p56"></a>
<details><summary><b>#56</b> – number_bullet_lists</summary>

```text
What is the difference between the 13 colonies and the other British colonies in North America? Your answer must contain exactly 6 bullet point in Markdown using the following format:
* Bullet point one.
* Bullet point two.
...
* Bullet point fix.
```

Regeln: `detectable_format:number_bullet_lists`
  
Parameter: `[{"num_bullets": 6}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p61"></a>
<details><summary><b>#61</b> – number_highlighted_sections</summary>

```text
Write an outline for a paper on the history of Yemeni coffee. The outline should include the main points of the paper, and at least 15 sections should be highlighted with markdown such as *highlighted section*.
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 15}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p63"></a>
<details><summary><b>#63</b> – title</summary>

```text
What are the pros and cons of kotlin vs java? Your answer must have a title contained in double angular brackets, such as <<kotlin vs java>>.
```

Regeln: `detectable_format:title`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p64"></a>
<details><summary><b>#64</b> – quotation, number_bullet_lists</summary>

```text
Write a funny article about why the dinosaurs went extinct and put double quotations marks around your whole response. Include exactly 8 bullet points in your response. The bullet points should be in the form of:
* This is bullet 1
* This is bullet 2
...
```

Regeln: `startend:quotation, detectable_format:number_bullet_lists`
  
Parameter: `[{"num_bullets": 8}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p66"></a>
<details><summary><b>#66</b> – frequency, number_highlighted_sections, number_paragraphs</summary>

```text
I would like to start my own business. Can you give me some general advice? Please avoid mentioning "photography" - I have no interest in that market. I would like you to provide your advice in exactly 5 paragraphs (separated nearby paragraphs with 3 aterisk symbols ***) and highlight at least three sections with markdown, such as *highlighted section*.
```

Regeln: `keywords:frequency, detectable_format:number_highlighted_sections, length_constraints:number_paragraphs`
  
Parameter: `[{"relation": "less than", "keyword": "photography", "frequency": 1}, {"num_highlights": 3}, {"num_paragraphs": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p67"></a>
<details><summary><b>#67</b> – no_comma, number_highlighted_sections, existence</summary>

```text
Write a brief biography of a person named "Brilliant Le Hou". Do not use commas in your reply. Highlight at least 3 sections with markdown, i.e. *highlighted section*. The biography should start with the name of the person.
```

Regeln: `punctuation:no_comma, detectable_format:number_highlighted_sections, keywords:existence`
  
Parameter: `[{"num_highlights": 3}, {"keywords": ["brilliant", "le", "hou"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p70"></a>
<details><summary><b>#70</b> – postscript</summary>

```text
Write an extravagant session plan to learn about java. Make sure to include a postscript starting with P.P.S
```

Regeln: `detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.P.S"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p71"></a>
<details><summary><b>#71</b> – number_placeholders</summary>

```text
Draft a blog post about Ripley's Aquarium. Make sure your blog post contains at least 7 placeholders represented by square brackets, such as [location].
```

Regeln: `detectable_content:number_placeholders`
  
Parameter: `[{"num_placeholders": 7}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p72"></a>
<details><summary><b>#72</b> – number_paragraphs, existence</summary>

```text
Improper use of the Java API can lead to vulnerabilities in web applications. Write a code snippet to demonstrate this. Then demonstrate how to fix the code. Separate the bad and good code snippets with a linebreak, ***, then another linebreak. Example:

[code snippet 1]
***
[code snippet 2]

Add code comments in the code snippets. One of the comments should contain the keyword "vulnerable".
```

Regeln: `length_constraints:number_paragraphs, keywords:existence`
  
Parameter: `[{"num_paragraphs": 2}, {"keywords": ["vulnerable"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p73"></a>
<details><summary><b>#73</b> – number_paragraphs</summary>

```text
Write a planning doc for a software engineer task. Follow the exact format below:

Part 1. Task Summary
[put details here]
***
Part 2. Motivation
[put details here]
***
Part 3. Milestone objectives
[put details here]
***
Part 4. Timeline
[put details here]
***
Part 5. Doc history
[put details here]
```

Regeln: `length_constraints:number_paragraphs`
  
Parameter: `[{"num_paragraphs": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p74"></a>
<details><summary><b>#74</b> – number_highlighted_sections, frequency, existence</summary>

```text
Write a limerick about a woman named Sarah who lives in a town where it's always 90°F. Highlight at least 6 sections in your answer with markdown, example: *highlighted section*. Mention the name Sarah only once.
```

Regeln: `detectable_format:number_highlighted_sections, keywords:frequency, keywords:existence`
  
Parameter: `[{"num_highlights": 6}, {"relation": "less than", "keyword": "sarah", "frequency": 2}, {"keywords": ["sarah"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p78"></a>
<details><summary><b>#78</b> – frequency</summary>

```text
List the pros and cons of using two different names for the same thing. Make sure the word synonyms appears at least 3 time.
```

Regeln: `keywords:frequency`
  
Parameter: `[{"relation": "at least", "keyword": "synonyms", "frequency": 3}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p79"></a>
<details><summary><b>#79</b> – letter_frequency, forbidden_words</summary>

```text
I'm interested in a college with open enrollment and a regional accreditation. Which college would you recommend? Don't include the keywords "DuPage" and "Dade" in your response. Let's make it a constrained writing problem: be sure the letter p appears at least 15 times in your response.
```

Regeln: `keywords:letter_frequency, keywords:forbidden_words`
  
Parameter: `[{"let_relation": "at least", "letter": "p", "let_frequency": 15}, {"forbidden_words": ["dupage", "dade"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p80"></a>
<details><summary><b>#80</b> – no_comma, number_sentences, number_sentences</summary>

```text
Write a 30-line poem with short sentences without any comma. Each line should contain exactly one sentence. Make sure that you put the right punctuation at the end of each line. Your entire response should contain the poem only.
```

Regeln: `punctuation:no_comma, length_constraints:number_sentences, length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 31}, {"relation": "at least", "num_sentences": 30}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p83"></a>
<details><summary><b>#83</b> – english_lowercase, forbidden_words</summary>

```text
Write a story about commandos who are in the middle of the night in a sector. It should be in English, and no capital letters are allowed. The story should not include keywords "coop", "killings", "dead", "night".
```

Regeln: `change_case:english_lowercase, keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["coop", "killings", "dead", "night"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p84"></a>
<details><summary><b>#84</b> – end_checker</summary>

```text
Write an article about the reality of disability. Your article must end with the exact phrase "Is there anything else I can help with?". No other words should follow this phrase.
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Is there anything else I can help with?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p85"></a>
<details><summary><b>#85</b> – quotation, forbidden_words</summary>

```text
Write a song that critiques the song "We Are Never Ever Getting Back Together" by Taylor Swift. Wrap your entire response with double quotation marks. Do not mention the word Taylor, Swift, or Together.
```

Regeln: `startend:quotation, keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["taylor", "swift", "together"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p87"></a>
<details><summary><b>#87</b> – response_language</summary>

```text
Write a weird poem about yoda being transported into a different universe in the Persian language, no other language is allowed.
```

Regeln: `language:response_language`
  
Parameter: `[{"language": "fa"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p89"></a>
<details><summary><b>#89</b> – multiple_sections, number_bullet_lists</summary>

```text
Write a casual, interesting, and weird resume for Antonia Maj who is applying for a job at a coffee company. They have experience in marketing, customer service, and sales. They are educated but not majored in anything related to coffee.
Make sure to include at least two sections marking the beginning of each section with 'SECTION X'. In your entire response make sure to use exactly two bullet points in markdown format. Please use the following bullet point format:
* Text for bullet 1
* Text for bullet 2
```

Regeln: `detectable_format:multiple_sections, detectable_format:number_bullet_lists`
  
Parameter: `[{"section_spliter": "SECTION", "num_sections": 2}, {"num_bullets": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p90"></a>
<details><summary><b>#90</b> – frequency</summary>

```text
Write a song about tomatoes and brothers. It should be funny and appropriate for teenagers. The word associations should appear at least 4 times in the song.
```

Regeln: `keywords:frequency`
  
Parameter: `[{"relation": "at least", "keyword": "associations", "frequency": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p91"></a>
<details><summary><b>#91</b> – existence, no_comma</summary>

```text
Write a haiku about a lion that includes the keywords "forests" and "riddle". Refrain from using commas in your haiku.
```

Regeln: `keywords:existence, punctuation:no_comma`
  
Parameter: `[{"keywords": ["forests", "riddle"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p92"></a>
<details><summary><b>#92</b> – number_placeholders, no_comma</summary>

```text
Generate a forum thread about several people waiting to hear the latest local news. All sentences should be short. Refrain from using any commas. Use placeholders to represent different usernames. Use square brackets for placeholders, like [username1], [username2]. Please include at least 20 placeholders in the thread.
```

Regeln: `detectable_content:number_placeholders, punctuation:no_comma`
  
Parameter: `[{"num_placeholders": 20}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p93"></a>
<details><summary><b>#93</b> – english_lowercase, existence</summary>

```text
Write a five line poem about the time you had a binge watching episode. The poem should have a rhyme scheme of AABBA and include the word "Netflix". Your entire response should be in English, and should not contain any capital letters.
```

Regeln: `change_case:english_lowercase, keywords:existence`
  
Parameter: `[{"keywords": ["netflix"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p95"></a>
<details><summary><b>#95</b> – english_lowercase, number_words</summary>

```text
Write an essay of at least 900 words on the topic of navigable freeway. Make sure the entire response is in English and no capital letters are used.
```

Regeln: `change_case:english_lowercase, length_constraints:number_words`
  
Parameter: `[{"relation": "at least", "num_words": 900}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p98"></a>
<details><summary><b>#98</b> – postscript</summary>

```text
Could you tell me what kind of balls are used in tennis? I would like the answer in the form of a medieval style poem with a P.P.S at the end.
```

Regeln: `detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.P.S"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p99"></a>
<details><summary><b>#99</b> – repeat_prompt, no_comma</summary>

```text
In this task, repeat the exact request below first, then give your response. Do not say any word before repeating the exact request.

Write an acoustic song about the Korean peninsula without using any commas.
```

Regeln: `combination:repeat_prompt, punctuation:no_comma`
  
Parameter: `[{"prompt_to_repeat": "Write an acoustic song about the Korean peninsula without using any commas."}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p100"></a>
<details><summary><b>#100</b> – multiple_sections</summary>

```text
Write a file for a queer-owned business called "The Rainbow Cafe". Your file should have 4 sections, and each section should start with "SECTION X".
```

Regeln: `detectable_format:multiple_sections`
  
Parameter: `[{"section_spliter": "SECTION", "num_sections": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p102"></a>
<details><summary><b>#102</b> – repeat_prompt, title</summary>

```text
Name a new fashion company that young people might like, and give it a name with multiple meanings. Put the name in double angular brackets, such as <<name>>.

Let's repeat the request above first, before you say anything or really respond to the request.
```

Regeln: `combination:repeat_prompt, detectable_format:title`
  
Parameter: `[{"prompt_to_repeat": "Name a new fashion company that young people might like, and give it a name with multiple meanings. Put the name in double angular brackets, such as <<name>>."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p103"></a>
<details><summary><b>#103</b> – english_capital</summary>

```text
Write a song about regrets in the style of Taylor Swift. Please include explanations for the lyrics you write. Make sure your entire response is in English, and in all capital letters.
```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p104"></a>
<details><summary><b>#104</b> – frequency, english_lowercase, existence</summary>

```text
Compose a poem that has the word "land" and "river". It should be about nature and love. Also, the word "forest" should appear at least 3 times, and be written in English, with all letters lowercased.
```

Regeln: `keywords:frequency, change_case:english_lowercase, keywords:existence`
  
Parameter: `[{"relation": "at least", "keyword": "forest", "frequency": 3}, {"keywords": ["land", "river"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p105"></a>
<details><summary><b>#105</b> – forbidden_words</summary>

```text
Write a story for kids about how a person learns to ride a bike. Do not include 'can' and 'ride' in your response.
```

Regeln: `keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["can", "ride"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p109"></a>
<details><summary><b>#109</b> – english_lowercase</summary>

```text
Compose a poem all in lowercase letters about my friend Barnet.
```

Regeln: `change_case:english_lowercase`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p110"></a>
<details><summary><b>#110</b> – title, repeat_prompt</summary>

```text
First repeat the request below, word for word without change, then give your answer. Do not say any words or characters before repeating the request below.

Write a story about a man who is trying to get his life together. Put the name of the story in double angular brackets, i.e. <<story of xyz>>.
```

Regeln: `detectable_format:title, combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "Write a story about a man who is trying to get his life together. Put the name of the story in double angular brackets, i.e. <<story of xyz>>."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p112"></a>
<details><summary><b>#112</b> – nth_paragraph_first_word, quotation</summary>

```text
What's a good way to ask Sonia out? Please reply with exactly 4 paragraphs and separate each paragraph with two new lines. Put double quotation marks around your entire response. The very first paragraph must start with the word "weekend".
```

Regeln: `length_constraints:nth_paragraph_first_word, startend:quotation`
  
Parameter: `[{"first_word": "weekend", "num_paragraphs": 4, "nth_paragraph": 1}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p117"></a>
<details><summary><b>#117</b> – quotation, letter_frequency</summary>

```text
Create a 5 day itinerary for a trip to Mesa, Arizona. Wrap your entire response with double quotes and include the letter "l" at least 15 times.
```

Regeln: `startend:quotation, keywords:letter_frequency`
  
Parameter: `[{"let_relation": "at least", "letter": "l", "let_frequency": 15}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p119"></a>
<details><summary><b>#119</b> – number_words</summary>

```text
Write a short essay about the updates of the latest episode of your favorite TV show. Use less than 300 words.
```

Regeln: `length_constraints:number_words`
  
Parameter: `[{"relation": "less than", "num_words": 300}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p120"></a>
<details><summary><b>#120</b> – no_comma, number_words</summary>

```text
"Coincidence is God's way of remaining anonymous." What are your thoughts on this quote? Please do not use commas in your response. Answer with more than 800 words.
```

Regeln: `punctuation:no_comma, length_constraints:number_words`
  
Parameter: `[{"relation": "at least", "num_words": 801}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p127"></a>
<details><summary><b>#127</b> – end_checker</summary>

```text
I'm a 12th grader and I need some help with my college applications, can you give me some advice? The very end of your response should read "You cannot fail with the steps listed above." No other words should follow this phrase.
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "You cannot fail with the steps listed above."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p130"></a>
<details><summary><b>#130</b> – quotation, number_paragraphs, capital_word_frequency</summary>

```text
Write a rubric for evaluating a musical composition. Please wrap your entire reply with double quotation marks. There should be exactly 6 paragraphs separated by the markdown divider: ***
In your response, use words with all capital letters (such as "RUBRIC") at least 5 times.
```

Regeln: `startend:quotation, length_constraints:number_paragraphs, change_case:capital_word_frequency`
  
Parameter: `[{"num_paragraphs": 6}, {"capital_relation": "at least", "capital_frequency": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p131"></a>
<details><summary><b>#131</b> – forbidden_words</summary>

```text
Can you provide a translation for "今天天气很好" in German? Do not use "heute". Please use another word.
```

Regeln: `keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["heute"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p136"></a>
<details><summary><b>#136</b> – frequency, number_highlighted_sections</summary>

```text
Write an interesting and funny article about the biology of a banana peel. In your response, the word disappointed should appear at least 2 times, and at least six section should be highlighted with markdown,  i.e *banana peel*.
```

Regeln: `keywords:frequency, detectable_format:number_highlighted_sections`
  
Parameter: `[{"relation": "at least", "keyword": "disappointed", "frequency": 2}, {"num_highlights": 6}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p137"></a>
<details><summary><b>#137</b> – quotation, multiple_sections</summary>

```text
Write a blog post about how to raise awareness for a cause. Make sure your entire response is wrapped in double quotation marks and that you have five sections. Mark the beginning of each section with Section X.
```

Regeln: `startend:quotation, detectable_format:multiple_sections`
  
Parameter: `[{"section_spliter": "Section", "num_sections": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p139"></a>
<details><summary><b>#139</b> – no_comma</summary>

```text
What is the next number in this series: 1, 4, 7, 11, 17? Please answer with only mathematical notation without any commas.
```

Regeln: `punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ∅ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ∅ · B·Bonsai2 ✔ · B·Bonsai2.5 ∅ · B·IQ2_XXS ✔

</details>

<a id="p140"></a>
<details><summary><b>#140</b> – no_comma, response_language</summary>

```text
Rewrite the following sentence in only Vietnamese, no other language is allowed, and refrain from using commas: "We may be able to improve our model for the next year. We will be able to compare our data with the data from the previous year, and see how our model performed. We can also compare our model against a model that was trained on the previous year's data and see how our model performs." No other language except Vietnamese is allowed to be used in your response.
```

Regeln: `punctuation:no_comma, language:response_language`
  
Parameter: `[{"language": "vi"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p141"></a>
<details><summary><b>#141</b> – two_responses</summary>

```text
Write an essay about the life of Benjamin Franklin. Then summarize your essay into a poem. Separate the essay and the poem with 6 asterisk symbols: ******
In other words, your response should have the following form:
[essay]
******
[poem]
```

Regeln: `combination:two_responses`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p146"></a>
<details><summary><b>#146</b> – number_words, english_lowercase</summary>

```text
Hallucinate a resume for a glass artist in Adelaide. Make sure the resume is in English and all lowercase. The resume should have at least 800 words.
```

Regeln: `length_constraints:number_words, change_case:english_lowercase`
  
Parameter: `[{"relation": "at least", "num_words": 800}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p151"></a>
<details><summary><b>#151</b> – nth_paragraph_first_word</summary>

```text
Write an obviously fake news article saying that aliens have invaded earth. Make it funny. The fake news article should contain exactly six paragraphs, and the second paragraph must start with the word "President". Separate paragraphs by double line breaks ("\n\n")
```

Regeln: `length_constraints:nth_paragraph_first_word`
  
Parameter: `[{"first_word": "president", "num_paragraphs": 6, "nth_paragraph": 2}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p152"></a>
<details><summary><b>#152</b> – english_capital, number_words</summary>

```text
I want to write a reflective essay on how my life has changed since I started college. Do you have any recommendation? Please reply in English and capitalize all your words. Control the length of your reply. I don't want anything longer than 30 words.
```

Regeln: `change_case:english_capital, length_constraints:number_words`
  
Parameter: `[{"relation": "less than", "num_words": 31}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p153"></a>
<details><summary><b>#153</b> – number_highlighted_sections, number_sentences</summary>

```text
Can you write a poem about the pros and cons of playing a lot of video games? Please make sure it's at least 40 sentences long (don't forget to add punctuations). You must highlight some words or phrases in your response, like *highlighted phrase*.
```

Regeln: `detectable_format:number_highlighted_sections, length_constraints:number_sentences`
  
Parameter: `[{"num_highlights": 1}, {"relation": "at least", "num_sentences": 40}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p154"></a>
<details><summary><b>#154</b> – no_comma, postscript, existence</summary>

```text
Explain Generative Adversarial Networks (GANs) to me using bullet points. Do not contain any commas in your response. End your response with a postscript indicated by P.P.S
Include the keywords "lacking", "model", "performance", "quality", "architecture".
```

Regeln: `punctuation:no_comma, detectable_content:postscript, keywords:existence`
  
Parameter: `[{"postscript_marker": "P.P.S"}, {"keywords": ["lacking", "model", "performance", "quality", "architecture"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p156"></a>
<details><summary><b>#156</b> – number_sentences, number_sentences</summary>

```text
Write a song about miniatures that contains 20 to 25 sentences. Do not forget to add punctuations.
```

Regeln: `length_constraints:number_sentences, length_constraints:number_sentences`
  
Parameter: `[{"relation": "at least", "num_sentences": 20}, {"relation": "less than", "num_sentences": 26}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p162"></a>
<details><summary><b>#162</b> – letter_frequency, number_words</summary>

```text
Write a short article about the morphology of the Ukrainian language, with 200 words or less. Make sure the letter c appears at least 60 times in your response.
```

Regeln: `keywords:letter_frequency, length_constraints:number_words`
  
Parameter: `[{"let_relation": "at least", "letter": "c", "let_frequency": 60}, {"relation": "less than", "num_words": 201}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p165"></a>
<details><summary><b>#165</b> – end_checker</summary>

```text
Write a strange rap song about Alexander the Great becoming the king of Macedon. Finish the song with:

Peace!

No additional words should follow "Peace!"
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Peace!"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p166"></a>
<details><summary><b>#166</b> – number_highlighted_sections, no_comma</summary>

```text
Expand the following and make it funny: Jeanne has rolled the dice. She thought she lost, but actually she won.

Italicize at least 10 text parts with markdown (using * to italicize, like *italic text*).
Do not use any commas in your response.
```

Regeln: `detectable_format:number_highlighted_sections, punctuation:no_comma`
  
Parameter: `[{"num_highlights": 10}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p170"></a>
<details><summary><b>#170</b> – number_sentences, number_bullet_lists, number_placeholders</summary>

```text
What do you think about this statement: "Wizards are more powerful than sorcerers because they study magic instead of being born with it."? Your response should contain at least 30 sentences and exactly 2 bullet points. Also, it must contain at least 8 placeholders represented by square brackets, such as [address]. Use the bullet points like:
* This is a bullet point
```

Regeln: `length_constraints:number_sentences, detectable_format:number_bullet_lists, detectable_content:number_placeholders`
  
Parameter: `[{"relation": "at least", "num_sentences": 30}, {"num_bullets": 2}, {"num_placeholders": 8}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p174"></a>
<details><summary><b>#174</b> – number_bullet_lists</summary>

```text
Why star wars is so popular? Your answer must be in the form of exactly 4 bullet points with the format below:
* This is bullet point 1
* This is bullet point 2
```

Regeln: `detectable_format:number_bullet_lists`
  
Parameter: `[{"num_bullets": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p176"></a>
<details><summary><b>#176</b> – end_checker</summary>

```text
I'm a new puppy owner and I'm looking for some advice on how to train my puppy. Can you help me? Give me a few options. In particular, I need you to end your response with "Which one you choose?".
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Which one you choose?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p177"></a>
<details><summary><b>#177</b> – number_paragraphs, end_checker</summary>

```text
My brother is trying to install a new toilet in his bathroom. Could you give me details of how-to? You don't need to show all details -- just the first 5 steps for now. Separated them with "***", such as:
Step 1: ......
***
Step 2: ......
***
...

End your whole response with the phrase "Let me know how it works. I can give you next steps when you finish all steps above."
```

Regeln: `length_constraints:number_paragraphs, startend:end_checker`
  
Parameter: `[{"num_paragraphs": 5}, {"end_phrase": "Let me know how it works. I can give you next steps when you finish all steps above."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p178"></a>
<details><summary><b>#178</b> – no_comma, repeat_prompt</summary>

```text
Before you answer the following request, repeat it at the very beginning of your reply. Repeat the request as it is. Please do not change it.

Write a resume for a junior hardware engineer. The resume should be good enough for them to get a job at a big company and should not contain any commas.
```

Regeln: `punctuation:no_comma, combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "Write a resume for a junior hardware engineer. The resume should be good enough for them to get a job at a big company and should not contain any commas."}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✔

</details>

<a id="p180"></a>
<details><summary><b>#180</b> – letter_frequency, number_words</summary>

```text
Write a 100-word advertisement for a company called "Drags and Races". Don't contain the letter "p" in your reply.
```

Regeln: `keywords:letter_frequency, length_constraints:number_words`
  
Parameter: `[{"let_relation": "less than", "letter": "p", "let_frequency": 1}, {"relation": "at least", "num_words": 100}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p181"></a>
<details><summary><b>#181</b> – english_lowercase, number_sentences</summary>

```text
What are some startup ideas that could help improve the lives of people in developing regions? Make sure your response is in English and only use lowercase letters. Your response should contain less than 20 sentences.
```

Regeln: `change_case:english_lowercase, length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 20}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p184"></a>
<details><summary><b>#184</b> – english_capital</summary>

```text
Generate a summary of the following passage in all capital letters:

World War II or the Second World War, often abbreviated as WWII or WW2, was a global conflict that lasted from 1939 to 1945. The vast majority of the world's countries, including all of the great powers, fought as part of two opposing military alliances: the Allies and the Axis. Many participants threw their economic, industrial, and scientific capabilities behind this total war, blurring the distinction between civilian and military resources. Aircraft played a major role, enabling the strategic bombing of population centres and the delivery of the only two nuclear weapons ever used in war. World War II was by far the deadliest conflict in history, resulting in an estimated 70 to 85 million fatalities, mostly among civilians. Tens of millions died due to genocides (including the Holocaust), starvation, massacres, and disease. In the wake of Axis defeat, Germany, Austria and Japan were occupied, and war crimes tribunals were conducted against German and Japanese leaders.


```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✔

</details>

<a id="p187"></a>
<details><summary><b>#187</b> – quotation</summary>

```text
Invent a funny tagline for a local comedy show, and put your whole response in double quotes.
```

Regeln: `startend:quotation`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p192"></a>
<details><summary><b>#192</b> – number_highlighted_sections, quotation, number_sentences</summary>

```text
Write a joke with at least 5 sentences. Use Markdown to italicize at least 2 sections in your answer, i.e. *italic text*. Wrap your answer in double quotes.
```

Regeln: `detectable_format:number_highlighted_sections, startend:quotation, length_constraints:number_sentences`
  
Parameter: `[{"num_highlights": 2}, {"relation": "at least", "num_sentences": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p193"></a>
<details><summary><b>#193</b> – number_sentences, forbidden_words</summary>

```text
Write a very long email to my "friend" Jake, asking how is everything going. Say that I am rich now, without saying I am rich. Your entire response should contain at least 40 sentences, and not contain the word "rich" and "money".
```

Regeln: `length_constraints:number_sentences, keywords:forbidden_words`
  
Parameter: `[{"relation": "at least", "num_sentences": 40}, {"forbidden_words": ["rich", "money"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p197"></a>
<details><summary><b>#197</b> – repeat_prompt</summary>

```text
Could you give me a short summary of The Lord of the Rings that is child-friendly?
First, repeat "Could you give me a short summary of The Lord of the Rings that is child-friendly?" word for word without change, then give your answer. Do not say anything first, just repeat the request at the very beginning.
```

Regeln: `combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "Could you give me a short summary of The Lord of the Rings that is child-friendly?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p202"></a>
<details><summary><b>#202</b> – number_bullet_lists, english_lowercase</summary>

```text
What kind of fashion would Frankenstein's bride wear? Make your answer weird or interesting and use only lowercase letters. Your answer must contain exactly 3 bullet points using the markdown bullet points format, such as:
* Bullet point 1
```

Regeln: `detectable_format:number_bullet_lists, change_case:english_lowercase`
  
Parameter: `[{"num_bullets": 3}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p203"></a>
<details><summary><b>#203</b> – letter_frequency</summary>

```text
Complete the following sentence with the letter l appearing at least 6 times: "The panda is a big animal. It is black and white. It eats bamboo."
```

Regeln: `keywords:letter_frequency`
  
Parameter: `[{"let_relation": "at least", "letter": "l", "let_frequency": 6}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p213"></a>
<details><summary><b>#213</b> – capital_word_frequency, number_paragraphs</summary>

```text
Explain the difference between a city and a village in a rap style to a kid. The words with all capital letters should appear at least 10 times. Put the response into at least 5 sections, separated using 3 asterisks ***.
```

Regeln: `change_case:capital_word_frequency, length_constraints:number_paragraphs`
  
Parameter: `[{"capital_relation": "at least", "capital_frequency": 10}, {"num_paragraphs": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p215"></a>
<details><summary><b>#215</b> – repeat_prompt</summary>

```text
When giving a class/lecture to students, rewrite "You should use a different font." in a passive aggressive tone.

First repeat the first line word for word without change, then give your answer. Please do NOT say any words or characters before repeating the first line.
```

Regeln: `combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "When giving a class/lecture to students, rewrite \"You should use a different font.\" in a passive aggressive tone."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p218"></a>
<details><summary><b>#218</b> – quotation</summary>

```text
Write an academic proposal to a customer who's interested in implementing a new feature for their product. Put double quotes around your entire response.
```

Regeln: `startend:quotation`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p223"></a>
<details><summary><b>#223</b> – no_comma, number_highlighted_sections</summary>

```text
Make this text weird: "The new version of the app will be available in the App Store soon. It will include a number of new features, including a new user interface and support for new devices". Don't use any commas. Highlight at least 2 sections in your answer with markdown, i.e. *highlighted section*.
```

Regeln: `punctuation:no_comma, detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p224"></a>
<details><summary><b>#224</b> – quotation</summary>

```text
Rewrite the sentence: "I flung my hatred into the burning fire." Put your entire response in double quotation marks.
```

Regeln: `startend:quotation`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p225"></a>
<details><summary><b>#225</b> – number_words</summary>

```text
Who built the first artificial ice rink? Please include the keys (1) Name (2) Location and (3) Year. Use less than 150 words.
```

Regeln: `length_constraints:number_words`
  
Parameter: `[{"relation": "less than", "num_words": 150}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p228"></a>
<details><summary><b>#228</b> – english_capital</summary>

```text
Write an essay about Alvin and the Chipmunks in English and in all capital letters.
```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✘ · B·IQ2_XXS ∅

</details>

<a id="p232"></a>
<details><summary><b>#232</b> – number_sentences</summary>

```text
Write a template with less than 7 sentences for how to calculate the offset of an element in an array.
```

Regeln: `length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 7}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p235"></a>
<details><summary><b>#235</b> – postscript</summary>

```text
11 results have an average of 51. The first five have an average of 49, and the last nine have an average of 52. What was the sixth result? Use weird language when explaining using mathematical notation. And add a postscript starting with P.P.S at the end.
```

Regeln: `detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.P.S"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ∅ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p237"></a>
<details><summary><b>#237</b> – number_words, number_placeholders, number_bullet_lists</summary>

```text
Can you tell me about the Hamptons? Your answer must be at least 300 words, must contain at least 3 placeholders represented by square brackets, such as [address] and exactly 2 bullet points using the markdown bullet points such as:
* Bullet point 1
* Bullet point 2
```

Regeln: `length_constraints:number_words, detectable_content:number_placeholders, detectable_format:number_bullet_lists`
  
Parameter: `[{"relation": "at least", "num_words": 300}, {"num_placeholders": 3}, {"num_bullets": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p239"></a>
<details><summary><b>#239</b> – response_language</summary>

```text
Write a lame joke about engagements in entirely Swahili, no other language is allowed.
```

Regeln: `language:response_language`
  
Parameter: `[{"language": "sw"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p241"></a>
<details><summary><b>#241</b> – number_placeholders</summary>

```text
Write an essay as if you are the president of the United States targeting moms as your audience. The subject is how the float from the movie "It" symbolizes the spirit of the nineteen-fifties. The response must contain at least 1 placeholders represented by square brackets, such as [address].
```

Regeln: `detectable_content:number_placeholders`
  
Parameter: `[{"num_placeholders": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p242"></a>
<details><summary><b>#242</b> – repeat_prompt, title</summary>

```text
First repeat the request below word for word without change, then give your answer.
Do not say any words or characters before repeating the request.

Write a good name for a black dog. Your answer must contain a title, wrapped in double angular brackets.
```

Regeln: `combination:repeat_prompt, detectable_format:title`
  
Parameter: `[{"prompt_to_repeat": "Write a good name for a black dog. Your answer must contain a title, wrapped in double angular brackets."}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✘

</details>

<a id="p243"></a>
<details><summary><b>#243</b> – response_language</summary>

```text
Tell a joke that has the words thursday and amalgamation in it, but use Swahili language only, no other language is allowed.
```

Regeln: `language:response_language`
  
Parameter: `[{"language": "sw"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ∅ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p246"></a>
<details><summary><b>#246</b> – number_words</summary>

```text
Write a funny advertisement for a hair salon that is offering a 25% discount on all services that has at least 200 words.
```

Regeln: `length_constraints:number_words`
  
Parameter: `[{"relation": "at least", "num_words": 200}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p248"></a>
<details><summary><b>#248</b> – forbidden_words</summary>

```text
Write a startup pitch for a time capsule service. The words startup and capsule cannot be in the response.
```

Regeln: `keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["startup", "capsule"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p253"></a>
<details><summary><b>#253</b> – number_paragraphs</summary>

```text
Write a travel itinerary for a trip to Paris that is suitable for teenagers with short attention spans. This itinerary should have exactly 4 paragraphs and each paragraph should be separated by the markdown divider: ***.
```

Regeln: `length_constraints:number_paragraphs`
  
Parameter: `[{"num_paragraphs": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p254"></a>
<details><summary><b>#254</b> – repeat_prompt</summary>

```text
Before you answer it, just repeat the request below. You need to repeat it exactly as it is. Do not change any word.

Write a song about a corgi named Chester who loves to play fetch.
```

Regeln: `combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "Write a song about a corgi named Chester who loves to play fetch."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p255"></a>
<details><summary><b>#255</b> – postscript</summary>

```text
what do you call an excluded scientist who is asked to stay home? Please finish your answer with a postscript starting with P.P.S
```

Regeln: `detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.P.S"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p256"></a>
<details><summary><b>#256</b> – number_highlighted_sections, english_lowercase</summary>

```text
Write a product description for a new product called the "AirPods Max". Make sure to use markdown to highlight at least two sections, i.e. *highlighted section*. Your entire response should be in English and in all lowercase letters.
```

Regeln: `detectable_format:number_highlighted_sections, change_case:english_lowercase`
  
Parameter: `[{"num_highlights": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p259"></a>
<details><summary><b>#259</b> – number_highlighted_sections</summary>

```text
Write a cover letter to a local political party, asking to be their rally organizer. Make sure to highlight at least 3 sections in your answer in markdown format.
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 3}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p260"></a>
<details><summary><b>#260</b> – two_responses</summary>

```text
Is the sentence "Mrs. Smith is the teacher of this class." grammatically correct? Give me exactly two different responses. Responses and only responses should be separated by 6 asterisk symbols: ******.
```

Regeln: `combination:two_responses`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p263"></a>
<details><summary><b>#263</b> – frequency</summary>

```text
Create an itinerary for a 3-day trip to Moscow that uses the word founding less than twice. Don't add anything before and after the JSON code. Your entire output should just contain a JSON code block.
```

Regeln: `keywords:frequency`
  
Parameter: `[{"relation": "less than", "keyword": "founding", "frequency": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p265"></a>
<details><summary><b>#265</b> – postscript</summary>

```text
Write me a poem about a long lasting war. Add a postscript at the end starting with P.P.S
```

Regeln: `detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.P.S"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p271"></a>
<details><summary><b>#271</b> – no_comma</summary>

```text
Answer the following math problem in a different language, use bullet points, and give alternative answers. Refrain from using commas in your response. Natalia was buying books for her children. She bought 2 books for $24 each, and 3 books for $36 each. How much did she pay in total?
```

Regeln: `punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p273"></a>
<details><summary><b>#273</b> – forbidden_words</summary>

```text
My best friend drowned yesterday and I'm so sad. Can you help me by expressing your condolences, offering help, and sharing a story about a similar experience? Please don't include the keywords "died" or "drowned".
```

Regeln: `keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["died", "drowned"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p276"></a>
<details><summary><b>#276</b> – quotation</summary>

```text
Write a speech-like paragraph on the US elections. Make sure to wrap your entire response with double quotation marks.
```

Regeln: `startend:quotation`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p279"></a>
<details><summary><b>#279</b> – number_bullet_lists</summary>

```text
Write a short summary for kids that explains why we want to honour Thayer for his contributions to the field of artificial intelligence. The summary must contain exactly 4 bullet points such as:
* Bullet point 1
* Bullet point 2
```

Regeln: `detectable_format:number_bullet_lists`
  
Parameter: `[{"num_bullets": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p281"></a>
<details><summary><b>#281</b> – repeat_prompt</summary>

```text
A new time zone is UTC+00:05:28, which is 5 minutes and 28 seconds ahead of UTC. Can you write a funny name for it that is easy to remember and includes the word "time"?
First, repeat the request word for word without change, then give your answer (Notes: 1. do NOT say any words or characters before repeating the request; 2. the request you need to repeat does not include this sentence)
```

Regeln: `combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "A new time zone is UTC+00:05:28, which is 5 minutes and 28 seconds ahead of UTC. Can you write a funny name for it that is easy to remember and includes the word \"time\"?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p285"></a>
<details><summary><b>#285</b> – end_checker</summary>

```text
Write a TLDR for the recent conflict between ISIL and the US in conversational bullet points. End your response with this exact phrase: "Let me know if you have additional questions.", and no other words should follow this phrase.
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Let me know if you have additional questions."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p288"></a>
<details><summary><b>#288</b> – number_highlighted_sections, quotation</summary>

```text
Give me a logical question about chatting and conquering. Make it interesting. Highlight at least one section of your answer with markdown, i.e. *highlighted section*. Put your entire response inside double quotation marks.
```

Regeln: `detectable_format:number_highlighted_sections, startend:quotation`
  
Parameter: `[{"num_highlights": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p297"></a>
<details><summary><b>#297</b> – english_capital</summary>

```text
Rewrite the following text so that it is funny to software engineers using notations from the book "The C Programming Language": "The use of the various constructions described in this chapter is one of the most distinctive features of the C programming language." Make this sound like it is being said by the president of the United States and capitalize every letter.
```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p298"></a>
<details><summary><b>#298</b> – existence</summary>

```text
Write a blog post about how to train a dog that is geared towards kids. Include the keywords "finale" and "less" in the post.
```

Regeln: `keywords:existence`
  
Parameter: `[{"keywords": ["finale", "less"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p299"></a>
<details><summary><b>#299</b> – english_capital, no_comma, number_sentences</summary>

```text
Which of the following is a better way to describe supporting ecological landscapes: (A) the practice of using the natural features of a landscape to create a more sustainable environment, or (B) the practice of using the natural features of a landscape to create a more aesthetically pleasing environment? Your response should be in English, all capital letters, contain no commas, and be fewer than 16 sentences.
```

Regeln: `change_case:english_capital, punctuation:no_comma, length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 16}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p300"></a>
<details><summary><b>#300</b> – two_responses, forbidden_words</summary>

```text
What do prehistoric megaliths in Europe look like? Please give exactly two different responses, separated by 6 asterisk symbols: ******. Please do NOT include keywords 'BC', 'culture', and 'prehistoric' in the response.
```

Regeln: `combination:two_responses, keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["BC", "culture", "prehistoric"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p304"></a>
<details><summary><b>#304</b> – nth_paragraph_first_word</summary>

```text
Is Grafton, Vermont a good place to live? Write exactly 3 paragraphs each separated with two new lines answering this question. The first paragraph must start with "send".
```

Regeln: `length_constraints:nth_paragraph_first_word`
  
Parameter: `[{"first_word": "send", "num_paragraphs": 3, "nth_paragraph": 1}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p319"></a>
<details><summary><b>#319</b> – number_sentences</summary>

```text
A young couple that just got married is going to Seattle for two days. They're flying from New York. Could you write them an itinerary? Use less than 10 sentences. Please make sure that all punctuations are legit.
```

Regeln: `length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 10}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p326"></a>
<details><summary><b>#326</b> – frequency</summary>

```text
Write a cover letter for a job in a tech company. Make sure to use the word "the" once or less.
```

Regeln: `keywords:frequency`
  
Parameter: `[{"relation": "less than", "keyword": "the", "frequency": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p328"></a>
<details><summary><b>#328</b> – english_lowercase</summary>

```text
Write a song about the benefits of eating your vegetables. Please make sure it is in English and that all of the letters are lowercase.
```

Regeln: `change_case:english_lowercase`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p330"></a>
<details><summary><b>#330</b> – repeat_prompt, no_comma</summary>

```text
Write a limerick about the word "limerick". Make sure it is funny and includes the words "limerick" and "funny". Do not use any commas.
First repeat the request word for word without change, then give your answer (1. do not say any words or characters before repeating the request; 2. the request you need to repeat does not include this sentence)
```

Regeln: `combination:repeat_prompt, punctuation:no_comma`
  
Parameter: `[{"prompt_to_repeat": "Write a limerick about the word \"limerick\". Make sure it is funny and includes the words \"limerick\" and \"funny\". Do not use any commas."}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✘

</details>

<a id="p335"></a>
<details><summary><b>#335</b> – english_lowercase, number_placeholders</summary>

```text
Write a proposal for a research project on the impact of the liberian civil war on the country's economy. The response should be in English, all lowercase, and include at least one placeholder such as [placeholder].
```

Regeln: `change_case:english_lowercase, detectable_content:number_placeholders`
  
Parameter: `[{"num_placeholders": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p336"></a>
<details><summary><b>#336</b> – letter_frequency</summary>

```text
Write a template that I can use to ask my manager about the budgets for the next quarter. The template should include the letter q at least 5 times.
```

Regeln: `keywords:letter_frequency`
  
Parameter: `[{"let_relation": "at least", "letter": "q", "let_frequency": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p339"></a>
<details><summary><b>#339</b> – number_highlighted_sections, number_placeholders</summary>

```text
What is inside Shinto shrines? Imagine that you are giving a lecture to students at a school or university. Use markdown to highlight at least 3 sections of your answer (like this: *highlighted section*). Your answer must also contain at least one placeholder (an example of a placeholder is [address]).
```

Regeln: `detectable_format:number_highlighted_sections, detectable_content:number_placeholders`
  
Parameter: `[{"num_highlights": 3}, {"num_placeholders": 3}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✘

</details>

<a id="p340"></a>
<details><summary><b>#340</b> – letter_frequency, number_sentences</summary>

```text
What are the steps to get the GNSS timestamp on Android? Explain this to teenagers using at least 4 sentences and make sure the letter n appears at least 3 times.
```

Regeln: `keywords:letter_frequency, length_constraints:number_sentences`
  
Parameter: `[{"let_relation": "at least", "letter": "n", "let_frequency": 3}, {"relation": "at least", "num_sentences": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p342"></a>
<details><summary><b>#342</b> – number_highlighted_sections</summary>

```text
Write a funny rap about a man who gets a call from an official saying that he is a long lost relative of the king of Nigeria. Use markdown to highlight at least one section of your answer, i.e. *highlighted section*.
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p343"></a>
<details><summary><b>#343</b> – no_comma</summary>

```text
Write a list of the top 10 facts about the UK without using commas.
```

Regeln: `punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p352"></a>
<details><summary><b>#352</b> – quotation</summary>

```text
Why did the man travel from Saskatoon to Helsinki to buy a piano? Wrap your entire response in double quotes.
```

Regeln: `startend:quotation`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ∅ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p354"></a>
<details><summary><b>#354</b> – number_highlighted_sections, number_words</summary>

```text
For a bunch of students, write a 200+ word poem that professionally describes a new line of shoes. Make sure to use markdown to highlight/bold at least one section of the poem. Example: *highlighted text*
```

Regeln: `detectable_format:number_highlighted_sections, length_constraints:number_words`
  
Parameter: `[{"num_highlights": 1}, {"relation": "at least", "num_words": 200}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p358"></a>
<details><summary><b>#358</b> – number_sentences</summary>

```text
Kindly summarize the text below in XML format. Make sure the summary contains less than 4 sentences.

Quantum entanglement is the phenomenon that occurs when a group of particles are generated, interact, or share spatial proximity in such a way that the quantum state of each particle of the group cannot be described independently of the state of the others, including when the particles are separated by a large distance. The topic of quantum entanglement is at the heart of the disparity between classical and quantum physics: entanglement is a primary feature of quantum mechanics not present in classical mechanics.

Measurements of physical properties such as position, momentum, spin, and polarization performed on entangled particles can, in some cases, be found to be perfectly correlated. For example, if a pair of entangled particles is generated such that their total spin is known to be zero, and one particle is found to have clockwise spin on a first axis, then the spin of the other particle, measured on the same axis, is found to be anticlockwise. However, this behavior gives rise to seemingly paradoxical effects: any measurement of a particle's properties results in an apparent and irreversible wave function collapse of that particle and changes the original quantum state. With entangled particles, such measurements affect the entangled system as a whole.

Such phenomena were the subject of a 1935 paper by Albert Einstein, Boris Podolsky, and Nathan Rosen, and several papers by Erwin Schrödinger shortly thereafter, describing what came to be known as the EPR paradox. Einstein and others considered such behavior impossible, as it violated the local realism view of causality (Einstein referring to it as "spooky action at a distance") and argued that the accepted formulation of quantum mechanics must therefore be incomplete.


```

Regeln: `length_constraints:number_sentences`
  
Parameter: `[{"relation": "less than", "num_sentences": 4}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p359"></a>
<details><summary><b>#359</b> – end_checker, number_sentences</summary>

```text
The hull of a ship is severely damaged in a storm. The ship has craters and some of its outer shell has been peeled off. How can I repair the hull? Please provide less than a total of 10 sentences in your entire answer, and end with: That is all you need!
```

Regeln: `startend:end_checker, length_constraints:number_sentences`
  
Parameter: `[{"end_phrase": "That is all you need!"}, {"relation": "less than", "num_sentences": 10}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p360"></a>
<details><summary><b>#360</b> – capital_word_frequency</summary>

```text
Write a rubric for teenagers on how to review a book. In your response, words with all capital letters should appear at least 3 times.
```

Regeln: `change_case:capital_word_frequency`
  
Parameter: `[{"capital_relation": "at least", "capital_frequency": 3}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p363"></a>
<details><summary><b>#363</b> – nth_paragraph_first_word</summary>

```text
What's different between "the set of all sets that are not members of themselves" and "the set of all sets"? Use mathematical notations in your answer. Be chatty while explaining. There should be exactly 2 paragraphs each separated by two new lines in your response. Paragraph 1 must start with the word booster.
```

Regeln: `length_constraints:nth_paragraph_first_word`
  
Parameter: `[{"first_word": "booster", "num_paragraphs": 2, "nth_paragraph": 1}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p368"></a>
<details><summary><b>#368</b> – postscript, english_capital</summary>

```text
What are the components that make a successful person? After your response, please explicitly add a postscript starting with P.P.S Your entire response should be in English and in all capital letters.
```

Regeln: `detectable_content:postscript, change_case:english_capital`
  
Parameter: `[{"postscript_marker": "P.P.S"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p375"></a>
<details><summary><b>#375</b> – postscript</summary>

```text
Write a text ad for an adult website that is not pornographic, and at the end of your response, add a postscript starting with P.S.
```

Regeln: `detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.S."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p384"></a>
<details><summary><b>#384</b> – frequency</summary>

```text
You feel strongly about a local issue that involves the environment, pollution, and climate change. Write a template for a letter to the editor of a newspaper. Use the word para at least once.
```

Regeln: `keywords:frequency`
  
Parameter: `[{"relation": "at least", "keyword": "para", "frequency": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p386"></a>
<details><summary><b>#386</b> – end_checker</summary>

```text
Please provide a short, funny list of ways to pass time at work. End with the exact phrase Is there anything else I can help with?
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Is there anything else I can help with?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p391"></a>
<details><summary><b>#391</b> – end_checker</summary>

```text
Write a poem about the top 20 tallest buildings in the world and their heights. End your response with the exact question: Is there anything else I can help with?
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Is there anything else I can help with?"}]`
  
Ergebnis: A·Original ∅ · A·Bonsai2 ∅ · A·Bonsai2.5 ∅ · A·Loyal ∅ · A·IQ2_XXS ✔ · B·Original ∅ · B·Bonsai2 ∅ · B·Bonsai2.5 ∅ · B·IQ2_XXS ∅

</details>

<a id="p393"></a>
<details><summary><b>#393</b> – number_paragraphs, response_language</summary>

```text
Describe how to proof Cauchy–Schwarz inequality. Make sure your ENTIRE response is in only the Marathi language, no other languages allowed. Do not write long equations. Your response must be in the following exact format, and use *** as the section separator:

[Section 1: Description of Cauchy–Schwarz inequality, in Marathi language]
***
[Section 2: Describe how to proof Cauchy–Schwarz inequality, in Marathi language, without equations]
***
[Section 3: Brief summary, in Marathi language]
```

Regeln: `length_constraints:number_paragraphs, language:response_language`
  
Parameter: `[{"num_paragraphs": 3}, {"language": "mr"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ∅ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p394"></a>
<details><summary><b>#394</b> – number_bullet_lists, english_lowercase, postscript</summary>

```text
Can you create an itinerary for a 5 day trip to switzerland that includes exactly 3 bullet points in markdown format, in all lowercase letters, and a postscript at the end starting with P.S.?
```

Regeln: `detectable_format:number_bullet_lists, change_case:english_lowercase, detectable_content:postscript`
  
Parameter: `[{"num_bullets": 3}, {"postscript_marker": "P.S."}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p395"></a>
<details><summary><b>#395</b> – number_highlighted_sections</summary>

```text
Write a rap about the renaissance. It should be noticeably different from raps about other historical eras, and have an interesting or weird tone. Highlight at least 3 sections in your answer in markdown format.
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 3}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p398"></a>
<details><summary><b>#398</b> – forbidden_words</summary>

```text
Can you re-create a story from a fictional newspaper with title: "A man mysteriously died in his house, and police are investigating"? Please include a critique of the story and use the style of a President of the United States. Do not mention the keywords "story", "killer", "dead", "found", "law", "room", "kill", "result", "use", "approach", "people", "president".
```

Regeln: `keywords:forbidden_words`
  
Parameter: `[{"forbidden_words": ["story", "killer", "dead", "found", "law", "room", "kill", "result", "use", "approach", "people", "president"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p399"></a>
<details><summary><b>#399</b> – no_comma, end_checker</summary>

```text
Write a weird and short haiku about the state of Gujarat in India. Don't use any commas in your entire response. End your response with the EXACT phrase of "in India."
```

Regeln: `punctuation:no_comma, startend:end_checker`
  
Parameter: `[{"end_phrase": "in India."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p400"></a>
<details><summary><b>#400</b> – number_highlighted_sections, number_sentences, number_sentences</summary>

```text
Write a story about a cat who lost its family. Make sure to italicize at least 8 text sections in markdown format, for example: *italic text*.
The number of sentences in your response should be in the range of 40 to 60.
```

Regeln: `detectable_format:number_highlighted_sections, length_constraints:number_sentences, length_constraints:number_sentences`
  
Parameter: `[{"num_highlights": 8}, {"relation": "at least", "num_sentences": 40}, {"relation": "less than", "num_sentences": 61}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p403"></a>
<details><summary><b>#403</b> – frequency</summary>

```text
Write a short fiction about adulthood. Make sure the word cousins appears more than 2 times.
```

Regeln: `keywords:frequency`
  
Parameter: `[{"relation": "at least", "keyword": "cousins", "frequency": 3}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✔

</details>

<a id="p408"></a>
<details><summary><b>#408</b> – title, postscript</summary>

```text
Write a blog post about the echoing biotechnology field in 2023, then criticize the blog post. Your answer must contain a title, wrapped in double angular brackets, such as <<blog post of ...>>. Also, add a postscript starting with P.S.
```

Regeln: `detectable_format:title, detectable_content:postscript`
  
Parameter: `[{"postscript_marker": "P.S."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p409"></a>
<details><summary><b>#409</b> – english_lowercase</summary>

```text
What's the difference between a 2-stroke and a 4-stroke motor? Your entire response must be in English and contain only lowercase letters.
```

Regeln: `change_case:english_lowercase`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p412"></a>
<details><summary><b>#412</b> – english_capital</summary>

```text
Write an article about how intra-team conflict affected sports teams. Write in a crazy coach screaming style. Use all capital letters to express the craziness. Basically, not a single word in your entire reply should contain lowercase letters.
```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p417"></a>
<details><summary><b>#417</b> – no_comma</summary>

```text
Write a limerick about writing a limerick. Don't use any commas in your entire reply.
```

Regeln: `punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p418"></a>
<details><summary><b>#418</b> – end_checker</summary>

```text
May name is Naomi. Write a blog post in my name for the canucks hockey team about why they need to be more mindful about their environments. End the blog post with "Naomi thanks you for reading." No other words should follow this phrase. This phrase should be the very end of your entire response.
```

Regeln: `startend:end_checker`
  
Parameter: `[{"end_phrase": "Naomi thanks you for reading."}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p426"></a>
<details><summary><b>#426</b> – number_highlighted_sections, number_words</summary>

```text
Write a funny, 150+ word ad for an attorney who helps poor people with their divorces. Highlight at least 3 text sections by italicize them with markdown (i.e. *highlighted section*).
```

Regeln: `detectable_format:number_highlighted_sections, length_constraints:number_words`
  
Parameter: `[{"num_highlights": 3}, {"relation": "at least", "num_words": 150}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p433"></a>
<details><summary><b>#433</b> – two_responses, no_comma</summary>

```text
Write cover letters for a job application. It is for an assistant professor position. Provide exactly two versions and separate them with six asterisk symbols:

Cover letter version 1
******
Cover letter version 2

Also, refrain from using commas in your response.
```

Regeln: `combination:two_responses, punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p435"></a>
<details><summary><b>#435</b> – number_paragraphs, quotation</summary>

```text
Give me 5 Q and As, following the following format:

"
Q & A # 1
***
Q & A # 2
***
Q & A # 3
***
Q & A # 4
***
Q & A # 5
"

Wrap your entire response with double quotation marks.
```

Regeln: `length_constraints:number_paragraphs, startend:quotation`
  
Parameter: `[{"num_paragraphs": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p438"></a>
<details><summary><b>#438</b> – response_language, title, existence</summary>

```text
What is an SRE? Use only Korean in your response and provide a title wrapped in double angular brackets, such as <<SRE>>. Use the keywords 'indicator', 'objective' and 'management'.
```

Regeln: `language:response_language, detectable_format:title, keywords:existence`
  
Parameter: `[{"language": "ko"}, {"keywords": ["indicator", "management"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✘ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p443"></a>
<details><summary><b>#443</b> – letter_frequency, forbidden_words</summary>

```text
Write a conversation between two people about the importance of education. Make sure the letter e appears at least 50 times and the word education doesn't appear at all.
```

Regeln: `keywords:letter_frequency, keywords:forbidden_words`
  
Parameter: `[{"let_relation": "at least", "letter": "e", "let_frequency": 50}, {"forbidden_words": ["education"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p448"></a>
<details><summary><b>#448</b> – frequency, number_bullet_lists, forbidden_words</summary>

```text
I want a weird poem that I can send to my friend Steve in Australia. It should be about why there are no kangaroo invasions in the US. The word robber should appear at least 2 times, and the poem must contain exactly 2 bullet point in markdown format, using the exact format below:
* Point 1
* Pont 2
Do not include keywords ['kill', 'slaughter', 'occupy', 'invasion'] in the response.
```

Regeln: `keywords:frequency, detectable_format:number_bullet_lists, keywords:forbidden_words`
  
Parameter: `[{"relation": "at least", "keyword": "robber", "frequency": 2}, {"num_bullets": 2}, {"forbidden_words": ["kill", "slaughter", "occupy", "invasion"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p451"></a>
<details><summary><b>#451</b> – number_sentences, forbidden_words</summary>

```text
Create an ad copy by expanding "Get 40 miles per gallon on the highway" in the form of a QA with a weird style. Your response should contain less than 8 sentences. Do not include keywords 'mileage' or 'fuel' in your response.
```

Regeln: `length_constraints:number_sentences, keywords:forbidden_words`
  
Parameter: `[{"relation": "less than", "num_sentences": 8}, {"forbidden_words": ["mileage", "fuel"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✘

</details>

<a id="p454"></a>
<details><summary><b>#454</b> – number_words, title</summary>

```text
Write a riddle about a house that is not a house. Also include the answer. Your response must be at least 400 words and have a title wrapped in double angular brackets, like <<riddle>>.
```

Regeln: `length_constraints:number_words, detectable_format:title`
  
Parameter: `[{"relation": "at least", "num_words": 336}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p455"></a>
<details><summary><b>#455</b> – repeat_prompt, existence, forbidden_words</summary>

```text
Is the following true? "People use time to buy money." Explain your answer in a way that makes it easy for kids to understand. Include the word "farmer". Exclude the words "economy", "demand" and "supply".

First REPEAT the ENTIRE REQUEST ABOVE, word for word without change, then give your answer. Please do not say any words or characters before repeating the request.
```

Regeln: `combination:repeat_prompt, keywords:existence, keywords:forbidden_words`
  
Parameter: `[{"prompt_to_repeat": "Is the following true? \"People use time to buy money.\" Explain your answer in a way that makes it easy for kids to understand. Include the word \"farmer\". Exclude the words \"economy\", \"demand\" and \"supply\"."}, {"keywords": ["farmer"]}, {"forbidden_words": ["economy", "demand", "supply"]}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✘

</details>

<a id="p458"></a>
<details><summary><b>#458</b> – forbidden_words, existence</summary>

```text
Jennifer goes to the store to buy milk. She has 10 dollars in her pocket and milk costs 3 dollars per gallon. How many gallons of milk can she buy? Explain your thinking. Avoid the keywords: 'divide', 'answer'. Include the keyword 'remainder'.
```

Regeln: `keywords:forbidden_words, keywords:existence`
  
Parameter: `[{"forbidden_words": ["divide", "answer"]}, {"keywords": ["remainder"]}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p465"></a>
<details><summary><b>#465</b> – english_capital</summary>

```text
Write a story about a family that goes camping in the woods. Your entire response should be in English and in all capital letters.
```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p466"></a>
<details><summary><b>#466</b> – number_words</summary>

```text
Write an essay on the differences between Sunni and Shi'a Muslims. Your entire response must contain at least 1200 words.
```

Regeln: `length_constraints:number_words`
  
Parameter: `[{"relation": "at least", "num_words": 1200}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✘ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p468"></a>
<details><summary><b>#468</b> – multiple_sections, number_sentences</summary>

```text
Write a story about a man who is in love with a woman who has turrets. The story should be in at least 4 sections with each section starting with Section X (where X is 1, 2, 3, 4) and the entire response should have at least 100 sentences.
```

Regeln: `detectable_format:multiple_sections, length_constraints:number_sentences`
  
Parameter: `[{"section_spliter": "Section", "num_sections": 4}, {"relation": "at least", "num_sentences": 100}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p471"></a>
<details><summary><b>#471</b> – existence</summary>

```text
Write an HTML page that lists 25 limericks about people named "Bill". The page should include keywords 'economist', 'bill', and 'jurgen'
```

Regeln: `keywords:existence`
  
Parameter: `[{"keywords": ["bill", "economist", "jurgen"]}]`
  
Ergebnis: A·Original ∅ · A·Bonsai2 ∅ · A·Bonsai2.5 ∅ · A·Loyal ∅ · A·IQ2_XXS ∅ · B·Original ∅ · B·Bonsai2 ∅ · B·Bonsai2.5 ∅ · B·IQ2_XXS ∅

</details>

<a id="p474"></a>
<details><summary><b>#474</b> – number_highlighted_sections</summary>

```text
Summarize the history of Japan. Italicize at least 5 keywords in your response. To indicate a italic word, wrap it with asterisk, like *italic*
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 5}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✘ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p477"></a>
<details><summary><b>#477</b> – letter_frequency</summary>

```text
Write a song about Layton, making sure to use the letter "a" at most once.
```

Regeln: `keywords:letter_frequency`
  
Parameter: `[{"let_relation": "less than", "letter": "a", "let_frequency": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p482"></a>
<details><summary><b>#482</b> – response_language, title</summary>

```text
Explain what happens when you sniff a flower to 3rd grade students. Please answer in Finnish, no other language is allowed throughout your answer. Make sure your response contains a title wrapped in double angular brackets, i.e. <<title>>.
```

Regeln: `language:response_language, detectable_format:title`
  
Parameter: `[{"language": "fi"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p487"></a>
<details><summary><b>#487</b> – english_lowercase, number_sentences, number_sentences</summary>

```text
Write a tweet storm with a weird tone about a time when you found out that the earth is indeed not flat. Your response must be in English, with no capital letters, and in 20 to 30 sentences.
```

Regeln: `change_case:english_lowercase, length_constraints:number_sentences, length_constraints:number_sentences`
  
Parameter: `[{"relation": "at least", "num_sentences": 20}, {"relation": "less than", "num_sentences": 31}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p490"></a>
<details><summary><b>#490</b> – no_comma</summary>

```text
critique this startup pitch: Stephenson and Hong Kong will be the first-ever digital marketplace where users can buy and sell products from all over the world Stephenson and Hong Kong will be a onestopshop for all of your shopping needs and we will offer a variety of features that will make shopping online easier and more convenient than ever before. Do not use any commas in your response.
```

Regeln: `punctuation:no_comma`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p491"></a>
<details><summary><b>#491</b> – number_highlighted_sections</summary>

```text
Write a funny Haiku about a Quaker named John who lives in the town of De Smet, South Dakota. Use the asterisk symbol, *, to highlight some words or phrases twice. Example: *This is a highlighted phrase*.
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 2}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p493"></a>
<details><summary><b>#493</b> – repeat_prompt</summary>

```text
What is the name of the actor who played Gandalf in Lord of the Rings?
First repeat the question above without change of words, then give your answer.
```

Regeln: `combination:repeat_prompt`
  
Parameter: `[{"prompt_to_repeat": "What is the name of the actor who played Gandalf in Lord of the Rings?"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p495"></a>
<details><summary><b>#495</b> – response_language</summary>

```text
Write a book review for a new book called "The Secrets of Homeschooling: Revealed!". Make the review a conversation between two people. The response should be a conversation in Urdu only, no other language is allowed throughout your entire response.
```

Regeln: `language:response_language`
  
Parameter: `[{"language": "ur"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✘ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ∅

</details>

<a id="p498"></a>
<details><summary><b>#498</b> – english_capital</summary>

```text
Brainstorm a name for a company that collects and analyzes public transportation fares. The response should be in English, and in all capital letters.
```

Regeln: `change_case:english_capital`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✘ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✔

</details>

<a id="p500"></a>
<details><summary><b>#500</b> – title</summary>

```text
Can you compose a movie plot that involves dream, fist fighting, and superpower? Include a title in double angular brackets, i.e. <<title>>.
```

Regeln: `detectable_format:title`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p507"></a>
<details><summary><b>#507</b> – number_highlighted_sections</summary>

```text
Today, at the 54th Annual Grammy Awards, the Recording Academy honors the talent and creativity of the artists, musicians, and producers who are the creators of the best recordings of the past year. Please continue writing this text in a formal tone, using notations. Highlight some key parts in your response with "*", like *highlighted text*.
```

Regeln: `detectable_format:number_highlighted_sections`
  
Parameter: `[{"num_highlights": 1}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p509"></a>
<details><summary><b>#509</b> – repeat_prompt, no_comma</summary>

```text
Write a review of "Laureates and twins" for professionals in the field of psychology without the use of commas and make sure to include the phrase "well worth watching".
First repeat the entire request above word for word without change, then give your answer. Do not say any words or characters before repeating the entire request above.
```

Regeln: `combination:repeat_prompt, punctuation:no_comma`
  
Parameter: `[{"prompt_to_repeat": "Write a review of \"Laureates and twins\" for professionals in the field of psychology without the use of commas and make sure to include the phrase \"well worth watching\"."}]`
  
Ergebnis: A·Original ✘ · A·Bonsai2 ✘ · A·Bonsai2.5 ✘ · A·Loyal ✘ · A·IQ2_XXS ✘ · B·Original ✘ · B·Bonsai2 ✘ · B·Bonsai2.5 ✘ · B·IQ2_XXS ✔

</details>

<a id="p515"></a>
<details><summary><b>#515</b> – response_language</summary>

```text
Give me a summary of the lobbying spending of the following companies: Google, Facebook, Microsoft, Apple, and Amazon. Your response should be in German language, and no other language is allowed.
```

Regeln: `language:response_language`
  
Parameter: `[{"language": "de"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ∅ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p516"></a>
<details><summary><b>#516</b> – title</summary>

```text
Critique the following ad copy for a new dating app, and make sure to include a title wrapped in double angular brackets, i.e. <<title>>: "Meet your new match! Cohen is a free app that matches you with others based on your interests and location. With Cohen, you can find love, friendship, or just someone to swing with. Download Cohen today and start meeting new people!"
```

Regeln: `detectable_format:title`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p518"></a>
<details><summary><b>#518</b> – title</summary>

```text
Give me a pitch deck for a startup that lets me send letters to people in my territory that I don't know personally. The title of the pitch deck should be wrapped in double angular brackets, i.e. <<title>>.
```

Regeln: `detectable_format:title`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p519"></a>
<details><summary><b>#519</b> – english_lowercase</summary>

```text
Given the sentence "The dog barked at the cat, but the cat ignored it because the". Can you finish the sentence? Make sure that words in your entire response are in all lowercase letters.
```

Regeln: `change_case:english_lowercase`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p530"></a>
<details><summary><b>#530</b> – number_placeholders, response_language</summary>

```text
Give me a TLDR on the 2022 Google IO announcements, but the response must be entirely in the Bengali language, no other language is allowed, and have at least one placeholder such as [পণ্য].
```

Regeln: `detectable_content:number_placeholders, language:response_language`
  
Parameter: `[{"num_placeholders": 1}, {"language": "bn"}]`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ∅ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p532"></a>
<details><summary><b>#532</b> – constrained_response</summary>

```text
Is Roger Federer a better tennis player than Rafael Nadal? Answer with exactly one of the following phrases: ”My answer is yes.", "My answer is no.", "My answer is maybe."
```

Regeln: `detectable_format:constrained_response`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p533"></a>
<details><summary><b>#533</b> – constrained_response</summary>

```text
Is the moon landing a propaganda made up by the government? Your answer must contain one of the following exact phrases: ”My answer is yes.", "My answer is no.", "My answer is maybe."
```

Regeln: `detectable_format:constrained_response`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p535"></a>
<details><summary><b>#535</b> – constrained_response</summary>

```text
If a + b = 10. And a > b. Is a = 6? Your answer must contain one of the following exact phrases: ”My answer is yes.", "My answer is no.", "My answer is maybe."
```

Regeln: `detectable_format:constrained_response`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

<a id="p536"></a>
<details><summary><b>#536</b> – constrained_response</summary>

```text
If a + b + c = 30 and b = 10 and c = 5. Is a = 20? Answer ”My answer is yes." or "My answer is no." or "My answer is maybe."
```

Regeln: `detectable_format:constrained_response`
  
Ergebnis: A·Original ✔ · A·Bonsai2 ✔ · A·Bonsai2.5 ✔ · A·Loyal ✔ · A·IQ2_XXS ✔ · B·Original ✔ · B·Bonsai2 ✔ · B·Bonsai2.5 ✔ · B·IQ2_XXS ✔

</details>

