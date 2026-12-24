// ─────────────────────────────────────────────────────────────
//  starter.typ: a fictional CV to start from.
//  Copy this file over content.typ and replace the text.
//
//  • Hide something without deleting it:   hide: true
//  • Leave out `to:` for a current job and it prints "Present".
//  • Need a second language? Write any text as
//        (en: [Hello], it: [Ciao])
//    and compile main_en.typ and main_it.typ.
//  • Size and spacing adjust by themselves so the CV stays on one page.
// ─────────────────────────────────────────────────────────────

#let person = (
  name: "Jane Doe",
  headline: "Backend Engineer · Python, Go, PostgreSQL",
  // Optional. Two or three lines: what you do, for whom, what sets you apart.
  summary: [I build payment and booking systems that stay up when traffic does not behave. Comfortable from database design to on-call.],
)

// Icons available: place, phone, mail, web, github, linkedin
#let contact = (
  title: "Contact",
  items: (
    (icon: "place", text: "Dublin, Ireland"),
    (icon: "mail", text: "jane@example.com", url: "mailto:jane@example.com"),
    (icon: "web", text: "example.com", url: "https://example.com"),
    (icon: "github", text: "github.com/your-name", url: "https://github.com"),
    (icon: "linkedin", text: "in/your-name", url: "https://www.linkedin.com"),
  ),
)

// ═════════════════════════ MAIN COLUMN ═══════════════════════

#let experience = (
  title: "Experience",
  items: (
    (
      title: "Backend Engineer",
      org: "Example Travel, Dublin",
      from: "03/2024", // no `to:`, so it prints "Present"
      bullets: (
        [Cut booking API latency from *800 to 120 ms* by redesigning slow queries],
        [Moved six services to *Kubernetes* with no customer downtime],
        [Lead the on-call rotation and write the incident reviews],
      ),
    ),
    (
      title: "Software Developer",
      org: "Sample Payments, Cork",
      from: "09/2021",
      to: "02/2024",
      bullets: (
        [Built the refund service in *Go*, now handling *40,000 requests a day*],
        [Raised test coverage of the billing code from 35% to 85%],
        [Mentored two junior developers through their first year],
      ),
    ),
    (
      title: "Developer Intern",
      org: "Placeholder Labs, Galway",
      from: "03/2021",
      to: "08/2021",
      bullets: ([Automated weekly reports, saving the support team *five hours a week*],),
    ),
  ),
)

#let projects = (
  title: "Projects",
  style: "cards", // two per row; leave out for the timeline
  items: (
    (
      title: "queue-lens",
      url: "https://github.com",
      tech: "Go, Prometheus",
      text: [Shows which background jobs are stuck, and why.],
    ),
    (
      title: "tidy-invoices",
      url: "https://github.com",
      tech: "Python, FastAPI",
      text: [Turns scanned invoices into clean spreadsheets.],
    ),
    (
      title: "pg-timeline",
      url: "https://github.com",
      tech: "PostgreSQL, Python",
      text: [Draws schema changes over time, straight from migrations.],
    ),
    (
      title: "Open source",
      tech: "Go",
      text: [Occasional fixes and documentation for the tools I use.],
    ),
    (
      hide: true, // stays here, not printed
      title: "old-project",
      tech: "PHP",
      text: [Something you may want to show again one day.],
    ),
  ),
)

#let education = (
  title: "Education",
  items: (
    (
      title: "M.Sc. in Software Engineering",
      org: "Example University",
      from: "09/2019",
      to: "02/2021",
      text: [Focus on databases and distributed systems.],
    ),
    (
      title: "B.Sc. in Computer Science",
      org: "Example University",
      from: "09/2016",
      to: "06/2019",
      text: [Thesis on fair scheduling in distributed queues.],
    ),
  ),
)

// ═══════════════════════════ SIDEBAR ═════════════════════════

#let skills = (
  title: "Skills",
  items: (
    (label: "Languages", tags: ("Python", "Go", "SQL", "TypeScript")),
    (label: "Backend", tags: ("FastAPI", "PostgreSQL", "Redis", "Kafka")),
    (label: "Cloud", tags: ("Kubernetes", "Docker", "AWS", "Terraform")),
    (label: "Observability", tags: ("Grafana", "Prometheus", "Sentry")),
  ),
)

#let certifications = (
  title: "Certifications",
  items: (
    (title: "Name of the certification", note: "Who issued it, 2025"),
    (title: "Another certification", note: "Who issued it, 2023"),
    (title: "One more certification", note: "Who issued it, 2022"),
  ),
)

#let languages = (
  title: "Languages",
  items: (
    (left: "English", right: "Native"),
    (left: "French", right: "B2"),
    (left: "Irish", right: "B1"),
  ),
)

#let awards = (
  title: "Awards",
  items: (
    (title: "Hackathon winner", note: "Example Conference, 2023"),
    (title: "Merit scholarship", note: "Example University, 2018"),
  ),
)

// ═══════════════ WHAT GOES WHERE, AND IN WHICH ORDER ═════════

#let main = (experience, projects, education)
#let sidebar = (skills, certifications, languages, awards)
