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
    en: [I build software, teach it and study the theory behind it. At work I lead three systems for a major insurance group, from code to Kubernetes. I taught computer science for ten years, from middle school to a master's course in computability, and set up screen readers and braille displays for blind students.],
    it: [Sviluppo software, lo insegno e ne studio la teoria. Al lavoro sono referente di tre sistemi per un grande gruppo assicurativo, dal codice a Kubernetes. Ho insegnato informatica per dieci anni, dalle medie a un corso magistrale di computabilità, e configurato screen reader e barre braille per studenti non vedenti.],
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
          en: [Lead three core systems (HR, insurance policies, commissions) through their *whole lifecycle*; HR entirely on my own, from back end to front end and tickets],
          it: [Referente di tre sistemi core (HR, polizze, provvigioni) in tutto il *ciclo di vita*; HR interamente da solo, dal back end al front end, ticket compresi],
        ),
        (
          en: [Migrated code from *Java 8* to *17 and 21*; work with Spring~Boot from version 2 to *4*],
          it: [Ho migrato codice da *Java 8* a *17 e 21*; lavoro con Spring~Boot dalla versione 2 alla *4*],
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
          en: [Assess new technologies and study migrations, including between CMSs],
          it: [Valuto nuove tecnologie e studio migrazioni, anche tra CMS diversi],
        ),
        (
          en: [Write *Jenkins* pipelines in Groovy; handle CVEs, *OAuth*, Oracle tuning and DORA],
          it: [Pipeline *Jenkins* in Groovy; gestione di CVE, *OAuth*, tuning Oracle e DORA],
        ),
        (
          en: [Manage incidents and L2/L3 on-call; build *GenAI* prototypes for claims and Jira],
          it: [Gestione incident e reperibilità L2/L3; prototipi *GenAI* per perizie e Jira],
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
          en: [Taught *Computability* (M.Sc.), Formal Languages and OOP; coordinated *15+ tutors*],
          it: [Tutorati di *Computability* (magistrale), Automi e OOP; coordinamento di *15+ tutor*],
        ),
        (
          en: [Supported students with disabilities for *350+ hours*; advised on accessible exams],
          it: [*350+ ore* di supporto a studenti con disabilità e DSA; consulenza su esami accessibili],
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
          en: [B.Sc. thesis: Ethereum identity DApp with W3C DIDs and zero-knowledge proofs],
          it: [Tesi triennale: DApp Ethereum per l'identità digitale con W3C DID e zero-knowledge],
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
  title: (en: "Theory, experiments and sharing", it: "Teoria, esperimenti e condivisione"),
  style: "rows",
  items: (
    (
      label: (en: "Pure theory", it: "Teoria pura"),
      text: (
        en: [#repo("mltt-padova")[Type theory] in Agda, #repo("fixpoint")[abstract interpreter] in Python, #repo("TinyML-Interpreter")[ML interpreter] in F\#],
        it: [#repo("mltt-padova")[Teoria dei tipi] in Agda, #repo("fixpoint")[interprete astratto] in Python, #repo("TinyML-Interpreter")[interprete ML] in F\#],
      ),
    ),
    (
      label: (en: "Security & IoT", it: "Sicurezza e IoT"),
      text: (
        en: [Attack and defence on #repo("weepingcan")[CAN bus], #repo("modpwn")[Modbus] attacks, #repo("mini_astarte")[IoT platform] in Elixir],
        it: [Attacco e difesa su #repo("weepingcan")[CAN bus], attacchi #repo("modpwn")[Modbus], #repo("mini_astarte")[piattaforma IoT] in Elixir],
      ),
    ),
    (
      label: (en: "AI, early on", it: "AI, da subito"),
      text: (
        en: [ChatGPT since launch, Claude since version 3 (2024), also in my projects],
        it: [ChatGPT dal lancio, Claude dalla versione 3 (2024), anche nei progetti],
      ),
    ),
    (
      label: (en: "Open notes", it: "Appunti aperti"),
      text: (
        en: [#link("https://gabrielrovesti.github.io/notes.html")[7,310 pages] from both my degrees, free for every student],
        it: [#link("https://gabrielrovesti.github.io/notes.html")[7.310 pagine] dalle mie due lauree, gratis per tutti gli studenti],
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
        en: [12 of 13 exams in the first year. Network security, algorithms, ICT innovation minor.],
        it: [12 esami su 13 nel primo anno. Sicurezza di rete, algoritmi, minor in innovazione ICT.],
      ),
    ),
    (
      title: (en: "B.Sc. in Computer Science, 98/110", it: "Laurea Triennale in Informatica, 98/110"),
      org: (en: "University of Padua", it: "Università degli Studi di Padova"),
      from: "09/2020",
      to: "07/2023",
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
  title: (en: "Tech and theory", it: "Tecnologie e teoria"),
  items: (
    (label: (en: "At work", it: "Al lavoro"), tags: ("Java 8–21", "Spring Boot 2–4", "Angular", "Oracle SQL", "Kubernetes", "Docker", "Jenkins", "Groovy", "OAuth", "AWS", "Grafana", "Splunk", "Instana")),
    (label: (en: "AI", it: "AI"), tags: (en: ("AI agents", "MCP", "LangGraph", "Claude Code"), it: ("Agenti AI", "MCP", "LangGraph", "Claude Code"))),
    (label: (en: "Projects and study", it: "Progetti e studio"), tags: ("Python", "TypeScript", "React Native", "FastAPI", "PostgreSQL", "MongoDB", "Neo4j", "Solidity")),
    (label: (en: "Theory", it: "Teoria"), tags: (en: ("Computability", "Automata", "Type theory", "Model checking"), it: ("Computabilità", "Automi", "Teoria dei tipi", "Model checking"))),
    (label: (en: "Accessibility", it: "Accessibilità"), tags: ("WCAG 2.2", "VoiceOver", "TalkBack")),
    (title: (en: "Also used", it: "Usati anche"), note: "C/C++, C#, F#, Go, Rust, Kotlin, Elixir, Agda, React, Flutter, Redis, GCP, Datadog"),
  ),
)

#let certifications = (
  title: (en: "Certifications", it: "Certificazioni"),
  items: (
    (title: "Claude Certified Developer, Professional", note: "Anthropic"),
    (title: "Trusted Tester, Section 508", note: (en: "US Homeland Security, certificate due January 2027", it: "US Homeland Security, certificato in arrivo a gennaio 2027")),
    (title: "Accessible Technology Design", note: "AccessibleEU"),
    (title: "Neo4j Certified Professional"),
    (label: (en: "Badges and courses", it: "Badge e corsi"), tags: ("Claude Code Partner", "LangChain", "MongoDB Java", "Kubernetes LFS158", "Reactive Architecture", "Fortinet NSE 1–2", "Cisco Ethical Hacker")),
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
