# Contexte du post LinkedIn Outreach Team (Expandi)

Fichier unique pour travailler le post et le design dans Claude Code.
Le texte du post est en anglais. Les titres de ce brief sont en français.

> **MISE À JOUR du 4 décembre 2026 (Madrid).** Le post a été publié le 3 décembre à 14h32 avec **12 bots** (pas 6). Le texte exact, le mot-clé (**TEAM**) et la liste sont dans `post/published-2026-12-03.md`. Le repo contient maintenant les 12 bots dans l'ordre du post (`bots/01-ad-radar` à `bots/12-crm-logger`). Le reste de ce fichier décrit la version à 6 bots (draft v3): les noms "Warm-up", "Multichannel Relay" et "Reply Handler" n'existent plus comme bots. Warm-up est devenu la skill `warm-before-connect` du Copywriter et `linkedin-safe-limits` est dans Campaign QA. Les skills Expandi à référencer sont maintenant dans `shared/expandi-skills.md`. Version Grok Bot prête à importer: `grok-bot/`.

Compte: Julien Lieben (ColdIQ). Post en anglais. Brief et iterations en français.
Statut au 2 décembre 2026 (heure de Madrid): draft v3 prêt, repo des 6 bots prêt en local, visuels générés rejetés. Julien design et itère ici (Claude Code / Paper). Rien n'a été posté ni poussé sur GitHub.

Ouvre aussi:
- `post/v3.md` : le draft final, tout seul
- `README.md` : install des bots
- `shared/benchmarks.md` et `shared/handoff-schema.md`
- `bots/` : instructions et skills de chaque bot

---

## 1. Objectif et angle

Créer un post LinkedIn (compte Julien) sur une **équipe de Grok Bots spécialisés** pour le LinkedIn outreach, construite avec les données d'Expandi (partenaire ColdIQ actif). Mentionner Expandi dans les 3 premières lignes compte comme placement contrat, de façon naturelle, sans sonner comme une pub.

Ce ne sont **pas des skills**. Julien, le 2 décembre (t23u / t28u plus tard pour le contexte Claude Code):

> Le truc, c'est que c'est pas vraiment des skills, c'est plutôt des bots. Moi j'aimerais plutôt qu'on parle de bots qui sont spécialisés dans certains aspects. Si maintenant on avait un bot ColdIQ + Expandi qui va profiler les différents profils et qui va te trouver les gens, et puis après on aura un bot copywriter basé sur les 100 000 trucs d'Expandi. Le copywriter, il va t'expliquer comment écrire les emails. Ensuite le follow-up. Tu vois ce que je veux dire un peu: spécialiser les sortes de bots qui vont aller envoyer des sortes de messages.

