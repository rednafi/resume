// Resume - Redowan Delowar
//
// Build:  typst compile resume.typ resume-redowan-delowar.pdf
//
// Extending this file:
//   - New job:        copy a #role(...)[...] block and edit the fields.
//                     The first paragraph inside the block is the scope line
//                     (team, position, what it was responsible for). Bullets follow.
//   - New bullet:     add a "- ..." line inside the block. One idea, at most
//                     three lines. Tools go last in parentheses or not at all.
//   - New skill tag:  add a string to the skills list.
//   - New section:    write "= Section Name" and content below it.
// No other formatting knobs need touching.
//
// Tense convention: present for ongoing work in the current role,
// past for completed initiatives and all previous roles.
// Punctuation: no semicolons, no em or en dashes. Hyphens only.

// ---------- document setup ----------

#set document(title: "Redowan Delowar - Resume", author: "Redowan Delowar")
#set page(paper: "a4", margin: (x: 1.6cm, top: 1.3cm, bottom: 1.3cm))
#set text(font: "Helvetica Neue", size: 10pt)
#set par(justify: false, leading: 0.5em)
#set list(indent: 0.4em, spacing: 0.55em)

#let gray = luma(110)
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
  v(1.0em)
  block(text(size: 8.5pt, weight: "medium", tracking: 0.14em, fill: gray, upper(it.body)))
  v(-0.55em)
  line(length: 100%, stroke: 0.5pt + rule-gray)
  v(0.1em)
}

// One job entry. Line 1: company in bold caps on the left, dates right-aligned.
// Line 2: gray "title | location". Then the body (scope line and bullets).
// The whole entry is one unbreakable block so a job never splits across pages.
#let role(org: "", title: "", location: "", dates: "", org-size: 11pt, body) = block(breakable: false)[
  #v(0.5em)
  #grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    text(size: org-size, weight: "bold", tracking: 0.03em, upper(org)),
    text(fill: gray, size: 9.5pt, dates),
  )
  #v(-0.45em)
  #text(fill: gray, size: 9.5pt)[#title | #location]
  #v(-0.15em)
  #body
]

// Skills table: gray label on the left, comma-separated items on the right.
// Takes (label, items) pairs and lays them out as one grid.
#let skills(..rows) = grid(
  columns: (8.4em, 1fr),
  column-gutter: 0.5em,
  row-gutter: 0.45em,
  ..rows.pos().map(((label, items)) => (
    align(left + top, text(fill: gray, label)),
    items.join(", "),
  )).flatten(),
)

// ---------- header ----------

#text(size: 17pt, weight: "bold", tracking: 0.04em)[REDOWAN DELOWAR]

#v(-0.35em)
#text(size: 11pt, weight: "medium")[Senior Software Engineer | Platform, Backend & Distributed Systems]

#v(-0.35em)
#text(fill: gray, size: 9.5pt)[
  Berlin, Germany |
  #link("https://github.com/rednafi", "github.com/rednafi") |
  #link("https://linkedin.com/in/rednafi", "linkedin.com/in/rednafi") |
  #link("mailto:redowan.nafi@gmail.com", "redowan.nafi@gmail.com") |
  +49 157 54763903
]

#v(0.15em)
Senior Software Engineer with 8+ years building and operating production
systems. Started as a product engineer and now builds the platform
infrastructure that teams across Wolt and DoorDash rely on. Owns systems end
to end, including #box[on-call] and incident command, and is drawn to how
distributed systems fail at scale. Writes at
#link("https://rednafi.com", "rednafi.com") (20k+ monthly readers).

// ---------- experience ----------

= Experience

