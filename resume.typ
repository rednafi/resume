// Resume - Redowan Delowar
//
// Build:  typst compile resume.typ resume-redowan-delowar.pdf
//
// Extending this file:
//   - New job:        copy a #role(...)[...] block and edit the fields.
//   - Team chapter:   use #team(name: ..., dates: ..., scope: ...)[...] inside a #role.
//   - New bullet:     add a "- ..." line. Plain English, readable by an outsider.
//   - Tech footnote:  close each role or team chapter with #tech(...).
//   - New skill tag:  add a string to the skills list.
//   - New section:    write "= Section Name" and content below it.
// No other formatting knobs need touching.
//
// Tense convention: present for ongoing work in the current role,
// past for completed initiatives and all previous roles.
// Punctuation: no semicolons, no em or en dashes. Hyphens only.

// ---------- document setup ----------

#set document(title: "Redowan Delowar - Resume", author: "Redowan Delowar")
#set page(paper: "a4", margin: (x: 1.48cm, top: 1.1cm, bottom: 1.1cm))
#set text(font: "Helvetica Neue", size: 9.4pt)
#set par(justify: false, leading: 0.46em)
#set list(indent: 0.4em, spacing: 0.36em)

#let gray = luma(100)
#let rule-gray = luma(200)
#let link-blue = rgb("#165D9C")

// Links: restrained blue with a matching underline for clear affordance.
#show link: it => underline(
  stroke: 0.5pt + link-blue,
  offset: 1.5pt,
  text(fill: link-blue, it),
)

// Section headings: small, letter-spaced, gray caps with a hairline under them.
#show heading.where(level: 1): it => {
  v(0.85em)
  block(breakable: false, sticky: true)[
    #text(size: 8.5pt, weight: "medium", tracking: 0.07em, fill: gray, upper(it.body))
    #v(-0.55em)
    #line(length: 100%, stroke: 0.5pt + rule-gray)
    #v(0.1em)
  ]
}

// One job entry. Line 1: company in bold caps on the left, dates right-aligned.
// Line 2: gray "title | location". Then the body (#team blocks or bullets + #tech).
#let role(org: "", title: "", location: "", dates: "", org-size: 10.8pt, breakable: true, body) = block(breakable: breakable)[
  #v(0.45em)
  #block(breakable: false, sticky: true)[
    #grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      text(size: org-size, weight: "bold", tracking: 0.03em, upper(org)),
      text(fill: gray, size: 9.2pt, dates),
    )
    #v(-0.45em)
    #text(fill: gray, size: 9.2pt)[#title | #location]
    #v(-0.08em)
  ]
  #body
]

// Team sub-heading inside a company, kept with its bullets.
#let team(name: "", dates: "", scope: none, body) = block(breakable: false)[
  #v(0.32em)
  #grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    text(size: 9.6pt, weight: "semibold")[#name],
    text(fill: gray, size: 9pt, dates),
  )
  #if scope != none {
    v(-0.42em)
    text(fill: gray, size: 9pt)[#scope]
  }
  #v(-0.08em)
  #body
]

// Faint per-role or per-team tech stack footnote.
#let tech(..items) = {
  v(0.12em)
  text(fill: gray, size: 8.8pt)[#emph[Tech:] #items.pos().join(", ")]
}

// Skills table: gray label on the left, comma-separated items on the right.
#let skills(..rows) = block(breakable: false)[
  #grid(
    columns: (8.8em, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0.42em,
    ..rows.pos().map(((label, items)) => (
      align(left + top, text(fill: gray, label)),
      items.join(", "),
    )).flatten(),
  )
]

// ---------- header ----------

#text(size: 17pt, weight: "bold", tracking: 0.04em)[REDOWAN DELOWAR]

#v(-0.35em)
#text(size: 10.7pt, weight: "medium")[Backend, Distributed Systems & Platform Engineer]

#v(-0.35em)
#text(fill: gray, size: 9pt)[
  Berlin, Germany |
  #link("https://rednafi.com", "rednafi.com") |
  #link("https://github.com/rednafi", "github.com/rednafi") |
  #link("https://linkedin.com/in/rednafi", "linkedin.com/in/rednafi") |
  #link("mailto:redowan.nafi@gmail.com", "redowan.nafi@gmail.com") |
  #box[+49 157 54763903]
]

