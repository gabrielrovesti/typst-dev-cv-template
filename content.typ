// ─────────────────────────────────────────────────────────────
//  content.typ: everything the CV says, in both languages.
//
//  • Text that changes with the language:  (en: [...], it: [...])
//    Text that does not (names, tools):    "..." or [...]
//  • Hide something without deleting it:   hide: true
//  • Leave out `to:` for a current job and it prints "Present" / "Oggi".
//  • Reorder items by moving them, sections in the two lists at the bottom.
//  • Size and spacing adjust by themselves so the CV stays on one page.
// ─────────────────────────────────────────────────────────────

#let person = (
  name: "Gabriel Rovesti",
  headline: (
    en: "Backend & Cloud Engineer · Java, Spring Boot, AI, Kubernetes",
    it: "Backend & Cloud Engineer · Java, Spring Boot, AI, Kubernetes",
  ),
  summary: (
    en: [I work across the whole stack and go deepest in Java, Spring Boot and AI. I look after systems for a major insurance group, from code to infrastructure and support, and bring years of teaching and accessibility work.],
    it: [Lavoro su tutto lo stack e vado più a fondo in Java, Spring Boot e AI. Seguo sistemi per un grande gruppo assicurativo, dal codice a infrastruttura e supporto. Porto con me anni di insegnamento e attenzione all'accessibilità.],
  ),
)

// Icons available: place, phone, mail, web, github, linkedin
#let contact = (
  title: (en: "Contact", it: "Contatti"),
  items: (
    (icon: "place", text: (en: "Padua, Italy", it: "Padova")),
    (icon: "phone", text: "+39 346 688 9789", url: "tel:+393466889789"),
    (icon: "mail", text: "rovestigabriel@gmail.com", url: "mailto:rovestigabriel@gmail.com"),
    (icon: "web", text: "gabrielrovesti.github.io", url: "https://gabrielrovesti.github.io"),
    (icon: "github", text: "github.com/gabrielrovesti", url: "https://github.com/gabrielrovesti"),
    (icon: "linkedin", text: "in/gabriel-rovesti", url: "https://www.linkedin.com/in/gabriel-rovesti"),
  ),
)

// ═════════════════════════ MAIN COLUMN ═══════════════════════