#role(
  org: "Wolt, a DoorDash company",
  title: "Senior Software Engineer",
  location: "Berlin, Germany",
  dates: "Oct 2023 - Present",
)[
  Platform engineer for the shared data and observability infrastructure that
  product teams across Wolt and DoorDash build on. Also shipped product backend
  on the merchant side and served on its SRE rotation.

  - Own the Cassandra platform shared by Wolt and DoorDash, including
    #box[self-service] cluster management for product teams and a Go data plane
    for client access and query observability.
  - Migrate product teams across Wolt and DoorDash onto a shared
    #box[multi-tenant], #box[multi-region] database.
  - Operate the platform against SLOs the team defined, with infrastructure as
    code, automated rollouts and rollbacks, and scheduled backup, restore and
    regional failover drills.
  - Worked on Wolt's centralized log platform (OpenTelemetry, Vector, Kafka,
    ClickHouse) and ran the cost and maintenance analysis behind its storage
    choice.
  - Built and ran backend services on Kubernetes for Wolt Drive, the
    #box[delivery-as-a-service] product operating in 32 European countries, and
    owned the support backend and a set of internal gRPC services (Go, Python,
    TypeScript).
  - Traced tail latency in the shared job queue to #box[head-of-line] blocking
    and split #box[latency-sensitive] jobs onto their own Go worker tier,
    bringing p99 #box[job-start] latency down for every team on the queue.
]

#role(
  org: "Dendi",
  title: "Software Engineer",
  location: "Remote (US)",
  dates: "Sep 2020 - Jul 2023",
)[
  Product engineer on a laboratory information system processing 100k+ orders
  a day. Grew from feature work into owning the integrations and platform
  tooling around it, and the production support that came with them.

  - Designed the webhook dispatcher that pushes test results to 90+ diagnostic
    centers, with retries and #box[dead-lettering] so a failing endpoint on the
    customer side never loses a result (Go, SQS, PostgreSQL, Lambda).
  - Moved job execution out of the Django monolith into a #box[Kafka-backed]
    orchestration service that deploys and scales independently of it (Python,
    FastAPI).
  - Connected a fleet of medical instruments in customer labs to the backend,
    with Go agents running on the instruments themselves.
  - Shipped the Python and Go client tooling engineers used to work with
    #box[time-series] instrument data.
]

#role(
  org: "ShopUp",
  title: "Software Engineer",
  location: "Dhaka, Bangladesh",
  dates: "Sep 2018 - Aug 2020",
)[
  Engineer on the lending team, owning the data pipelines and backend tooling
  behind loan decisions.

  - Owned the CDC pipeline (PostgreSQL, Kafka, Snowflake) behind the lending
    team's #box[near-real-time] analytics.
  - Automated #box[credit-eligibility] decisions for microloans (Flask).
  - Wrote the internal and developer tooling the data and lending teams worked
    from (Python, FastAPI, Flask, Django).
]

// ---------- skills ----------

= Skills

#skills(
  ("Languages", ("Go", "Python", "TypeScript", "SQL", "Kotlin")),
  ("Infrastructure", ("AWS (EKS, EC2, S3, Lambda, IAM)", "Kubernetes", "Terraform", "Envoy", "Nginx")),
  ("Messaging & RPC", ("Kafka", "RabbitMQ", "SQS", "gRPC")),
  ("Observability", ("OpenTelemetry", "Grafana", "Datadog", "Vector")),
  ("Data & storage", ("Cassandra", "PostgreSQL", "ClickHouse", "DynamoDB", "MongoDB", "Elasticsearch", "Snowflake")),
  ("Reliability", ("SLOs", "On-call", "Incident command", "Disaster recovery", "Capacity planning")),
  ("AI tooling", ("Pi, omp and OpenCode harnesses with Anthropic, OpenAI and Google models",)),
)

// ---------- open source & community ----------

= Open Source & Community

- Creator and maintainer of
  #link(
    "https://github.com/rednafi/fastapi-nano",
    "fastapi-nano",
  ) (1k+ GitHub stars) and several Go and Python developer tools.
- #link(
    "https://www.youtube.com/watch?v=AtSutJ2rSr8",
    "Spoke at GDG Berlin",
  ) on Go interface segregation and joined the
  #link(
    "https://cupogo.dev/episodes/whats-coming-in-go-1-25-plus-redowan-delowar-on-what-makes-go-different-from-other-languages",
    "Cup o' Go podcast",
  ) to discuss Go design and dependency injection.

// ---------- education ----------

= Education

#role(
  org: "Ahsanullah University of Science & Technology",
  title: "BSc, Electrical & Electronic Engineering",
  location: "Dhaka, Bangladesh",
  dates: "2014 - 2018",
  org-size: 10pt,
)[]