#v(0.16em)
Over the past 8+ years I have built and operated production systems end to
end, from architecture design to debugging and #box[on-call]. I currently lead
technical projects on Wolt Drive, DoorDash's European #box[last-mile] delivery
API, after previously working on Wolt's shared database, streaming, and
observability infrastructure. I am most comfortable in Go and Python, ship
production TypeScript when the work calls for it, and actively build
production AI agents.

// ---------- experience ----------

= Experience

#role(
  org: "Wolt, a DoorDash company",
  title: "Senior Software Engineer",
  location: "Berlin, Germany",
  dates: "Oct 2023 - Present",
)[
  #text(fill: gray, size: 9pt)[Also serve as a Bar Raiser, calibrating engineering hiring loops.]

  #team(
    name: "Wolt Drive - Product Backend, Reliability & AI",
    dates: "Mar 2026 - Present",
    scope: "DoorDash's European white-label delivery API letting retail, e-commerce, and parcel customers dispatch couriers for their own orders (370k+ weekly deliveries across 32 countries).",
  )[
    - Proposed and built an #box[audit-logged] Go/gRPC #box[circuit-breaker]
      service that stops assigning #box[card-on-delivery] orders to couriers
      with faulty payment terminals. Failed card payments fell 64% as weekly
      card volume grew 2.9x, and the state machine was reused to automatically
      pause delivery zones when cities run out of couriers.
    - Led the 9-week redesign of Wolt's #box[parcel-sending] pricing and
      checkout flow across 6 countries (mobile, backend, legal), and aligned
      internal support, chat, and refunds teams to unblock UK enterprise
      launch two quarters ahead of roadmap.
    - Designed and shipped live delivery chat for Drive's largest e-commerce
      merchant (40% of volume) in other Wolt teams' TypeScript services,
      letting guests message couriers from the embedded tracking page.
    - Defined Drive's #box[user-facing] SLO and alerting standard after noisy
      #box[on-call] alerts missed real outages, cutting weekly pages by nearly
      90% and alert resolution time by 71%. Extended the standard to
      Deliveroo's Express fleet.
    - Built and operate three production AI agents on AWS Strands and MCP for
      #box[on-call] triage, #box[company-wide] incident reporting, and
      automated dependency resolution across 14 repositories.
    - Worked on isolated Firecracker microVM sandboxes for background agent
      execution and enforced runtime write policies and intervention guards
      (AWS Strands, replay evals) so autonomous agents cannot take unsafe
      actions.

    #tech("Go", "Python", "TypeScript", "gRPC", "Kafka", "Redis", "PostgreSQL", "Datadog", "AWS Strands", "MCP", "Firecracker")
  ]

  #team(
    name: "Database Platform & Observability",
    dates: "Oct 2023 - Mar 2026",
    scope: "Shared multi-region storage and centralized logging infrastructure for product teams across Wolt/DoorDash.",
  )[
    - #box[Co-designed] the Kubernetes #box[self-service] control plane and
      built the Go #box[data-plane] proxy for the shared #box[multi-region]
      Cassandra platform, providing client access and OpenTelemetry gRPC
      observability.
    - Led #box[zero-downtime] migrations for 10+ product teams onto the shared
      database, operating against #box[team-defined] SLOs with Terraform,
      automated rollouts, and scheduled backup and regional failover drills.
    - Authored the cost and maintenance analysis behind selecting ClickHouse
      for Wolt's centralized log platform, and built its OpenTelemetry,
      Vector, and Kafka ingestion pipelines.
    - Traced shared #box[job-queue] tail latency to #box[head-of-line]
      blocking and moved #box[latency-sensitive] jobs onto a dedicated Go
      worker tier, lowering p99 #box[job-start] times across teams.
    - Founded Wolt's Go Chapter and Go hiring track, establishing interview
      rubrics and shared Go design standards across engineering.

    #tech("Go", "Python", "Cassandra", "ClickHouse", "Kafka", "Kubernetes", "Terraform", "gRPC", "OpenTelemetry", "Vector")
  ]
]

