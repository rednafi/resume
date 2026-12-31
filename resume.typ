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
#set page(paper: "a4", margin: (x: 1.25cm, top: 0.9cm, bottom: 0.9cm))
#set text(font: "Helvetica", size: 10pt)
#set par(justify: false, leading: 0.44em)
#set list(indent: 0.35em, spacing: 0.34em)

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
    #text(size: 9pt, weight: "bold", tracking: 0.07em, fill: gray, upper(it.body))
    #v(-0.55em)
    #line(length: 100%, stroke: 0.5pt + rule-gray)
    #v(0.1em)
  ]
}

// One job entry. Line 1: company in bold caps on the left, dates right-aligned.
// Line 2: gray "title | location". Then the body (#team blocks or bullets + #tech).
#let role(org: "", title: "", location: "", dates: "", org-size: 11pt, breakable: true, body) = block(breakable: breakable)[
  #v(0.45em)
  #block(breakable: false, sticky: true)[
    #grid(
      columns: (1fr, auto),
      align: (left + bottom, right + bottom),
      text(size: org-size, weight: "bold", tracking: 0.03em, upper(org)),
      text(fill: gray, size: 9pt, dates),
    )
    #v(-0.45em)
    #text(fill: gray, size: 9pt)[#title | #location]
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
    text(size: 10pt, weight: "bold")[#name],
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
  text(fill: gray, size: 9pt)[#emph[Tech:] #items.pos().join(", ")]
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

#text(size: 18pt, weight: "bold", tracking: 0.01em)[REDOWAN DELOWAR]

#v(-0.35em)
#text(size: 11pt)[Backend, Distributed Systems & Platform Engineer]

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
Hello. My name is Redowan. I am an electrical engineer turned software
engineer with 8+ years in production systems. I move comfortably between
product backends and platform infrastructure. My work spans product APIs,
#box[multi-region] databases, streaming pipelines, reliability, and AI agent
infrastructure.

#v(0.06em)
My core languages are Go, Python, and TypeScript. When the business needs it,
I dive into Kotlin, Scala, or legacy codebases without language dogma. I value
simple designs, clear writing, and #box[end-to-end] ownership.

// ---------- experience ----------

= Experience

#role(
  org: "Wolt, a DoorDash company",
  title: "Senior Software Engineer",
  location: "Berlin, Germany",
  dates: "Oct 2023 - Present",
)[
  #text(fill: gray, size: 9pt)[Bar Raiser for engineering interviews at Wolt/DoorDash.]

  #team(
    name: "Wolt Drive - Product Backend, Reliability & AI",
    dates: "Mar 2026 - Present",
    scope: "DoorDash's European white-label delivery API. Retail, e-commerce, and parcel customers use it to dispatch couriers across 32 countries (370k+ deliveries a week).",
  )[
    - Proposed and built an #box[audit-logged] Go/gRPC circuit breaker that
      stops assigning #box[card-on-delivery] orders to couriers with broken
      payment terminals. The failed card payment rate dropped 64% as weekly
      card volume grew 2.9x. The team reused the state machine to pause delivery
      zones during courier shortages.
    - Led a #box[9-week] redesign of parcel pricing and checkout across 6
      countries with mobile, backend, and legal.
    - Defined the order visibility API contract across support, chat, and
      refunds teams. This pulled the UK enterprise launch forward by two
      quarters.
    - Led guest delivery chat for Drive's largest merchant (40% of volume) and
      shipped it directly in a partner team's TypeScript services.
    - Defined Drive's #box[user-facing] SLO and alerting standard and led the
      #box[on-call] overhaul. Weekly pages dropped nearly 90% and alert
      resolution time fell 71%. Deliveroo's Express fleet adopted the same
      standard.
    - Built three production AI agents on AWS Strands and MCP for #box[on-call]
      triage, #box[company-wide] incident reporting, and automated dependency
      fixes across 14 repos.
    - #box[Co-built] Firecracker microVM sandboxes to isolate background
      agents. Added AWS Strands runtime guards that block unsafe writes and
      pause for human approval. Wrote trace replay tests that run before
      agent changes ship.

    #tech("Go", "Python", "TypeScript", "gRPC", "Kafka", "Redis", "PostgreSQL", "Datadog", "AWS Strands", "MCP", "Firecracker")
  ]

  #team(
    name: "Database Platform & Observability",
    dates: "Oct 2023 - Mar 2026",
    scope: "Shared multi-region storage and centralized logging infrastructure for product teams across Wolt/DoorDash.",
  )[
    - #box[Co-designed] a Kubernetes control plane for #box[self-service]
      #box[multi-region] Cassandra provisioning. Built the Go #box[data-plane]
      proxy for rate limiting, load shedding, and OpenTelemetry tracing.
    - Led #box[zero-downtime] migrations for 10+ product teams onto the shared
      Cassandra platform. Operated the clusters against SLOs with Terraform,
      automated rollouts and rollbacks, and regional failover drills.
    - Wrote the cost and maintenance analysis that led Wolt to choose
      ClickHouse for centralized logging. Built the OpenTelemetry, Vector, and
      Kafka ingestion pipelines.
    - Traced tail latency in a shared job queue to #box[head-of-line] blocking.
      Moved #box[latency-sensitive] jobs onto a dedicated Go worker tier and
      cut p99 job start times across teams.
    - Founded Wolt's Go Chapter and Go hiring track. Wrote the interview
      rubrics and shared Go design standards.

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
  #text(fill: gray, size: 9pt)[Laboratory information system with 100k+ diagnostic orders a month. Started on feature work and later owned external integrations, platform tooling, and production reliability.]

  - Built a Go and PostgreSQL webhook dispatcher that sends lab results to 90+
    diagnostic centers. It uses idempotent retries and SQS #box[dead-letter]
    queues.
  - Moved background jobs out of the Django monolith into a #box[Kafka-backed]
    worker service in Python and FastAPI. The service deploys and scales on its
    own.
  - Built Go edge agents on medical instruments in customer labs to stream
    diagnostic results. Shipped Python and Go SDKs to query #box[time-series]
    instrument data.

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

  - Built and operated the CDC pipeline that streamed PostgreSQL data through
    Kafka to Snowflake for lending analytics.
  - Wrote the Python and Flask backend service that automated credit
    eligibility decisions for microloans.

  #tech("Python", "Flask", "PostgreSQL", "Kafka", "Snowflake")
]

