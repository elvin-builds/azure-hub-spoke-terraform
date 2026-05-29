# Portfolio Roadmap

A deliberate sequence, not a pile of random repos. Each project adds one market-rewarded skill and builds on the last. Recruiters should be able to see a story: *infrastructure engineer who can now build, automate, and run cloud platforms.*

---

## Project 1 — Azure Hub-Spoke Landing Zone (Terraform) ← you are here
**Skill shown:** cloud networking + network security + Infrastructure as Code
**Why it leads:** plays directly to the network/security depth most cloud candidates lack. This is the differentiator. Ship it first.
**Done when:** `terraform apply` builds the topology, you've captured a screenshot of the deployed VNets + peering in the Azure portal, the README is polished, and it's pushed to GitHub. Then `terraform destroy`.

## Project 2 — CI/CD for the Terraform (GitHub Actions)
**Skill shown:** automation, GitOps, pipeline thinking — the "DevOps" half
**What it is:** a workflow that runs `terraform fmt`, `validate`, and `plan` on every pull request, and `apply` on merge to main. Add a linting/security scan step (tfsec or checkov).
**Why second:** turns "I wrote Terraform" into "I operate Terraform like a team would." This is the line item that moves you from sysadmin-who-scripts to platform engineer.

## Project 3 — AKS cluster into a spoke (toward CKA)
**Skill shown:** Kubernetes, container orchestration — the single biggest salary lever in the market
**What it is:** deploy a managed AKS cluster into one of your spokes, expose a sample app, document the networking. Aligns with your CKA cert (Oct–Nov).
**Why third:** Kubernetes + security depth is repeatedly named as the profile that gets multiple offers fastest. Land this and your CKA together.

## Project 4 — Observability stack (Prometheus + Grafana, or Azure Monitor)
**Skill shown:** monitoring, SRE-adjacent reliability work
**Why last:** you already run Grafana/Zabbix at work — this is a fast win that rounds out the "I can run what I build" story. Reuses existing strength.

---

## Rules for this roadmap

- **One at a time.** Finish and ship project 1 before touching project 2. A single complete, polished repo beats four half-built ones. Half-built repos actively hurt you.
- **Ship beats perfect.** A deployed-and-documented project 1 today is worth more than a "perfect" one in three weeks. Push it, then improve it in the open.
- **Every project gets a real README** with an architecture diagram and a "what this demonstrates" section. The README is what the recruiter actually reads. The code is what they spot-check.
- **Pin each repo** on your GitHub profile and link it from both CVs and LinkedIn.

The cert roadmap and the portfolio roadmap are the same roadmap: Terraform Associate ↔ projects 1–2, AKS/CKA ↔ project 3. You're not adding work — you're making the work you're already doing *visible*.
