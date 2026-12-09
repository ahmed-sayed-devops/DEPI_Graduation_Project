<div align="center">

# 🚀 DEPI Nexus — FireGrill DevOps Platform

### Production-Oriented Multi-AZ AWS & Self-Managed Kubernetes (RKE2) Platform

**AWS Multi-AZ • Terraform • Ansible • RKE2 • Cilium eBPF • Traefik Gateway API • Trivy DevSecOps • GitHub Actions • Argo CD • Prometheus • Grafana • Loki • Alertmanager**

<p>
  <img src="https://img.shields.io/badge/AWS-Multi--AZ-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white" alt="AWS" />
  <img src="https://img.shields.io/badge/TERRAFORM-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" alt="Terraform" />
  <img src="https://img.shields.io/badge/ANSIBLE-AUTOMATION-EE0000?style=for-the-badge&logo=ansible&logoColor=white" alt="Ansible" />
  <img src="https://img.shields.io/badge/RKE2-KUBERNETES-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white" alt="RKE2 Kubernetes" />
  <img src="https://img.shields.io/badge/CILIUM-eBPF-F8C517?style=for-the-badge&logo=cilium&logoColor=black" alt="Cilium" />
</p>

<p>
  <img src="https://img.shields.io/badge/GATEWAY%20API-TRAEFIK-24A1C1?style=for-the-badge&logo=traefikproxy&logoColor=white" alt="Traefik Gateway API" />
  <img src="https://img.shields.io/badge/GITHUB%20ACTIONS-CI%2FCD-2088FF?style=for-the-badge&logo=githubactions&logoColor=white" alt="GitHub Actions" />
  <img src="https://img.shields.io/badge/TRIVY-DEVSECOPS-1904DA?style=for-the-badge&logo=aquasecurity&logoColor=white" alt="Trivy" />
  <img src="https://img.shields.io/badge/ARGO%20CD-GITOPS-EF7B4D?style=for-the-badge&logo=argo&logoColor=white" alt="Argo CD" />
  <img src="https://img.shields.io/badge/DOCKER-NON--ROOT-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker" />
</p>

<p>
  <img src="https://img.shields.io/badge/PROMETHEUS-METRICS-E6522C?style=for-the-badge&logo=prometheus&logoColor=white" alt="Prometheus" />
  <img src="https://img.shields.io/badge/GRAFANA-DASHBOARDS-F46800?style=for-the-badge&logo=grafana&logoColor=white" alt="Grafana" />
  <img src="https://img.shields.io/badge/LOKI-LOGGING-F5A800?style=for-the-badge&logo=grafana&logoColor=white" alt="Loki" />
  <img src="https://img.shields.io/badge/MONGODB%207-STATEFULSET-47A248?style=for-the-badge&logo=mongodb&logoColor=white" alt="MongoDB" />
  <img src="https://img.shields.io/badge/NODE.JS%2022-API-339933?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js 22" />
  <img src="https://img.shields.io/badge/TELEGRAM-ALERTS-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram Alerts" />
</p>

<p>
  <img src="https://img.shields.io/badge/Program-DEPI%20DevOps%20Track-0A66C2?style=flat-square" alt="DEPI DevOps Track" />
  <img src="https://img.shields.io/badge/Status-5%2F5%20Phases%20Live-2EA44F?style=flat-square" alt="5/5 Phases Live" />
  <img src="https://img.shields.io/badge/Architecture-Multi--AZ%20HA-1F6FEB?style=flat-square" alt="Multi-AZ HA" />
  <img src="https://img.shields.io/badge/Security-Zero--Trust%20%26%20PSS-6F42C1?style=flat-square" alt="Zero-Trust Security" />
  <img src="https://img.shields.io/badge/FinOps-Toggleable%20NAT%20GW-D97706?style=flat-square" alt="FinOps" />
</p>

<br />

Production-oriented cloud-native DevOps platform built from scratch for the **Digital Egypt Pioneers Initiative (DEPI) — DevOps Track Graduation Project**, transforming the legacy **FireGrill** monolith into a fully automated, decoupled 3-tier system on **AWS Multi-AZ** with a private **self-managed RKE2 Kubernetes cluster**, **Cilium eBPF zero-trust networking**, **Traefik Gateway API** L7 routing, shift-left **Trivy DevSecOps scanning**, dual-branch **GitHub Actions + Argo CD GitOps** self-healing delivery, **FinOps cost automation**, and full-stack **Prometheus, Grafana, Loki, and Telegram alerting**.