// ---------- skills ----------

= Skills

#skills(
  ("Languages", ("Go (primary)", "Python (primary)", "TypeScript", "SQL")),
  ("Backend & RPC", ("gRPC", "Protobuf", "REST", "Webhooks", "Kafka", "Redis", "Control & data planes")),
  ("Data & storage", ("PostgreSQL", "Cassandra", "ClickHouse", "Snowflake", "CDC pipelines", "Zero-downtime migrations")),
  ("Cloud & SRE", ("Kubernetes", "AWS (EKS, Lambda, SQS, S3)", "Terraform", "OpenTelemetry", "Datadog", "Vector", "SLOs", "Disaster recovery")),
  ("AI systems", ("Production AI agents", "Firecracker sandboxes", "MCP", "AWS Strands", "Agent guardrails", "Agent evals")),
)

// ---------- writing ----------

= Writing

Selected essays from #link("https://rednafi.com", "rednafi.com") (20k+ monthly
readers):

- #link("https://rednafi.com/ai/atelier-not-factory/", "Atelier, not software factory") - Why autonomous software factories break on ambiguous work and how I stay in the loop with coding agents.
- #link("https://rednafi.com/ai/agent-reconciliation-loop/", "Agents as reconciliation loops") - A #box[Kubernetes-style] observe, decide, apply, and report loop for production AI agents.
- #link("https://rednafi.com/system/pg-isolation-ref/", "Postgres as an isolation reference model") - PostgreSQL isolation levels as a way to compare guarantees across relational and #box[non-relational] databases.
- #link("https://rednafi.com/system/pg-wait-for-lsn/", "Reading your own writes with WAIT FOR LSN in Postgres 19") - #box[Read-after-write] consistency on replicas without sticky sessions or polling workarounds.
- #link("https://rednafi.com/go/supervised-fire-and-forget/", "Supervised fire-and-forget in Go") - Bounded worker pools for background tasks with #box[task-owned] contexts, panic recovery, and graceful shutdown.

// ---------- open source & talks ----------

= Open source & talks

- #link("https://github.com/rednafi/rexdiff", "rexdiff") - Go diff viewer for
  reviewing #box[coding-agent] changes inline and sending #box[line-anchored]
  feedback to the session.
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
  org-size: 10.5pt,
  breakable: false,
)[]