#let experience = (
  title: (en: "Experience", it: "Esperienza"),
  items: (
    (
      title: "IT Consultant",
      org: (en: "Technology Reply, Padua · client: Generali", it: "Technology Reply, Padova · cliente: Generali"),
      from: "09/2025",
      bullets: (
        (
          en: [Lead application management for three core systems; handle the HR system on my own, from back end to front end and tickets],
          it: [Referente application management per tre sistemi core; seguo da solo il sistema HR, dal back end al front end, ticket compresi],
        ),
        (
          en: [Migrated code from *Java 8* to *17 and 21*; started on Spring~Boot~2, with knowledge up to *Spring~Boot~4*],
          it: [Ho migrato codice da *Java 8* a *17 e 21*; partito da Spring~Boot~2, arrivo fino a *Spring~Boot~4*],
        ),
        (
          en: [Moved an insurance portal to *Kubernetes* on my own, with its proxies and DNS],
          it: [Ho migrato da solo un portale assicurativo a *Kubernetes*, proxy e DNS compresi],
        ),
        (
          en: [On my own initiative, wrote the full documentation for these systems and built *AI agents* that help maintain them],
          it: [Di mia iniziativa, ho scritto tutta la documentazione di questi sistemi e creato *agenti AI* che aiutano a mantenerli],
        ),
        (
          en: [Develop new features for the commissions system; run *Jenkins* pipelines on *AWS*, tune Oracle queries, fix CVEs and work on *DORA* compliance],
          it: [Sviluppo nuove funzionalità per le provvigioni; pipeline *Jenkins* su *AWS*, tuning di query Oracle, remediation CVE e conformità *DORA*],
        ),
        (
          en: [Provide L2/L3 on-call support with Grafana, Splunk and IBM Instana],
          it: [Reperibilità L2/L3 e monitoraggio con Grafana, Splunk e IBM Instana],
        ),
        (
          en: [Design *GenAI* prototypes for claims assessment, Jira and Confluence],
          it: [Prototipi *GenAI* per perizie assicurative, Jira e Confluence],
        ),
      ),
    ),
    (
      title: (en: "Teacher, Systems and Networks", it: "Docente di Sistemi e Reti"),
      org: (en: "ITI Galileo Ferraris (technical high school), Padua", it: "ITI Galileo Ferraris, Padova"),
      from: "09/2024",
      to: "06/2025",
      bullets: (
        (
          en: [Taught networking and security to 3rd and 4th year classes, with hands-on labs],
          it: [Reti e sicurezza in classi terze e quarte, con laboratori pratici],
        ),
      ),
    ),
    (
      title: (en: "University Tutor and Coordinator", it: "Tutor universitario e coordinatore"),
      org: (en: "University of Padua", it: "Università degli Studi di Padova"),
      from: "07/2023",
      to: "09/2025",
      bullets: (
        (
          en: [Coordinated *15+ tutors*; taught Formal Languages, OOP and Computability],
          it: [Coordinamento di *15+ tutor*; lezioni di Automi, OOP e Computability],
        ),
        (
          en: [Supported students with disabilities for *350+ hours*; ran seminars],
          it: [*350+ ore* di supporto a studenti con disabilità e DSA; seminari],
        ),
      ),
    ),
    (
      title: (en: "Blockchain Developer Intern", it: "Stage, sviluppatore blockchain"),
      org: (en: "Sync Lab, Padua", it: "Sync Lab, Padova"),
      from: "03/2023",
      to: "06/2023",
      bullets: (
        (
          en: [Built an Ethereum identity DApp with W3C DIDs and zero-knowledge proofs],
          it: [DApp Ethereum per l'identità digitale con W3C DID e zero-knowledge proof],
        ),
      ),
    ),
    (
      title: (en: "Seasonal Customer Service Lead", it: "Responsabile stagionale servizio clienti"),
      org: (en: "Clesp, Padua · led the support team, MySQL checks and updates", it: "Clesp, Padova · guida del team di supporto, controlli e aggiornamenti MySQL"),
      from: "07/2020",
      to: "10/2021",
    ),
    (
      title: (en: "Private Tutor & IT Consultant", it: "Insegnante privato e consulente IT"),
      org: (en: "Freelance · computer science and maths, technical advice to startups", it: "Freelance · informatica e matematica, consulenza tecnica a startup"),
      from: "02/2016",
      to: "02/2026",
    ),
  ),
)

#let projects = (
  title: (en: "Selected projects", it: "Progetti selezionati"),
  style: "cards",
  items: (
    (
      title: "AccessibleHub",
      url: "https://github.com/gabrielrovesti/AccessibleHub",
      tech: "React Native, TypeScript, WCAG 2.2",
      text: (
        en: [M.Sc. thesis: learn mobile accessibility through runnable examples.],
        it: [Tesi magistrale: imparare l'accessibilità mobile con esempi eseguibili.],
      ),
    ),
    (
      title: "spring-boot-migration-guide",
      url: "https://github.com/gabrielrovesti/spring-boot-migration-guide",
      tech: "Java, Spring Boot",
      text: (
        en: [From Spring Boot 2.7 to 3.x and 4.x, with a migrated demo app.],
        it: [Guida da Spring Boot 2.7 a 3.x e 4.x, con una demo app migrata.],
      ),
    ),
    (
      title: "web-sentinel",
      url: "https://github.com/gabrielrovesti/web-sentinel",
      tech: "JavaScript, Chrome MV3",
      text: (
        en: [Audits any web page for security and WCAG issues, entirely locally.],
        it: [Analizza sicurezza e conformità WCAG di ogni pagina web, tutto in locale.],
      ),
    ),
    (
      title: "ctrl-verify",
      url: "https://github.com/gabrielrovesti/ctrl-verify",
      tech: "Python, PyNuSMV, CIF",
      text: (
        en: [Model checking: proves that a system is safe, or shows how it fails.],
        it: [Model checking: dimostra che un sistema è sicuro, o mostra come fallisce.],
      ),
    ),
    (
      hide: true, // already covered by the Sync Lab internship
      title: "VerifiedMovies",
      url: "https://github.com/gabrielrovesti/VerifiedMovies",
      tech: "Solidity, TypeScript",
      text: (
        en: [B.Sc. thesis: Ethereum DApp with self-sovereign identity and zero-knowledge proofs.],
        it: [Tesi triennale: DApp Ethereum con self-sovereign identity e zero-knowledge proof.],
      ),
    ),
    (
      hide: true, // the repository is not public: a reader cannot open it
      title: "ai-agent-skills",
      tech: "MCP, Claude Code, Codex",
      text: (
        en: [Portable library of reusable engineering workflows for AI coding agents.],
        it: [Libreria portabile di workflow ingegneristici riutilizzabili per agenti AI.],
      ),
    ),
  ),
)