</div>

---

## 📋 Table of Contents

- [Platform Architecture](#-platform-architecture)
- [Executive Roadmap Infographic](#-executive-roadmap-infographic)
- [End-to-End Traffic Flow & Gateway API Routes](#-end-to-end-traffic-flow--gateway-api-routes)
- [5-Phase Engineering Breakdown](#-5-phase-engineering-breakdown)
- [DevSecOps & Live Security Verification](#-devsecops--live-security-verification)
- [One-Command Provisioning & FinOps](#-one-command-provisioning--finops)
- [Repository Structure](#-repository-structure)
- [Future Production Enhancements](#-future-production-enhancements)
- [Project Team](#-project-team)

---

## 🏗️ Platform Architecture

<!-- Replace the path below with your exact saved image filename -->
<div align="center">
  <img src="docs/DEPI_Cloud_Native_DevSecOps_Architecture.jpeg" alt="DEPI Nexus FireGrill Cloud-Native DevOps Platform Architecture" width="100%" />
</div>

### Live Request & Zero-Trust Traffic Flow

```mermaid
flowchart LR
    U["👤 End Users & DevOps Team"] -->|HTTP :80| ALB["🌐 AWS ALB<br/>depi-nexus-alb<br/>(2 Public Subnets / 2 AZs)"]
    ALB -->|"SG-to-SG :30080<br/>(Workers Only)"| GW["🔀 Traefik Gateway API<br/>depi-gateway (v1.2.0)"]

    GW -->|"Path: /"| FE["🎨 Frontend Pods x2<br/>Nginx Unprivileged :8080<br/>(app ns | UID 101)"]
    GW -->|"Path: /api"| BE["⚙️ Backend Pods x2-4 (HPA)<br/>Node.js 22 :3000<br/>(app ns | UID 1000)"]
    GW -->|"Path: /argocd"| ARGO["🐙 Argo CD v3.6.4<br/>3-Tier ApplicationSet<br/>(argocd ns)"]
    GW -->|"Paths: /grafana<br/>/prometheus /alertmanager"| OBS["📊 Observability Stack<br/>Grafana • Prometheus<br/>Loki • Alertmanager"]

    BE -->|"✅ ALLOWED<br/>Cilium eBPF :27017"| DB[("🍃 MongoDB 7 StatefulSet<br/>5Gi local-path PVC<br/>(database ns | UID 999)")]
    FE -.->|"❌ DROPPED BY CILIUM"| DB
    OBS -->|"Outbound via<br/>Toggleable NAT GW"| TG["✈️ Telegram Bot<br/>DEPI Alerts"]
```

---

## 🗺️ Executive Roadmap Infographic

<!-- Replace the path below with your exact saved DEPI infographic filename -->
<div align="center">
  <img src="docs/DEPI_Grad_Info_graph.jpeg" alt="DEPI DevOps Track Graduation Project Roadmap Infographic" width="100%" />
</div>

---

## 🔀 End-to-End Traffic Flow & Gateway API Routes

All public and administrative traffic enters through a **single Internet-facing AWS ALB (`HTTP :80`)**, forwards strictly via **SG-to-SG** to private worker nodes on **NodePort `30080`**, and fans out through the cluster-wide **Traefik Gateway API (`depi-gateway`)**:

| Path Prefix | Target Service | Namespace | Port | Purpose |
| :--- | :--- | :--- | :---: | :--- |
| **`/`** | `frontend-svc` | `app` | `80 → 8080` | FireGrill Web UI (Nginx Unprivileged, 2 replicas across 2 AZs) |
| **`/api`** | `backend-svc` | `app` | `3000` | Node.js 22 REST API (HPA 2–4 pods, locked `CORS_ORIGIN`) |
| **`/argocd`** | `argocd-server` | `argocd` | `80` | Argo CD GitOps UI managing 3 isolated tier apps |
| **`/grafana`** | `monitoring-grafana` | `monitoring` | `3000` | Custom FireGrill Dashboard-as-Code & Loki Log Explorer |
| **`/prometheus`** | `monitoring-prometheus` | `monitoring` | `9090` | Metrics engine & 8 custom application/infra alerting rules |
| **`/alertmanager`** | `monitoring-alertmanager` | `monitoring` | `9093` | Alert grouping, noise suppression & Telegram routing |

---

## 🧩 5-Phase Engineering Breakdown

### 1️⃣ Phase 1 — Infrastructure as Code, Automation & FinOps
- **Multi-AZ AWS VPC (`10.0.0.0/16`):** Deployed across `us-east-1a` and `us-east-1b` with 2 public subnets (`ALB`, `Bastion`, `NAT GW`) and 2 private subnets (`Master` + `Worker 1` in AZ-A, `Worker 2` in AZ-B).
- **7 vCPU Optimized Footprint:** 3 private `t3.medium` RKE2 nodes (**0 public IPs**) + 1 `t2.micro` Bastion/Ansible controller with a static Elastic IP.
- **Zero-ClickOps Bridge:** Single `terraform apply` provisions AWS networking, least-privilege Security Groups, 4096-bit RSA keypair, auto-generates Ansible `inventory.ini`, and bootstraps RKE2 (`v1.36.6+rke2r1`), Cilium eBPF, Traefik Gateway API, Argo CD, Prometheus, Grafana, and Loki.
- **FinOps Cost Control:** Boolean `enable_nat_gateway` toggle (`count = var ? 1 : 0` with `moved` blocks) destroys NAT Gateway & EIP off-hours while preserving the Bastion EIP, `5Gi` MongoDB PVC, and skipping re-bootstraps via `bootstrap_id`.

### 2️⃣ Phase 2 — App Decoupling, Dockerfiles & Kubernetes Core
- **3-Tier Decoupled Architecture:** Split legacy monolith into `frontend` (`nginxinc/nginx-unprivileged:alpine`, UID `101`), `backend` (multi-stage `node:22-alpine`, UID `1000`), and `mongodb` (`mongo:7` StatefulSet + Headless Service + `5Gi` `local-path` PVC, UID `999`).
- **High Availability & Autoscaling:** `podAntiAffinity` spreads `frontend` and `backend` across `k8s-worker-1` and `k8s-worker-2`; `backend-hpa` scales between **2 and 4 replicas** at **70% CPU**.
- **Zero-Downtime Rollouts & Tuning:** `RollingUpdate (maxSurge: 1, maxUnavailable: 0)` paired with `startup`, `liveness`, and `readiness` probes, graceful `SIGTERM` handling, `TRUST_PROXY=2`, and `KEEP_ALIVE_TIMEOUT_MS=65000` (above AWS ALB's 60s idle timeout to prevent 502s).

### 3️⃣ Phase 3 — DevSecOps & Defense-in-Depth Security
- **Shift-Left CI Scanning:** `.github/workflows/security-scan.yaml` runs **Trivy** automatically on `main` pushes with read-only permissions (`contents: read`) to scan Terraform/K8s manifests (IaC) and newly built Backend/Frontend Docker images (`Alpine 3.25.0`: `0` OS vulnerabilities).
- **Cluster Admission & Pod Hardening:** Kubernetes **Pod Security Standards** (`k8s/security/01-pod-security-standards.yaml`) enforces `baseline` (blocking `privileged` pods) and warns on `restricted` across `app` & `database` namespaces; pods enforce `runAsNonRoot: true`, `automountServiceAccountToken: false`, and least-privilege RBAC (`app-deployer-role`).
- **Zero-Trust Network & Web Hardening:** Cilium eBPF `NetworkPolicy` (`allow-only-backend-to-mongodb`) permits **only** `app=backend` in `app` namespace to reach MongoDB `TCP 27017` and drops `frontend` at the kernel level; Nginx hides versions via `server_tokens off;` + security headers; Backend locks `CORS_ORIGIN` strictly to the AWS ALB DNS.
- **Secrets Hygiene:** Zero secrets committed to Git for Telegram Bot (`K8s Secret`), Docker Hub (`GitHub Secrets`), and SSH Private Key (`.gitignore`, `0400`).

### 4️⃣ Phase 4 — CI/CD & GitOps Self-Healing Delivery
- **Dual-Branch Strategy:** `main` holds application source code, IaC, and workflows; `gitops` holds cluster deployment manifests watched by Argo CD (eliminating CI recursion loops).
- **CI Pipeline (`.github/workflows/ci.yaml`):** Triggered via `workflow_dispatch` on `main`, validates Node 22 syntax (`npm ci`, `node --check`), builds & pushes immutable versioned tags (`fadel87/firegrill:backend-v<run>`, `frontend-v<run>` — never `:latest`), and commits updated tags to `gitops`.
- **Multi-Tier Argo CD ApplicationSet:** Provisions 3 isolated tier apps (`firegrill-frontend`, `firegrill-backend`, `firegrill-database`) with Auto-Sync, Prune, Self-Heal, and a conditional `templatePatch` applying `ignoreDifferences` on `/spec/replicas` for `firegrill-backend` so self-heal never fights the HPA.

### 5️⃣ Phase 5 — Full-Stack Observability, Logging & Alerting
- **Metrics & Dashboards:** `kube-prometheus-stack` tuned for `t3.medium` (Prometheus `5Gi` PVC / 3d retention, Grafana `2Gi` PVC / Cairo TZ) with a **Dashboard-as-Code** ConfigMap (`DEPI Nexus - FireGrill Full-Stack Observability`) auto-loaded by the Grafana sidecar.
- **Centralized Logging:** **Loki** (`SingleBinary`, TSDB v13, `3Gi` PVC) + **Promtail** DaemonSet across all 3 RKE2 nodes, auto-wired to Grafana via `04-loki-datasource.yaml`.
- **Proactive Alerting (`k8s/monitoring/`):** 8 custom `PrometheusRule` alerts (5 App: Frontend/Backend/MongoDB Down, PodCrashLooping, BackendHPAMaxedOut + 3 Infra: Node High CPU/Memory >85%, MongoDB PVC <20% free) routed through `AlertmanagerConfig` (suppressing `Watchdog`/`InfoInhibitor`/`info`) to live **Telegram Bot (`DEPI Alerts`)** for both `FIRING` and `RESOLVED` events.

---

## 🛡️ DevSecOps & Live Security Verification

Every security control is verifiable live against the cluster from the Bastion host:

```bash
# 1. Pod Security Standards (baseline blocks privileged pods)
kubectl -n app run evil-pod --image=alpine \
  --overrides='{"spec":{"containers":[{"name":"evil","image":"alpine","securityContext":{"privileged":true}}]}}'
# Expected: Error from server (Forbidden): pods "evil-pod" is forbidden: violates PodSecurity "baseline:latest": privileged

# 2. Non-Root Runtime Verification (UID 1000 & UID 101)
kubectl -n app exec deploy/backend -- id     # uid=1000(node) gid=1000(node)
kubectl -n app exec deploy/frontend -- id    # uid=101(nginx) gid=101(nginx)

# 3. Disabled ServiceAccount Token Auto-Mount
kubectl -n app exec deploy/backend -- ls /var/run/secrets/kubernetes.io/serviceaccount
# Expected: No such file or directory

# 4. Cilium eBPF Zero-Trust NetworkPolicy (TCP 27017)
kubectl -n app exec deploy/backend -- node -e "const s=require('net').connect(27017,'mongodb.database.svc.cluster.local',()=>{console.log('ALLOWED');s.end()})"
kubectl -n app exec deploy/frontend -- sh -c "nc -zv -w 3 mongodb.database.svc.cluster.local 27017 || echo 'BLOCKED BY CILIUM'"

# 5. Backend CORS Origin Lockdown (Untrusted Origin Rejected vs. ALB Allowed)
ALB="[http://depi-nexus-alb-161483555.us-east-1.elb.amazonaws.com](http://depi-nexus-alb-161483555.us-east-1.elb.amazonaws.com)"
curl -sI -H "Origin: [https://evil-site.com](https://evil-site.com)" "$ALB/api/products" | grep -i access-control || echo "BLOCKED: Origin rejected"
curl -sI -H "Origin: $ALB" "$ALB/api/products" | grep -i access-control
```

---

## ⚡ One-Command Provisioning & FinOps

### Full Cluster Bootstrap
```bash
cd terraform
terraform init
terraform apply -var="enable_nat_gateway=true" --auto-approve
```

### Day-2 Declarative Security & Observability
```bash
kubectl apply -f k8s/security/
kubectl apply -f k8s/monitoring/
```

### FinOps Off-Hours Shutdown & Ordered Boot
```bash
# Shutdown (after stopping Worker 1, Worker 2, Master, Bastion EC2 instances)
cd terraform
terraform apply -var="enable_nat_gateway=false" --auto-approve

# Ordered Production Boot:
# 1. Start Master EC2 first -> wait ~2 min for etcd & RKE2 API
# 2. Start Worker 1, Worker 2 & Bastion EC2 instances
# 3. Re-enable NAT Gateway (argocd_setup is skipped via bootstrap_id)
terraform apply -var="enable_nat_gateway=true" --auto-approve
```

---

## 📁 Repository Structure

```text
DEPI_Graduation_Project/
├── .github/workflows/
│   ├── ci.yaml                         # Node 22 validation, immutable Docker push & GitOps commit
│   └── security-scan.yaml              # Automated Trivy IaC/K8s & Docker image vulnerability scan
├── terraform/                          # Multi-AZ VPC, SGs, ALB, EC2, toggleable NAT GW & Ansible bridge
├── ansible/
│   ├── site.yml                        # 4-play RKE2 + Cilium + local-path + Traefik Gateway API + RBAC
│   ├── argocd.yml                      # Argo CD v3.6.4 Helm deployment + /argocd HTTPRoute
│   ├── monitoring.yml                  # kube-prometheus-stack tuned for t3.medium
│   └── loki.yml                        # Loki SingleBinary + Promtail DaemonSet
├── application/
│   ├── frontend/                       # FireGrill UI, non-root Nginx Dockerfile & hardened nginx.conf
│   └── backend/                        # Node.js 22 Express API, multi-stage Dockerfile & probes
├── argocd/                             # Multi-tier ApplicationSet (3 apps + HPA-safe templatePatch)
├── k8s/
│   ├── frontend/                       # Deployment, Service, HTTPRoute, ServiceAccount
│   ├── backend/                        # Deployment, Service, HPA, ConfigMap, HTTPRoute, ServiceAccount
│   ├── database/                       # MongoDB 7 StatefulSet, Headless Service, Cilium NetworkPolicy
│   ├── security/                       # 01-pod-security-standards.yaml (enforce: baseline)
│   └── monitoring/                     # Rules, AlertmanagerConfig, HTTPRoutes, Loki DS & Dashboard-as-Code
└── docs/                               # Presentation deck, platform architecture & DEPI infographic
```

---

## 🔮 Future Production Enhancements

1. **External Secrets Management:** Migrate demo `backend-secret` & `mongodb-secret` from GitOps manifests to **AWS Secrets Manager + External Secrets Operator (KMS-encrypted)**.
2. **Zero-SSH Admin Perimeter:** Lock `depi-nexus-Bastion-SG` port `22` to a static corporate CIDR or replace SSH entirely with **AWS SSM Session Manager**.

---

## 👥 Project Team

| Phase | Domain | Engineer |
| :---: | :--- | :--- |
| **Phase 1** | Infrastructure as Code, Automation & FinOps | **Ahmed Sayed Abdelbaseer** |
| **Phase 2** | App Decoupling, Dockerfiles & Kubernetes Core | **Diaa Mohamed Hassan** |
| **Phase 3** | DevSecOps Pipeline & Defense-in-Depth Security | **Abdelrahman Qorani Mohamed** |
| **Phase 4** | GitHub Actions CI & Argo CD GitOps | **Mohamed Fadel Abdelhamid** |
| **Phase 5** | Full-Stack Observability, Logging & Alerting | **Hassan Mohamed Abdelwahab Ali** |

---

<div align="center">
  <sub>Built with precision for the <strong>Digital Egypt Pioneers Initiative (DEPI) — DevOps Track Graduation Project</strong>.</sub>
</div>