#role(
  org: "Dendi",
  title: "Software Engineer",
  location: "Remote (US)",
  dates: "Sep 2020 - Jul 2023",
  breakable: false,
)[
  #text(fill: gray, size: 9pt)[Laboratory information system processing 100k+ diagnostic orders a month. Grew from feature work into owning external integrations, platform tooling, and production reliability.]

  - Built a Go and PostgreSQL webhook dispatcher delivering lab results to 90+
    diagnostic centers with idempotent retries and SQS #box[dead-letter]
    queues for failed deliveries.
  - Extracted background job processing out of the Django monolith into a
    #box[Kafka-backed] worker service in Python and FastAPI that deploys and
    scales independently.
  - Built Go edge agents running on medical instruments in customer labs to
    stream diagnostic results to the backend, plus Python and Go SDKs for
    querying #box[time-series] instrument data.

  #tech("Go", "Python", "FastAPI", "Django", "PostgreSQL", "Kafka", "SQS", "AWS Lambda")
]

#role(
  org: "ShopUp",
  title: "Software Engineer",
  location: "Dhaka, Bangladesh",
  dates: "Sep 2018 - Aug 2020",
  breakable: false,
)[
  #text(fill: gray, size: 9pt)[Backend and data engineer on the microloan lending team.]

  - Built and operated the #box[near-real-time] PostgreSQL, Kafka, and
    Snowflake change data capture (CDC) pipeline powering lending analytics.
  - Built the Python and Flask backend service that automated
    #box[credit-eligibility] decisions for microloans.

  #tech("Python", "FastAPI", "Flask", "PostgreSQL", "Kafka", "Snowflake")
]

// ---------- skills ----------

= Skills

#skills(
  ("Languages", ("Go (primary)", "Python (primary)", "TypeScript", "SQL")),
  ("Backend & RPC", ("gRPC", "Protobuf", "REST", "Webhooks", "Kafka", "Redis", "Control & data planes")),
  ("Data & storage", ("PostgreSQL", "Cassandra", "ClickHouse", "Snowflake", "CDC pipelines", "Zero-downtime migrations")),
  ("Cloud & SRE", ("Kubernetes", "AWS (EKS, Lambda, SQS, S3)", "Terraform", "OpenTelemetry", "Datadog", "Vector", "SLOs", "Disaster recovery")),
  ("AI systems", ("Production AI agents", "Firecracker sandboxes", "MCP", "AWS Strands", "Runtime policy guards", "Replay evals")),
)

// ---------- writing ----------

= Writing

Selected essays from #link("https://rednafi.com", "rednafi.com") (20k+ monthly
readers):

- #link("https://rednafi.com/ai/atelier-not-factory/", "Atelier, not software factory") - Why autonomous software factories break on ambiguous work, and how I stay in the loop with coding agents.
- #link("https://rednafi.com/ai/agent-reconciliation-loop/", "Agents as reconciliation loops") - Using a #box[Kubernetes-style] observe, decide, apply, and report loop to structure production AI agents.
- #link("https://rednafi.com/system/pg-isolation-ref/", "Postgres as an isolation reference model") - Using PostgreSQL isolation levels to compare guarantees across relational and #box[non-relational] databases.
- #link("https://rednafi.com/system/pg-wait-for-lsn/", "Reading your own writes with WAIT FOR LSN in Postgres 19") - Solving #box[read-after-write] consistency on replicas without sticky sessions or polling workarounds.
- #link("https://rednafi.com/go/supervised-fire-and-forget/", "Supervised fire-and-forget in Go") - Bounded worker pools for background tasks with #box[task-owned] contexts, panic recovery, and graceful shutdown.

// ---------- open source & talks ----------

= Open Source & Talks

- #link("https://github.com/rednafi/rexdiff", "rexdiff") - Go diff viewer for
  reviewing #box[coding-agent] changes inline and sending #box[line-anchored]
  feedback back to the session.
- #link("https://github.com/rednafi/fastapi-nano", "fastapi-nano") (1k+ GitHub
  stars) - Minimal FastAPI production template.
- #link("https://www.youtube.com/watch?v=AtSutJ2rSr8", "Spoke at GDG Berlin")
  on Go interface segregation. Discussed Go design and dependency injection on
  the
  #link(
    "https://cupogo.dev/episodes/whats-coming-in-go-1-25-plus-redowan-delowar-on-what-makes-go-different-from-other-languages",
    "Cup o' Go podcast",
  ).

// ---------- education ----------

= Education

#role(
  org: "Ahsanullah University of Science & Technology",
  title: "BSc, Electrical & Electronic Engineering",
  location: "Dhaka, Bangladesh",
  dates: "2014 - 2018",
  org-size: 10pt,
  breakable: false,
)[]