Lecture de cette intention:
- Un bot = un job dans le pipeline, pas un pack "orchestrateur + sous-skills".
- Profiler (ColdIQ x Expandi) trouve et score les gens.
- Copywriter, entraîné sur les 100,000+ conversations Expandi, écrit les **messages LinkedIn** (Julien a dit "emails" de façon un peu générique; les stats Expandi utilisées portent sur le LinkedIn outreach; l'email est le job du Multichannel Relay).
- Puis le follow-up, et les autres bots du même principe.
- Le giveaway: des **templates de bots partageables** (Grok Bot permet de partager un bot), pas un `npx skills add` seul. Le repo GitHub / la commande d'install peut aller dans le **premier commentaire**, jamais dans le corps du post.

Historique court:
- v1/v2 parlaient d'un lead magnet "The LinkedIn Outreach Strategist" (master skill + 7 sous-skills). Julien a recalé cet angle.
- v3 = équipe de 6 bots, format liste de Jules. C'est le draft à partir duquel designer.

---

## 2. Format de référence: Jules Triolo

Jules Triolo, Marketing Engineer @ColdIQ (collègue). Ne pas remixer un format d'équipier sans le dire: c'est dit ici. Ne pas poster la 4e déclinaison "Grok Bot + visuel système animé + comment KEYWORD" de la même boîte tant que son post hiring n'a pas refroidi.

Liens courts d'origine:
- https://lnkd.in/p/dyueg25R
- https://lnkd.in/p/eWvgsuXg
- https://lnkd.in/p/eAubmX6x

Posts résolus:

| Post | Publié (heure de Madrid) | Engagement au moment du teardown | Lien |
|---|---|---|---|
| Sales | lundi 23 nov. 2026, 13:05 | 249 réactions, 140 commentaires, 10,2x sa médiane | https://www.linkedin.com/posts/julestriolo_grok-bot-is-making-sales-stupidly-easy-activity-7530602316190736385-dI-7 |
| Marketing | vendredi 27 nov. 2026, 11:33 | 143 likes, 140 commentaires, 6,2x | https://www.linkedin.com/posts/julestriolo_grok-bot-is-making-marketing-ridiculously-activity-7532028772557049857-RxeK |
| Hiring | mardi 1er déc. 2026, 11:27 | 131 réactions, 75 commentaires (encore en montée à l'époque du draft) | https://www.linkedin.com/posts/julestriolo_grok-bot-made-hiring-stupidly-easy-copy-activity-7533476912971595776-9ngU |

Squelette du texte (à réutiliser, pas les phrases):
1. Hook: `Grok Bot is making / made [sales | marketing | Hiring] stupidly/ridiculously easy.` (6-7 mots, le tool agit).
2. Ligne 2: `Steal / Copy this entire [funnel | growth system | agentic framework] ([automated end-to-end | 100% on autopilot | for free]).`
3. Contraste: les équipes sautent encore d'un onglet à l'autre.
4. Promesse: one chat / one agent per job.
5. Liste numérotée `1) Name (Tool x Tool)` + une ligne de job. Marketing/hiring ~5-6 items, ~246-248 mots. Sales = 17 agents, 326 mots (trop long pour nous).
6. Close: "[Function] is about to look very different…" Pas de "Comment X" dans le texte. Pas de lien, pas de hashtag.

Visuel:
- GIF animé 1080x1350 (4:5), pas un carrousel PDF.
- Fond clair off-white, gros titre noir en haut.
- Hiring (référence A): fenêtre d'app sombre "Head of Talent", liste candidats à gauche (noms + scores), brief + boîte "First message / writer is typing…" avec Approve/Edit au centre, stats "This week" à droite, pipeline en bas (Sourced / Screened / Contacted / Replied / Interviews), pills colorées = cursors de bots (talent sourcer, profile reader, etc.).
- Sales/marketing: hub-and-spoke, agent chat au centre, outils en satellite.
- Mascottes Grok Bot: blobs/squircles doux rouge, orange, vert, bleu, rose, deux yeux ovales blancs verticaux, pas de bouche ni de jambes.
- Gros bouton orange arrondi: `Comment "HIRE" / "GROWTH" / "SDR" to get the system`. Mot-clé **uniquement sur le visuel** (règle Notion depuis août 2026: le comment-keyword dans le texte est shadow ban; chez Julien c'est quand même son plus gros levier, 50% de breakout avec vs 9% sans, donc on le met sur le design).
- Footer: photo ronde + nom/titre à gauche, logo Cold.IQ (marque orange 8 carrés + "Cold.IQ") + pill orange `+ Follow for more` à droite.
- Sur le visuel sales, le titre est parfois plus punchy que le hook (`Grok Bot for sales feels illegal.`).

Pourquoi ça casse: Grok Bot dans le hook, giveaway dès la ligne 2, liste sauvegardable, visuel animé soigné, CTA mot-clé, série reconnaissable tous les ~4 jours. Le ratio commentaires/likes est le signal (140 commentaires sur 143-249 likes).

Hook à ne pas copier: `Grok Bot is making LinkedIn outreach stupidly easy.` a été écarté (similarité 0,80 avec le hook sales de Jules, flagged near-copy). Le draft v3 passe le test overlap: 0 suite de 6 mots partagée, similarité du hook 0,44.

---

## 3. Draft v3 final (anglais)

209 mots (cible Julien 180-250; Jules marketing/hiring 246-248). Hook + ligne 2 = 121 caractères, donc largement sous les 210 du "see more".

Fichier: `post/v3.md` (identique à `post/draft.md`).

```text
I turned Grok Bot into a LinkedIn outreach team.
Steal these bot templates (built from Expandi's 100,000+ conversations).

Teams still bounce across a dozen tabs to send one DM.
With Grok Bot, each bot owns one job in the loop: find the people, warm-up, the first message, follow-ups & the email relay.

The rule is simple:
one specialized bot per job, in that order.
Each bot does that one job, then hands the prospect to the next one.

1) Profiler (ColdIQ x Expandi)
Profiles your ICP, finds and scores the people, and flags triggers like a job change.

2) Warm-up (Expandi)
Does warm actions before the connection request.
+30.2% acceptance in Expandi's data.

3) Copywriter (Expandi)
Writes the first message from Expandi's 100,000+ conversations.
Keeps it under 150 characters (+22% replies) and rewrites it from a real detail (+54.7%).
Picks the opener: a trigger (+18.2%), social selling (+19.3%), a job change (+21.5%), or a proprietary finding (+27.1%).

4) Follow-up (Expandi)
Sends 2 or more follow-ups.
+42% replies.

5) Multichannel Relay (Expandi)
Picks the thread up on email when LinkedIn goes quiet.
Multichannel lifts replies +13.8%.

6) Campaign QA (Expandi)
Scores the campaign against 20% replies, 7.5% positive replies and 33% acceptance.

That's the team, & the templates behind it.
```

Contraintes respectées dans ce texte: pas de "most", pas de tiret long, pas de hashtag, pas de domaine, pas de "Comment X", Expandi en ligne 2 (placement), mot "skills" absent.

### Score

72/100 avec visuel, prévu à 18h (heure de Madrid). Bande 65-79 (~21-27% de breakout).
70/100 s'il est posté vers 11h.

Détail du scorer (`score_post.py`): 50 de base +10 visuel +8 hook qui ouvre par I +4 créneau 17h+.
Le scorer ne voit pas le mot-clé sur le visuel. Si "Comment TEAM" était dans le texte, ça ferait +15 (87, bande ship). On ne le met pas dans le texte, à cause de la règle Notion.

### Hooks alternatifs

Ligne 2 recommandée pour les trois: `Steal these bot templates (built from Expandi's 100,000+ conversations).`

1. **Recommandé (celui du v3):** I turned Grok Bot into a LinkedIn outreach team. (+15 hook_rank, I-open pour le score du post, claim maintenant littéral.)
2. I built a LinkedIn outreach team inside Grok Bot. (+15, très proche.)
3. I just shipped a LinkedIn outreach team in Grok Bot. (+19, meilleur hook_rank grâce à "just shipped".) **Caveat d'honnêteté:** à n'utiliser que lorsque les templates existent vraiment et sont partageables (repo public, ou partage Grok Bot en place). Avant ça, le hook ment.

Autres options dans `post/hooks-v3.md`. Écarté: le near-copy "stupidly easy".

---

## 4. Les 6 bots, plus un 7e proposé

Pipeline: Profiler -> Warm-up -> Copywriter -> **validation humaine** -> Follow-up -> (si pas de réponse) Multichannel Relay -> Campaign QA.
Campaign QA intervient aussi en preflight, avant l'approbation, sur les brouillons.

**Règle d'or: aucun bot n'envoie.** Copywriter, Follow-up, Relay (et le 7e s'il existe) produisent des drafts avec `approval.status: pending`. Un humain passe à `approved` avant tout envoi, depuis son propre outil LinkedIn / inbox. QA vérifie, il n'approuve pas.

Le handoff est un enregistrement YAML unique, défini dans `shared/handoff-schema.md`. Chaque bot lit tout le record et n'écrit que son bloc.

| # | Bot | Job | Inputs | Outputs |
|---|---|---|---|---|
| 1 | Profiler (ColdIQ x Expandi) `bots/01-profiler/` | ICP étroit, trouve et score les gens, flags les triggers (job change, hiring, post). Style ColdIQ (ICP + signaux), préparation pour exécution dans Expandi ou un autre outil. Pas d'intégration inventée. | Offre, ICP ou brief, candidats (URLs, texte de profil, liste) | Record `stage: profiled` (fit 0-100, signaux sourcés, 1-3 angles) |
| 2 | Warm-up `bots/02-warm-up/` | Planifie 2-4 actions de chauffe avant la connexion. Protège le compte. | Records `profiled` + état du compte LinkedIn | Plan jour par jour, `warmup.ready`, `stage: ready_to_connect` |
| 3 | Copywriter `bots/03-copywriter/` | Écrit le premier DM LinkedIn (<150 caractères), un détail réel, un des 4 openers. | Records prêts, offre, voix de l'utilisateur si dispo | `copy` block, drafts, `approval: pending` |
| 4 | Follow-up `bots/04-follow-up/` | Au moins 2 relances, chacune avec un angle nouveau. Stop à la première réponse. | Record `approved` / `contacted`, date d'envoi, statut de réponse | `followups[]` avec angles et drafts pending |
| 5 | Multichannel Relay `bots/05-multichannel-relay/` | Passe à l'email quand LinkedIn se tait. Écrit le mail uniquement. | `stage: relay`, raison, historique LinkedIn, email obtenu légitimement | `relay` (sujet <6 mots, body <80 mots, opt-out), pending |
| 6 | Campaign QA `bots/06-campaign-qa/` | Preflight des messages + scorecard vs cibles. Un levier à la fois. | Drafts, ou comptes de campagne | `pass` / `fix`, ou table taux vs cibles + prochain test |

### 7e bot proposé: Reply Handler (pas encore dans le post ni le repo)

Pas dans le v3. Le Campaign QA ne rédige volontairement pas les réponses (ce n'était pas dans le brief). Un 7e bot collerait à "spécialiser les bots qui envoient des sortes de messages" et aux skills inbox d'Expandi.

- **Job:** classer les réponses (interested / objection / question / not-interested / needs-human) et rédiger une réponse, toujours en attente d'approbation humaine. Ne jamais envoyer tout seul.
- **Inputs:** thread, record du prospect, historique de campagne, offre.
- **Outputs:** sentiment + citation, draft de réponse, `approval: pending`. Une réponse sur un canal met l'autre en pause.
- **Skills Expandi à référencer (pas à copier):** [Sort Every Unread Reply by Sentiment](https://expandi.io/skills/inbox-triage/), [Draft Replies You Approve Before Sending](https://expandi.io/skills/reply-copilot/).
- **Décision ouverte:** l'ajouter au repo et éventuellement au post (qui passerait à 7 items, un peu plus long), ou le garder pour une v2 du giveaway. Si on l'ajoute au post, recalculer le word count et le score.

---

## 5. Stats Expandi (les seules autorisées)

Source unique: le post / l'étude Expandi **"How to do LinkedIn Outreach like the top 1%"**, basé sur **100,000+ conversations**. Ne pas mélanger avec le rapport H2 2026 (13,2M de connection requests, taux différents, longueur de message 151-200 caractères, etc.). Ces chiffres-là ne vont pas dans le post.

Crédit à garder (dans le post, déjà en ligne 2; dans le repo, déjà dans le README): "Stats from Expandi's study of 100,000+ LinkedIn conversations." Ne pas inventer de chiffres. Ne pas promettre ces lifts comme des résultats garantis.

| Levier | Chiffre | Bot |
|---|---|---|
| Messages < 150 caractères | +22% replies | Copywriter |
| 2 follow-ups ou plus | +42% replies | Follow-up |
| Warm actions avant de connecter | +30.2% acceptance | Warm-up |
| Messages personnalisés | +54.7% replies | Copywriter |
| Multichannel (LinkedIn + email) | +13.8% replies | Multichannel Relay |
| Opener trigger-based | +18.2% | Copywriter |
| Opener social selling | +19.3% | Copywriter |
| Opener job change | +21.5% | Copywriter |
| Opener proprietary findings | +27.1% | Copywriter |
| Cible reply rate | 20% | Campaign QA |
| Cible positive reply rate | 7.5% | Campaign QA |
| Cible connection acceptance | 33% | Campaign QA |

Les fourchettes de volume quotidien dans Warm-up (`bots/11-campaign-qa/skills/linkedin-safe-limits/SKILL.md`) sont un **conseil conservateur ColdIQ**, pas des stats Expandi et pas des limites officielles LinkedIn. À garder étiqueté comme tel.

Sophie (Expandi) a déjà signalé: ne pas appeler Expandi "a LinkedIn tool". C'est une plateforme GTM LinkedIn & Email.

---

## 6. Mapping vers les skills Expandi (référence / install, ne pas copier)

Catalogue: https://expandi.io/skills/

Licence: au moment de l'audit, pas de licence de redistribution visible. Les skills se téléchargent via un formulaire sur chaque page. **Ne pas recopier le contenu des SKILL.md Expandi dans ce repo.** Les citer, les installer depuis Expandi, éventuellement les brancher en plus des nôtres.

Conseil d'Expandi (important pour l'install): n'installer que les skills du job en cours. Des **suites de 8 skills ou moins par rôle** (SDR, agency ops, etc.) arrivent plus tard. Ce cap n'est pas arbitraire: certains agents, Codex en particulier, lisent la description de chaque skill installée au démarrage, avec un budget limité. Les 15 skills du lancement passent encore. Tout installer d'un coup, non. Pour notre équipe: chaque bot a déjà 2-3 skills à nous; si on ajoute des skills Expandi, rester dans une suite courte par bot / par rôle, pas un dump de tout le catalogue.

La plupart des skills Expandi marchent sans compte Expandi (read-only). Celles qui écrivent (draft de campagne, queue d'une réponse) ont besoin du MCP Expandi, et toute écriture demande une approbation. Elles n'activent jamais une campagne toutes seules et n'envoient jamais un message toutes seules. Ça aligne notre "human approval gate".

| Notre bot | Skills Expandi à référencer / installer (optionnel) |
|---|---|
| Transversal / setup | [Set Up Expandi the Right Way](https://expandi.io/skills/expandi-start-here/) |
| 1 Profiler | [Turn Your Website Into a GTM Playbook](https://expandi.io/skills/linkedin-gtm-playbook/), [20 LinkedIn Targeting Ideas, Ranked](https://expandi.io/skills/campaign-idea-generator/), [Build the Exact Sales Navigator Search](https://expandi.io/skills/sales-navigator-targeting/) |
| 2 Warm-up | [A Traffic Light for Every LinkedIn Seat](https://expandi.io/skills/account-safety-monitor/). "Diagnose Why a Campaign Went Quiet" est au catalogue; une autre skill le cite sous le slug `why-isnt-it-sending`. À vérifier sur https://expandi.io/skills/ avant d'écrire le lien. Coming soon côté Expandi: warm-pool revival, runway guard. |
| 3 Copywriter | [The LinkedIn Copy Rules That Never Bend](https://expandi.io/skills/linkedin-copy-rules/), [Grade Your LinkedIn Copy 0-100](https://expandi.io/skills/linkedin-message-grader/), [Write a Sequence That Reads as Personal](https://expandi.io/skills/linkedin-sequence-writer/) (partie premier message) |
| 4 Follow-up | [Write a Sequence That Reads as Personal](https://expandi.io/skills/linkedin-sequence-writer/) (l'arc complet). Coming soon: live-campaign copy doctor. |
| 5 Multichannel Relay | Moins de skills email dédiées dans le lancement. [Turn a Brief Into a Ready-to-Launch Draft](https://expandi.io/skills/campaign-architect/) et [Load Any CSV Into Expandi, Safely](https://expandi.io/skills/csv-to-campaign/) aident au lancement, y compris si le flux a une étape email. Ne pas prétendre une skill "email writer" qui n'est pas au catalogue. |
| 6 Campaign QA | [Grade Your LinkedIn Copy 0-100](https://expandi.io/skills/linkedin-message-grader/), [One Command, Full Campaign Health](https://expandi.io/skills/campaign-health-report/), [The LinkedIn Copy Rules](https://expandi.io/skills/linkedin-copy-rules/) en mode audit. "The Segment-Level Win/Loss Autopsy" est au catalogue; une skill le cite comme `campaign-retro`. À vérifier sur le catalogue avant le lien. |
| 7 Reply Handler (proposé) | [Sort Every Unread Reply by Sentiment](https://expandi.io/skills/inbox-triage/), [Draft Replies You Approve Before Sending](https://expandi.io/skills/reply-copilot/). Coming soon: pre-call briefing, CRM handoff. |

Inspirations ColdIQ (coldiq.com/skills), texte original déjà écrit dans `bots/`: linkedin-sequence, linkedin-outbound-angle, linkedin-limits-warmup, linkedin-success-factors, Hook Writer 120 caractères, plus icp-definer / list / signal skills du catalogue ColdIQ. Idem: s'inspirer, ne pas copier-coller des skills tierces sous licence unclear.

---

## 7. Brief design (pour Claude Code / Paper)

Julien design lui-même. Les visuels générés par GenerateImage ont été rejetés ("atroce"). Ne pas les réutiliser comme base de pixels. S'en servir seulement comme liste d'erreurs à éviter.

Format livrable: **GIF animé 1080x1350**, kit clair Julien (Inter, pas de graisse au-dessus de 600, titres Title Case, descripteurs en lowercase, marges min 48px). Pas un carrousel PDF. Durée 6 à 12s, sous 5 Mo, boucle, frame 1 = le design complet, pas de motion sur le body text.

Éléments obligatoires sur toutes les variations:
- Titre: le hook `I turned Grok Bot into a LinkedIn outreach team` (ou, sur le visuel seulement, la variante plus punchy `Grok Bot for LinkedIn outreach feels illegal.`).
- Les 6 bots, dans l'ordre, avec leur stat clé.
- Copywriter: aperçu d'un DM court + mention "trained on Expandi's 100,000+ conversations" ou équivalent.
- Profiler: noms ColdIQ et Expandi en **texte**. Pas de faux logo Expandi (on n'a pas de fichier logo officiel à inventer).
- Gros bouton orange: `Comment "TEAM" to get the bot templates` (ou "OUTREACH"). Mot-clé sur le visuel seulement.
- Footer: **vraie photo de Julien** (pas une face générée, pas le portrait de Jules), nom, titre à confirmer (voir décisions ouvertes), logo Cold.IQ réel (icone 8 carrés orange + "Cold.IQ"), pill `+ Follow for more`.
- Mascottes: les blobs officiels (squircles plats rouge / orange / vert / bleu / rose, deux yeux ovales blancs, pas de bouche, pas de jambes 3D).
- Pas de domaine, pas de hashtag, pas de chiffre inventé sur le visuel.

### Variation A: dashboard, comme Jules "Grok Bot made Hiring stupidly easy"

Référence: le GIF hiring de Jules (lien ci-dessus).

Fenêtre sombre "LinkedIn Outreach Team", 6 bots live. Gauche: liste de prospects (noms fictionnels + fit scores), une ligne sélectionnée. Centre: brief du prospect + boîte "First message / writer is typing…" avec Approve / Edit et un DM <150 caractères lisible, sans faute. Droite: stats "This week". Bas: pipeline Found / Warmed / Messaged / Followed up / Replied. Six pills-cursors: profiler, warm-up, copywriter, follow-up, multichannel, campaign QA. Mascottes qui dépassent du cadre de la fenêtre. Animation: le copywriter tape, les counts bougent, les pills s'allument.

### Variation B: château, comme Michel "Grok Bot for GTM: The Army of AI Agents", avec logo LinkedIn

Référence: le visuel château de Michel Lieben.

Même style isométrique terracotta / ciel bleu / soleil, mais c'est une forteresse LinkedIn outreach. Drapeau bleu LinkedIn "in" (simple, reconnaissable) sur le donjon, quelques fanions bleus. Titre: `Grok Bot for LinkedIn: The Outreach Army`. Ligne: `Built from Expandi's 100,000+ conversations`. Six callouts numérotés, un par bot, avec la stat. Blobs aux bureaux dans les cours, en train d'envoyer des DM. Même bouton et footer Julien. Animation: les bots tapent, un DM / un paper plane, les callouts apparaissent.

### Autres layouts possibles (si A/B trop serrés sur mobile)

- Pipeline gauche-droite, 6 cartes, un chip prospect qui avance, chaque bot s'allume.
- Hub-and-spoke façon sales/marketing de Jules: chat "Outreach Team" au centre, les 6 bots en satellite (pas 17 outils).
- Tapisserie / convoyeur: une fiche prospect descend le long de 6 stations-bots (l'idée de la variation C générée; l'idée est bonne, l'exécution IA non).

### Ce qui a foiré sur les visuels générés (à ne pas reproduire)

Julien les a rejetés et préfère designer dans Claude Code / Paper. Problèmes concrets:
- Qualité globale trop "AI", très en dessous de Jules et Michel.
- Typo et UI parfois cassées au premier jet (tags illisibles dans le brief; "Phaser" au lieu de "Profiler" sur un callout).
- Photo du footer **générée**, pas le vrai Julien, et trop ressemblante à Jules sur les variations dashboard/château. Inacceptable sur un post à son nom.
- Titre du footer calé sur "Co-founder at ColdIQ" alors que le guide de voix le décrit comme GTM & Partnerships, frère de Michel, arrivé en octobre 2024, pas fondateur. À trancher avant le visuel final.
- Mascottes parfois trop 3D / trop rondes, avec une "bouche", au lieu des squircles plats de la marque.
- Format natif 3:4 puis recadré en 4:5, visuels statiques (JPEG/PNG), pas un GIF animé 1080x1350.
- Pas faits dans le kit ColdIQ (Inter, tokens, header/footer de marque intacts).
- Ne pas prendre ces PNG comme référence de pixels. Prendre Jules (hiring) et Michel (château) comme seules références visuelles.

Les fichiers rejetés sont restés hors de ce repo (`content-machine/drafts/.../visuals/`), volontairement, pour ne pas polluer Claude Code.

---

## 8. Timing, logistique, décisions ouvertes

**Timing.** Le post hiring de Jules est sorti le 1er décembre 2026 à 11:27 (heure de Madrid). Au 2 décembre, il est encore frais. Attendre la fin de semaine ou la semaine suivante. Viser ~18h (heure de Madrid): +4 sur le score vs +2 pour 9h-12h. Jules a pourtant cassé en matin; le créneau du soir reste le plus porteur dans nos data.

**Avant de poster, il faut:**
- Que le repo soit **public** (ou que les templates Grok Bot soient vraiment partageables). Sinon le giveaway est mensonger, et le hook "I just shipped" l'est encore plus.
- Le visuel final, animé, avec la vraie photo de Julien et le titre de footer tranché.
- Le mot-clé sur le visuel seulement.
- Le lien / la commande d'install dans le **premier commentaire**, pas dans le corps. Une fois le repo poussé, ajouter au README et au commentaire une ligne du type `npx skills add <org>/<repo>` (à écrire seulement après le push, le chemin exact dépend du compte GitHub).
- Ne pas activer le hook "I just shipped" tant que ce n'est pas vrai.

**Décisions ouvertes pour Julien:**
1. Est-ce qu'on ajoute le 7e bot Reply Handler au repo et/ou au post?
2. Compte GitHub et visibilité (ColdIQ org? repo personnel? public tout de suite ou après review)?
3. Titre exact dans le footer du visuel: "Co-founder at ColdIQ" (brief design un moment) vs le rôle réel du guide de voix (GTM & Partnerships).
4. Mot-clé: TEAM ou OUTREACH.
5. Partage Grok Bot (templates natifs) en plus ou à la place du repo GitHub?
6. Est-ce qu'on attend un go d'Expandi / Sophie sur le placement avant de poster?

---

## 9. Carte des fichiers

### Dans ce repo (`/workspace/linkedin-outreach-team/`)

```
linkedin-outreach-team/
├── POST-CONTEXT.md          ← ce fichier, point d'entrée Claude Code
├── README.md                ← install, pipeline, approval gate
├── LICENSE                  ← MIT, Copyright (c) 2026 ColdIQ
├── .gitignore
├── shared/
│   ├── benchmarks.md        ← les seuls chiffres autorisés
│   └── handoff-schema.md    ← le record YAML passé d'un bot à l'autre
├── post/                    ← drafts du post, md seulement
│   ├── v3.md / draft.md     ← draft final
│   ├── hooks-v3.md          ← 20 hooks rankés
│   ├── remix-v3.md          ← teardown + score + brief visuel v3
│   ├── v1.md, v2.md, hooks.md, remix.md  ← versions "skills / strategist", abandonnées
└── bots/
    ├── 01-profiler/         bot.md, examples.md, skills/
    ├── 02-warm-up/
    ├── 03-copywriter/
    ├── 04-follow-up/
    ├── 05-multichannel-relay/
    └── 06-campaign-qa/
```

Zip local (sans le .git): `/workspace/linkedin-outreach-team.zip`.
Commit local seulement, rien n'a été poussé.

### Dossier drafts d'origine (hors repo)

`/workspace/content-machine/drafts/julien/linkedin-outreach-expandi-remix/`
- Les mêmes md que `post/`
- `visuals/` : essais GenerateImage rejetés + refs Jules/Michel. Ne pas s'en servir comme base de design.

### Ce que Claude Code peut faire ensuite

- Itérer le visuel (Paper / design kit) à partir de la section 7 et des deux références Jules + Michel, pas des PNG rejetés.
- Ajuster le draft v3 (hooks, 7e bot, titre, rythme) en gardant les contraintes de la section 3.
- Pousser le repo quand Julien a choisi le compte, puis écrire la ligne `npx skills add` et le premier commentaire du post.
