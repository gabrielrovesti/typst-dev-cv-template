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
    en: "Backend & Cloud Engineer · Java, Spring Boot, Kubernetes",
    it: "Backend & Cloud Engineer · Java, Spring Boot, Kubernetes",
  ),
  summary: (
    en: [I run Java and Spring Boot microservices for a major insurance group, from Kubernetes migration to production support. I also bring years of teaching and accessibility work.],
    it: [Gestisco microservizi Java e Spring Boot per un grande gruppo assicurativo, dalla migrazione a Kubernetes al supporto in produzione. Porto con me anni di insegnamento e attenzione al software accessibile.],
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
    (icon: "linkedin", text: "in/gabriel-rovesti-601404220", url: "https://www.linkedin.com/in/gabriel-rovesti-601404220"),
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
          en: [Lead application management for three core systems (HR, business partners, commissions), built on *Java* and *Spring~Boot~3*, including *DORA* compliance],
          it: [Referente application management per tre sistemi core (HR, business partner, provvigioni) in *Java* e *Spring~Boot~3*, inclusa la conformità *DORA*],
        ),
        (
          en: [Migrate workloads from Docker Swarm to *Kubernetes*; run *Jenkins* pipelines on *AWS*, tune Oracle queries and fix CVEs],
          it: [Migrazione da Docker Swarm a *Kubernetes*; pipeline *Jenkins* su *AWS*, tuning di query Oracle e remediation CVE],
        ),
        (
          en: [Provide L2/L3 on-call support with Grafana, Splunk and IBM Instana],
          it: [Reperibilità L2/L3 e monitoraggio con Grafana, Splunk e IBM Instana],
        ),
        (
          en: [Design *GenAI* proofs of concept for claims assessment and support, including a user-story tool for Jira and Confluence],
          it: [PoC *GenAI* per perizie assicurative e supporto, tra cui uno strumento per user story su Jira e Confluence],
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
      org: (en: "Clesp, Padua", it: "Clesp, Padova"),
      from: "07/2020",
      to: "10/2021",
      bullets: (
        (
          en: [Led the customer service team and automated routine processes],
          it: [Coordinamento del servizio clienti e automazione delle procedure operative],
        ),
      ),
    ),
    (
      title: (en: "Private Tutor & IT Consultant", it: "Insegnante privato e consulente IT"),
      org: "Freelance",
      from: "02/2016",
      to: "02/2026",
      bullets: (
        (
          en: [Taught computer science and maths for ten years; advised startups],
          it: [Dieci anni di lezioni di informatica e matematica; consulenza tecnica a startup],
        ),
      ),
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

#let education = (
  title: (en: "Education", it: "Formazione"),
  items: (
    (
      title: (en: "M.Sc. in Computer Science, 104/110", it: "Laurea Magistrale in Informatica, 104/110"),
      org: (en: "University of Padua", it: "Università degli Studi di Padova"),
      from: "09/2023",
      to: "07/2025",
      text: (
        en: [Internet, mobile and security track; minor in ICT innovation.],
        it: [Percorso Internet, mobile e sicurezza; minor in innovazione ICT.],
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
    (label: (en: "Languages", it: "Linguaggi"), tags: ("Java", "Python", "TypeScript", "SQL", "C/C++")),
    (label: (en: "Backend & data", it: "Backend e dati"), tags: ("Spring Boot", "FastAPI", "Oracle", "PostgreSQL", "MongoDB", "Neo4j")),
    (label: (en: "Cloud & observability", it: "Cloud e osservabilità"), tags: ("Kubernetes", "Docker", "AWS", "Jenkins", "Grafana", "Splunk")),
    (label: "Frontend & mobile", tags: ("Angular", "React", "React Native", "Flutter")),
    (label: (en: "AI & accessibility", it: "AI e accessibilità"), tags: (en: ("MCP", "AI agents", "Claude Code", "WCAG 2.2"), it: ("MCP", "Agenti AI", "Claude Code", "WCAG 2.2"))),
    (hide: true, label: (en: "Also used", it: "Usati anche"), tags: (".NET", "GCP", "Redis", "Datadog", "GitHub Copilot", "ARIA", "Section 508", "Kotlin", "Go", "Rust", "C#", "F#", "Elixir", "Solidity")),
  ),
)

#let certifications = (
  title: (en: "Certifications", it: "Certificazioni"),
  items: (
    (title: "Claude Code Partner Badge", note: "Anthropic"),
    (title: "Neo4j Certified Professional", note: "Neo4j"),
    (title: "Introduction to Kubernetes", note: (en: "Linux Foundation course, LFS158", it: "Corso Linux Foundation, LFS158")),
    (title: "MongoDB Java Developer Path", note: "MongoDB"),
    (title: "Reactive Architecture", note: "Lightbend"),
    (title: "Accessible Technology Design", note: "AccessibleEU"),
    (hide: true, title: "MCP Intro and Advanced", note: "Anthropic"),
    (hide: true, title: "Kubernetes Fundamentals", note: "Datadog"),
    (hide: true, title: "NSE 1 and 2", note: "Fortinet"),
    (hide: true, title: "Networking, Ethical Hacking", note: "Cisco"),
  ),
)

#let languages = (
  title: (en: "Languages", it: "Lingue"),
  items: (
    (left: (en: "Italian", it: "Italiano"), right: (en: "Native", it: "Madrelingua")),
    (left: (en: "English", it: "Inglese"), right: "C1 (IELTS 7.5)"),
    (left: (en: "French", it: "Francese"), right: "B1"),
    (left: (en: "Spanish", it: "Spagnolo"), right: "A2"),
    (left: (en: "German", it: "Tedesco"), right: "A2 (Berlitz)"),
  ),
)

#let awards = (
  title: (en: "Awards", it: "Riconoscimenti"),
  items: (
    (title: "Top 50 STEM", note: (en: "University of Padua, 2024/25", it: "Università di Padova, 2024/25")),
    (title: "Accattivante Accessibile 2023", note: (en: "2nd place, web accessibility contest", it: "2° posto, accessibilità web")),
    (hide: true, title: (en: "Merit scholarships", it: "Borse di studio regionali"), note: "2019–2022"),
    (hide: true, title: (en: "Wikipedia contributor", it: "Autore Wikipedia"), note: (en: "IT/EN, since 2018", it: "IT/EN, dal 2018")),
  ),
)

// ═══════════════ WHAT GOES WHERE, AND IN WHICH ORDER ═════════

#let main = (experience, projects, education)
#let sidebar = (skills, certifications, languages, awards)
