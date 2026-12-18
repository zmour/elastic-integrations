# Elastic Integrations (zmour)

40 intégrations Elastic Agent / Fleet, prêtes à installer sur une stack Elastic (Kibana `^8.19` ou `^9.1`, sauf indication contraire).
Chaque intégration est aussi proposée à Elastic dans une PR brouillon sur [elastic/integrations](https://github.com/elastic/integrations) (#23157–#23196).

> ⚠️ Statut : 0.1.0, contribution personnelle réalisée avec l'aide de l'IA. Seules `webex` et `vmware_avi` passent les tests `elastic-package` ; les autres n'ont pas encore été testées sur une stack réelle.

## Installer

Les paquets construits (`<nom>.zip` + `all-integrations.zip`) sont publiés dans la [release *latest*](../../releases/latest), reconstruite par GitHub Actions à chaque push sur `main`.

**Une seule intégration (interface Kibana)** : *Integrations → Upload integration*, puis choisir `<nom>.zip`.

**Toutes, ou une sélection (API Fleet)** :

```bash
export KIBANA_URL=https://mon-kibana:5601
export KIBANA_API_KEY=<clé API avec droits Fleet / Integrations>
./install.sh all                  # les 40
./install.sh webex vmware_avi     # une sélection
```

Une fois installée, l'intégration apparaît dans *Integrations → Installed* et s'ajoute à une politique d'agent comme n'importe quelle intégration officielle.

**Développeurs** : `cd packages/<nom> && elastic-package build`, puis `elastic-package install` sur une stack locale.

## Intégrations

| Package | Titre | Description | Kibana |
|---|---|---|---|
| `alibaba_cloud` | Alibaba Cloud ActionTrail | Collect Alibaba Cloud ActionTrail audit events from Simple Log Service (SLS) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `analyst1` | Analyst1 | Collect threat intelligence indicators tasked to an Analyst1 sensor with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `attackiq` | AttackIQ | Collect breach and attack simulation results from AttackIQ with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `authentic8_silo` | Authentic8 Silo | Collect Authentic8 Silo logs (sign-ins, browsing, downloads, uploads, admin audit) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `automox` | Automox | Collect the Automox console audit trail (OCSF events) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `aws_documentdb` | Amazon DocumentDB | Collect Amazon DocumentDB audit logs from CloudWatch Logs with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `azure_devops` | Azure DevOps | Collect the organization audit log from Azure DevOps Services with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `azure_sql` | Azure SQL Database Auditing | Collect Azure SQL Database and Managed Instance audit logs through Azure Event Hubs with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `checkmarx_one` | Checkmarx One | Collect the Checkmarx One audit log (logins, API keys, result triage, configuration) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `circleci` | CircleCI | Collect CircleCI organization audit logs streamed to Amazon S3 with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `cisco_catalyst_center` | Cisco Catalyst Center | Collect audit logs and assurance issues from Cisco Catalyst Center (formerly DNA Center) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `dell_ppdm` | Dell PowerProtect Data Manager | Collect protection activities and alerts from Dell PowerProtect Data Manager with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `fortinet_fortianalyzer` | Fortinet FortiAnalyzer | Receive logs forwarded by FortiAnalyzer (FortiGate, FortiMail, FortiWeb, FortiProxy) over syslog with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `gitguardian` | GitGuardian | Collect audit logs and secret incidents from GitGuardian with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `haveibeenpwned` | Have I Been Pwned | Collect breached accounts of your domains and the breach catalog from Have I Been Pwned with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `hoxhunt` | Hoxhunt | Collect user-reported phishing incidents from Hoxhunt Respond with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `hyperv` | Microsoft Hyper-V | Collect Hyper-V VM management and worker events from the Windows event log with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `ivanti_device_control` | Ivanti Device and Application Control | Collect Ivanti Device and Application Control blocks, audits and device events from the Windows event log with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `jfrog_artifactory` | JFrog Artifactory | Collect request and router access logs from JFrog Artifactory with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `knowbe4` | KnowBe4 | Collect phishing security test results and user risk scores from KnowBe4 with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `material_security` | Material Security | Receive Material Security issue (detection) changes and audit logs by webhook with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `mikrotik` | MikroTik RouterOS | Collect syslog from MikroTik RouterOS devices (firewall, logins, DHCP, configuration changes) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `neo4j` | Neo4j | Collect security and query logs from Neo4j with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `netwrix_privilege_secure` | Netwrix Privilege Secure | Receive Netwrix Privilege Secure (PAM) activity sessions, logins and credential events (CEF over syslog) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `netwrix_threat_manager` | Netwrix Threat Manager | Receive Netwrix Threat Manager threat detections (CEF over syslog) with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `ninjaone` | NinjaOne | Collect activities (alerts, remote actions, logins, script runs) from NinjaOne RMM with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `nutanix` | Nutanix Prism Central | Collect alerts and audit events from Nutanix Prism Central with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `oci` | Oracle Cloud Infrastructure Audit | Collect Oracle Cloud Infrastructure (OCI) audit logs through OCI Streaming with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `onelogin` | OneLogin | Collect events from OneLogin with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `proxmox` | Proxmox VE | Collect cluster tasks and the cluster log from Proxmox Virtual Environment with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `qualys_totalcloud` | Qualys TotalCloud CSPM | Collect cloud posture control evaluations (CSPM) for AWS, Azure and GCP from Qualys TotalCloud with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `shodan` | Shodan | Collect the internet exposure (open services and vulnerabilities) of your public IP addresses from Shodan with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `teamviewer` | TeamViewer | Collect audit events and connection reports from TeamViewer with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `thinkst_canary` | Thinkst Canary | Collect incidents from Thinkst Canary honeypots and Canarytokens with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `twingate` | Twingate | Collect Twingate network access events, audit logs and DNS filtering logs synced to Amazon S3 with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `unifi` | Ubiquiti UniFi | Receive UniFi Network SIEM events (CEF) and UniFi gateway firewall logs over syslog with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `vanta` | Vanta | Collect compliance test results and vulnerabilities from Vanta with Elastic Agent. | `^8.19.0 || ^9.1.0` |
| `vmware_avi` | VMware NSX Advanced Load Balancer (Avi) | Receive NSX Advanced Load Balancer (Avi) application/WAF logs and controller events over syslog with Elastic Agent. | `^9.4.0` |
| `webex` | Cisco Webex Control Hub | Collect admin audit events and user sign-in/sign-out events from Cisco Webex Control Hub with Elastic Agent. | `^9.4.0` |
| `zendesk` | Zendesk | Collect audit logs from Zendesk with Elastic Agent. | `^8.19.0 || ^9.1.0` |

## Prochaines intégrations

Le [lot 3 : décision Go / No-Go](docs/lot3-go-no-go.md) liste les intégrations retenues, en réserve ou écartées, avec les preuves de chaque décision.

## Licence

Elastic License 2.0 (`source.license` de chaque manifest).