// Shows range: one line per field, each backed by something people can open.
#let repo(name, body) = link("https://github.com/gabrielrovesti/" + name, body)

#let explorations = (
  title: (en: "Beyond the day job", it: "Oltre il lavoro"),
  style: "rows",
  items: (
    (
      label: (en: "Compilers & types", it: "Compilatori e tipi"),
      text: (
        en: [#repo("TinyML-Interpreter")[ML interpreter] in F\#, #repo("fixpoint")[abstract interpreter] in Python, #repo("mltt-padova")[proofs] in Agda],
        it: [#repo("TinyML-Interpreter")[Interprete ML] in F\#, #repo("fixpoint")[interprete astratto] in Python, #repo("mltt-padova")[teoremi] in Agda],
      ),
    ),
    (
      label: (en: "Security", it: "Sicurezza"),
      text: (
        en: [Attack and defence on #repo("weepingcan")[CAN bus], #repo("modpwn")[Modbus] attack simulation],
        it: [Attacco e difesa su #repo("weepingcan")[CAN bus], simulazione di attacchi #repo("modpwn")[Modbus]],
      ),
    ),
    (
      label: (en: "Data & IoT", it: "Dati e IoT"),
      text: (
        en: [#repo("PredictSense")[Anomaly detection] with TensorFlow, #repo("mini_astarte")[IoT platform] in Elixir],
        it: [#repo("PredictSense")[Anomaly detection] con TensorFlow, #repo("mini_astarte")[piattaforma IoT] in Elixir],
      ),
    ),
    (
      label: "Mobile",
      text: (
        en: [#repo("FlutterRustImageFX")[Image filters] in Flutter, with Rust compiled to WebAssembly],
        it: [#repo("FlutterRustImageFX")[Filtri immagine] in Flutter, con Rust compilato in WebAssembly],
      ),
    ),
  ),
)

#let education = (
  title: (en: "Education", it: "Formazione"),
  items: (
    (
      title: (en: "M.Sc. in Computer Science, 104/110", it: "Laurea Magistrale in Informatica, 104/110"),
      org: (en: "University of Padua", it: "Università degli Studi di Padova"),
      from: "09/2023",
      to: "07/2025",
      text: (
        en: [Mobile and network security, wireless networks, algorithms; ICT innovation minor.],
        it: [Sicurezza mobile e di rete, reti wireless, algoritmi; minor in innovazione ICT (ITIL, NIST).],
      ),
    ),
    (
      title: (en: "B.Sc. in Computer Science, 98/110", it: "Laurea Triennale in Informatica, 98/110"),
      org: (en: "University of Padua", it: "Università degli Studi di Padova"),
      from: "09/2020",
      to: "07/2023",
      text: (
        en: [Thesis: VerifiedMovies, blockchain-based security and authentication.],
        it: [Tesi: VerifiedMovies, sicurezza e autenticazione mediante blockchain.],
      ),
    ),
    (
      hide: true,
      title: (en: "IT Technician Diploma, 100/100", it: "Diploma di Perito Informatico, 100/100"),
      org: "I.I.S. Polo Tecnico di Adria",
      from: "09/2015",
      to: "06/2020",
    ),
  ),
)

// ═══════════════════════════ SIDEBAR ═════════════════════════

#let skills = (
  title: (en: "Skills", it: "Competenze"),
  items: (
    (label: (en: "Languages", it: "Linguaggi"), tags: ("Java 8–21", "Python", "TypeScript", "SQL")),
    (label: (en: "Backend & data", it: "Backend e dati"), tags: ("Spring Boot 2–4", "FastAPI", "Oracle", "PostgreSQL", "MongoDB", "Neo4j")),
    (label: (en: "Cloud & observability", it: "Cloud e osservabilità"), tags: ("Kubernetes", "Docker", "AWS", "Jenkins", "Grafana", "Splunk")),
    (label: "Frontend & mobile", tags: ("Angular", "React", "React Native")),
    (label: (en: "AI & accessibility", it: "AI e accessibilità"), tags: (en: ("MCP", "AI agents", "Claude Code", "WCAG 2.2"), it: ("MCP", "Agenti AI", "Claude Code", "WCAG 2.2"))),
    (title: (en: "Also used", it: "Usati anche"), note: "C/C++, Go, Rust, Kotlin, C#, .NET, F#, Elixir, Solidity, Flutter, GCP, Redis, Datadog"),
  ),
)

#let certifications = (
  title: (en: "Certifications", it: "Certificazioni"),
  items: (
    (title: "Claude Certified Developer, Professional", note: "Anthropic"),
    (title: "Trusted Tester, Section 508", note: (en: "US Homeland Security, certificate due January 2027", it: "US Homeland Security, certificato in arrivo a gennaio 2027")),
    (title: "Accessible Technology Design", note: "AccessibleEU"),
    (title: "Neo4j Certified Professional"),
    (title: "MongoDB Java Developer Path"),
    (title: "Introduction to Kubernetes", note: (en: "Linux Foundation course, LFS158", it: "Corso Linux Foundation, LFS158")),
    (title: (en: "Also", it: "Inoltre"), note: (
      en: "Claude Code Partner Badge and MCP (Anthropic), LangChain and LangGraph, Reactive Architecture (Lightbend), Kubernetes (Datadog), NSE 1 and 2 (Fortinet), networking and ethical hacking (Cisco)",
      it: "Claude Code Partner Badge e MCP (Anthropic), LangChain e LangGraph, Reactive Architecture (Lightbend), Kubernetes (Datadog), NSE 1 e 2 (Fortinet), reti ed ethical hacking (Cisco)",
    )),
  ),
)

#let languages = (
  title: (en: "Languages", it: "Lingue"),
  items: (
    (left: (en: "Italian", it: "Italiano"), right: (en: "Native", it: "Madrelingua")),
    (left: (en: "English", it: "Inglese"), right: "C1 (IELTS 7.5)"),
    (left: (en: "French", it: "Francese"), right: "B1"),
    (left: (en: "Spanish, German", it: "Spagnolo, tedesco"), right: "A2"),
  ),
)

#let awards = (
  title: (en: "Awards", it: "Riconoscimenti"),
  items: (
    (title: (en: "Top 100 STEM, ranked 39th", it: "Top 100 STEM, 39° posto"), note: (en: "University of Padua, 2024/25", it: "Università di Padova, 2024/25")),
    (title: "Accattivante Accessibile 2023", note: (en: "2nd place, web accessibility contest", it: "2° posto, accessibilità web")),
    (hide: true, title: (en: "Merit scholarships", it: "Borse di studio regionali"), note: "2019–2022"),
    (hide: true, title: (en: "Wikipedia contributor", it: "Autore Wikipedia"), note: (en: "IT/EN, since 2018", it: "IT/EN, dal 2018")),
  ),
)

// ═══════════════ WHAT GOES WHERE, AND IN WHICH ORDER ═════════

#let main = (experience, projects, explorations, education)
#let sidebar = (skills, certifications, languages, awards)
