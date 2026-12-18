# Lot 3 : décision Go / No-Go (18/12/2026)

Sélection de nouvelles intégrations Elastic parmi les plus demandées par la communauté, avant toute spec.
Version tableur : [lot3-go-no-go.csv](lot3-go-no-go.csv).

**Résultat :** 49 APPROVE, 1 REDESIGN, 10 en réserve, 18 EXCLUDE, 6 HOLD.

## Méthode

Chaque candidat passe la matrice suivante, dans l'ordre ; la première condition remplie décide.

| Condition | Décision |
|---|---|
| Déjà au catalogue Elastic Integrations | EXCLUDE |
| PR déjà ouverte sur elastic/integrations pour la même source | EXCLUDE |
| Elastic la construit (issue assignée, epic) | EXCLUDE / HOLD |
| L'éditeur envoie déjà nativement vers Elastic | EXCLUDE |
| Déjà couverte par une intégration générique | EXCLUDE |
| Déjà construite ou soumise dans les lots précédents | EXCLUDE |
| Recouvrement partiel avec une valeur propre | REDESIGN |
| Aucun équivalent et valeur mesurable | APPROVE |

Preuves vérifiées le 18/12/2026 :

- **Catalogue** : liste `packages/` d'elastic/integrations (525 packages).
- **PR** : les 405 PR ouvertes sur elastic/integrations.
- **Demande** : issues « [New Integration] » ouvertes et fermées, Elastic Discuss, et connecteurs existants chez Microsoft Sentinel (Content Hub), Google SecOps (parsers par défaut), Datadog, Splunkbase et Sumo Logic.
- **Envoi natif vers Elastic** : vérifié dans la doc des éditeurs pour une vingtaine de candidats ; « Non vérifiée » signifie que ce contrôle reste à faire en phase 1, avant la spec.
- La colonne « Collecte envisagée » est une hypothèse à confirmer avec la doc officielle de chaque éditeur.

## APPROVE et REDESIGN

| Rang | Package | Produit | Décision | Preuve de demande | Envoi natif vers Elastic | Collecte envisagée (à confirmer phase 1) | Valeur ajoutée | Lien de preuve |
|---|---|---|---|---|---|---|---|---|
| 1 | `kong` | Kong Gateway / AI Gateway | APPROVE | Issue elastic #19687 (Kong AI Gateway) ; parser Google SecOps ; intégration Datadog | Aucune (pas de plugin Elastic officiel, seulement Logstash communautaire) | http_endpoint (plugin http-log) + filestream access/error | Logs API et IA (latences, consommateurs, routes) en ECS http/url/user, détection d'abus d'API | [lien](https://github.com/elastic/integrations/issues/19687) |
| 2 | `buildkite` | Buildkite | APPROVE | Issue elastic #18165 ; intégration Datadog | Aucune (API REST + EventBridge) | CEL : /v2/organizations/{org}/audit_events (Enterprise) | Audit CI/CD (jetons d'agent, pipelines, accès) pour la supply chain | [lien](https://github.com/elastic/integrations/issues/18165) |
| 3 | `censys` | Censys ASM | APPROVE | Issue elastic #14089 ; Sentinel (Censys) ; parser Google SecOps | Non vérifiée | CEL : API ASM (risques, logbook) | Surface d'attaque externe corrélée aux logs internes | [lien](https://github.com/elastic/integrations/issues/14089) |
| 4 | `orca_security` | Orca Security | APPROVE | Issue elastic #1143 (fermée sans package) ; Sentinel ; Datadog ; Google SecOps SOAR | Aucune (Datadog natif, pas Elastic) | CEL : API alertes Orca | Alertes CNAPP (AWS/Azure/GCP) dans Elastic Security | [lien](https://docs.datadoghq.com/integrations/orca_security) |
| 5 | `illumio_core` | Illumio Core (PCE) | APPROVE | Issue elastic #1150 ; Sentinel (3 solutions) ; parser Google SecOps | Aucune (syslog JSON/CEF) | Syslog UDP/TCP (événements auditables + trafic) | Flux bloqués/autorisés de micro-segmentation en ECS network | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/illumio-core) |
| 6 | `sap_security_audit` | SAP NetWeaver Security Audit Log | APPROVE | Issue elastic #13788 ; Sentinel (SAP) ; Google SecOps (SAP) | Non vérifiée | filestream / syslog du Security Audit Log | Connexions, transactions sensibles, changements de rôles SAP | [lien](https://github.com/elastic/integrations/issues/13788) |
| 7 | `cofense_intelligence` | Cofense Intelligence (ThreatHQ) | APPROVE | Demande Elastic Discuss (avr. 2026) ; Sentinel (CofenseIntelligence) | Aucune (pas de STIX, d'où la demande) | CEL : API v2 ThreatHQ → threat.indicator | Indicateurs de phishing utilisables par les règles d'indicator match | [lien](https://discuss.elastic.co/t/cofense-intelligence-ti-integration/386065) |
| 8 | `cofense_triage` | Cofense Triage | APPROVE | Datadog ; parser Google SecOps + SOAR ; FortiSOAR | Aucune trouvée | CEL : API v2 OAuth2 (rapports, clusters, indicateurs) | Phishing signalé par les utilisateurs, lié aux logs mail | [lien](https://docs.datadoghq.com/integrations/cofense-triage/) |
| 9 | `ossec` | OSSEC | APPROVE | Sentinel ; Datadog ; parser Google SecOps | Non vérifiée | filestream alerts.json + syslog | Alertes HIDS/FIM en ECS host/file/rule | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/ossec) |
| 10 | `openvpn` | OpenVPN Access Server | APPROVE | Sentinel ; Datadog (openvpn) | Non vérifiée | filestream / syslog | Connexions VPN (user, IP, durée) pour détection d'accès anormaux | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/OpenVPN) |
| 11 | `jboss_wildfly` | JBoss EAP / WildFly | APPROVE | Sentinel (JBoss) ; Datadog (jboss_wildfly) | Non vérifiée | filestream server.log + audit-log | Logs serveur d'appli Java absents du catalogue (Tomcat/WebSphere y sont) | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/JBoss) |
| 12 | `iboss` | iboss Zero Trust SASE | APPROVE | Sentinel ; Datadog ; Google SecOps ; add-on Splunk | Aucune trouvée (Splunk/syslog) | Syslog (web, DLP, audit) | Logs proxy/SWG cloud en ECS url/http/user | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/iboss-webproxy) |
| 13 | `lacework` | Lacework FortiCNAPP | APPROVE | Datadog ; parser Google SecOps | Aucune (canaux webhook, Splunk, Sumo) | http_endpoint (canal d'alerte webhook) | Alertes CNAPP/conteneurs | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/lacework) |
| 14 | `aqua_security` | Aqua Security | APPROVE | Datadog ; Google SecOps ; app Sumo Logic | Aucune (Sumo, Security Lake, webhook) | http_endpoint / syslog (Log Management) | Audit et runtime conteneurs/Kubernetes | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/aqua-security) |
| 15 | `cohesity` | Cohesity Helios / DataProtect | APPROVE | Datadog ; Google SecOps ; Splunk ; QRadar | Aucune trouvée | CEL : API Helios v2 (audit + alertes) | Détection ransomware côté sauvegarde | [lien](https://docs.datadoghq.com/integrations/crest-data-systems-cohesity-helios/) |
| 16 | `commvault` | Commvault | APPROVE | Sentinel (Security IQ) ; Google SecOps (2 parsers) | Aucune (connecteur SIEM syslog/webhook) | Syslog / http_endpoint (connecteur SIEM) | Alertes et audit sauvegarde | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/commvault) |
| 17 | `druva` | Druva Data Security Cloud | APPROVE | Sentinel ; Splunk ; Sumo ; CrowdStrike ; Google SecOps | Aucune trouvée | CEL : Events API OAuth2 (curseur tracker) | Anomalies de données, connexions, restaurations | [lien](https://developer.druva.com/docs/event-apis) |
| 18 | `veritas_netbackup` | Veritas NetBackup | APPROVE | Sentinel ; add-on Splunk ; Google SecOps | Aucune (syslog OCSF) | Syslog (audit OCSF) / API REST | Audit sauvegarde et anomalies ransomware | [lien](https://www.veritas.com/support/en_US/article.100071050) |
| 19 | `semperis_dsp` | Semperis Directory Services Protector | APPROVE | Sentinel ; Splunkbase ; Google SecOps ; XSIAM | Aucune (Sentinel et Splunk seulement) | winlog / syslog (IoE, IoC, changements AD) | Changements AD et indicateurs d'exposition | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/semperis-dsp) |
| 20 | `halcyon` | Halcyon Anti-Ransomware | APPROVE | Sentinel ; Google SecOps ; Hunters ; Stellar Cyber | Aucune trouvée | CEL : API alertes/événements ou S3 | Détections ransomware | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/halcyon) |
| 21 | `lookout_mes` | Lookout Mobile Endpoint Security | APPROVE | Sentinel ; Splunkbase (2 apps) ; Google SecOps ; Sekoia | Aucune trouvée | CEL : Mobile Intelligence API (menaces, audit, appareils) | Menaces mobiles corrélées aux postes | [lien](https://docs.cloud.google.com/chronicle/docs/ingestion/default-parsers/lookout-mobile-endpoint-security) |
| 22 | `securityscorecard` | SecurityScorecard | APPROVE | Sentinel ; Splunkbase ; XSIAM ; Sumo Logic | Aucune trouvée | CEL : API (scores, issues, historique) | Risque tiers et notation dans Elastic | [lien](https://xsoar.pan.dev/docs/reference/integrations/security-scorecard-event-collector) |
| 23 | `databricks` | Databricks | APPROVE | Sentinel ; app Sumo Logic (Databricks Audit) | Aucune trouvée | aws-s3 (livraison audit) ou CEL (system tables) | Audit des accès aux données et des jetons | [lien](https://www.sumologic.com/help/llm/docs/integrations/saas-cloud/databricks-audit.md) |
| 24 | `netapp_ontap` | NetApp ONTAP | APPROVE | Sentinel (Ransomware Resilience) ; Google SecOps (ONTAP, SAN, BlueXP) | Non vérifiée | Syslog (EMS, audit) | Audit stockage et protection anti-ransomware | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/NetApp%20Ransomware%20Resilience) |
| 25 | `nasuni` | Nasuni File Platform | APPROVE | Sentinel ; Google SecOps | Non vérifiée | Syslog | Audit fichiers et alertes ransomware | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Nasuni) |
| 26 | `cisco_wsa` | Cisco Secure Web Appliance (WSA) | APPROVE | Sentinel (CiscoWSA) ; Google SecOps | Non vérifiée | Syslog / filestream access logs (squid, W3C) | Logs proxy on-prem Cisco en ECS | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/CiscoWSA) |
| 27 | `onapsis` | Onapsis Platform | APPROVE | Sentinel (Defend + Platform) ; Google SecOps | Non vérifiée | Syslog | Alertes de sécurité SAP | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Onapsis%20Platform) |
| 28 | `mulesoft` | MuleSoft Anypoint | APPROVE | Sentinel ; Google SecOps | Non vérifiée | CEL : Audit Log API Anypoint | Audit plateforme d'intégration | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Mulesoft) |
| 29 | `one_identity_safeguard` | One Identity Safeguard | APPROVE | Sentinel ; Google SecOps (Identity Manager, TPAM) | Non vérifiée | Syslog | Sessions et accès privilégiés (PAM) | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/OneIdentity) |
| 30 | `marklogic` | MarkLogic Server | APPROVE | Sentinel (MarkLogicAudit) ; Datadog | Non vérifiée | filestream (audit logs) | Audit base de données (niche) | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/MarkLogicAudit) |
| 31 | `silverfort` | Silverfort | APPROVE | Sentinel ; Sekoia | Aucune trouvée (CEF syslog) | Syslog CEF (cef_parse + champs Silverfort) | Authentifications et MFA à risque ; les champs cs* sont mappés, au-delà du CEF générique | [lien](https://docs.sekoia.io/integration/categories/iam/silverfort_universal_mfa/) |
| 32 | `hubspot` | HubSpot | APPROVE | Sentinel (Hubspot) | Non vérifiée | CEL : API Account activity / audit logs | Audit d'un CRM SaaS très répandu | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Hubspot) |
| 33 | `miro` | Miro | APPROVE | Sentinel (Miro) | Non vérifiée | CEL : Audit logs API (Enterprise) | Partage et exfiltration de tableaux | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Miro) |
| 34 | `tenable_identity_exposure` | Tenable Identity Exposure (ex-Tenable.ad) | APPROVE | Sentinel (TenableAD) | Non vérifiée | Syslog IoE/IoA | Indicateurs d'attaque AD | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/TenableAD) |
| 35 | `ctera` | CTERA | APPROVE | Sentinel (CTERA) | Non vérifiée | Syslog | Audit fichiers et alertes ransomware | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/CTERA) |
| 36 | `bigid` | BigID | APPROVE | Sentinel (BigID) | Non vérifiée | CEL : API | Découverte de données sensibles (DSPM) | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/BigID) |
| 37 | `valimail` | Valimail Enforce | APPROVE | Sentinel (ValimailEnforce) | Non vérifiée | CEL : API | DMARC et usurpation de domaine | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/ValimailEnforce) |
| 38 | `ti_vmray` | VMRay | APPROVE | Sentinel (VMRay) | Non vérifiée | CEL : API (analyses, IOC) | IOC issus de sandbox | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/VMRay) |
| 39 | `ti_joe_sandbox` | Joe Sandbox | APPROVE | Sentinel (JoeSandbox) | Non vérifiée | CEL : API | IOC issus de sandbox | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/JoeSandbox) |
| 40 | `ti_reversinglabs` | ReversingLabs | APPROVE | Sentinel (ReversingLabs) | Non vérifiée | CEL : TAXII / feeds | Renseignement sur les fichiers | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/ReversingLabs) |
| 41 | `ti_silent_push` | Silent Push | APPROVE | Sentinel (SilentPush) | Non vérifiée | CEL : feeds | Infrastructures malveillantes (IOFA) | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/SilentPush) |
| 42 | `hyas_protect` | HYAS Protect | APPROVE | Sentinel (HYAS Protect) | Non vérifiée | CEL : API (logs DNS de protection) | Blocages DNS protecteur | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/HYAS%20Protect) |
| 43 | `ti_feedly` | Feedly Threat Intelligence | APPROVE | Sentinel (Feedly) | Non vérifiée | CEL : API STIX | IOC extraits des articles et rapports | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Feedly) |
| 44 | `ti_lumen` | Lumen Defender Threat Feed | APPROVE | Sentinel | Non vérifiée | CEL : feed | IOC Black Lotus Labs | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Lumen%20Defender%20Threat%20Feed) |
| 45 | `ti_cyjax` | Cyjax | APPROVE | Sentinel (Cyjax) | Non vérifiée | CEL : API | IOC et menaces ciblées | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Cyjax) |
| 46 | `zimperium` | Zimperium MTD | APPROVE | Sentinel | Aucune trouvée | CEL / http_endpoint (zConsole) | Menaces mobiles | [lien](https://learn.microsoft.com/azure/sentinel/data-connectors/zimperium-mobile-threat-defense) |
| 47 | `samsung_knox` | Samsung Knox Asset Intelligence | APPROVE | Sentinel | Non vérifiée | CEL : API | Parc mobile Samsung et événements de sécurité | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Samsung%20Knox%20Asset%20Intelligence) |
| 48 | `arista_ndr` | Arista NDR (ex-Awake) | APPROVE | Sentinel (AristaAwakeSecurity) | Non vérifiée | Syslog / API | Détections NDR | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/AristaAwakeSecurity) |
| 49 | `transmit_security` | Transmit Security | APPROVE | Sentinel (TransmitSecurity) | Non vérifiée | CEL : API | Fraude et authentification client (CIAM) | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/TransmitSecurity) |
| 50 | `aerospike` | Aerospike | REDESIGN | Issue elastic #9344 ; Datadog | Non vérifiée | Métriques (exporter Prometheus) + logs | La collecte Prometheus générique couvre déjà les métriques brutes : ne garder que les dashboards dédiés et les logs | [lien](https://github.com/elastic/integrations/issues/9344) |

## Réserve

| Rang | Package | Produit | Preuve de demande | Collecte envisagée (à confirmer phase 1) | Valeur ajoutée | Lien de preuve |
|---|---|---|---|---|---|---|
| R1 | `securitybridge` | SecurityBridge | Sentinel (SecurityBridge App) | Syslog | Sécurité SAP | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/SecurityBridge%20App) |
| R2 | `pulumi` | Pulumi Cloud | Sentinel (PulumiCloudAuditLogs) | CEL : audit logs API | Audit infra-as-code | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/PulumiCloudAuditLogs) |
| R3 | `netcraft` | Netcraft | Sentinel (NetcraftIntegrationGateway) | CEL / webhook | Phishing et takedowns de marque | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/NetcraftIntegrationGateway) |
| R4 | `nordpass` | NordPass Business | Sentinel (NordPass) | CEL : API | Audit gestionnaire de mots de passe | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/NordPass) |
| R5 | `perimeter81` | Check Point Harmony SASE (Perimeter 81) | Sentinel (Perimeter 81) | CEL : API audit | Accès ZTNA/VPN cloud | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Perimeter%2081) |
| R6 | `entrust_idaas` | Entrust Identity as a Service | Sentinel | CEL : API | Authentifications IdP | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Entrust%20identity%20as%20Service) |
| R7 | `ti_spur` | Spur | Sentinel (Spur) | CEL : enrichissement IP | Proxies résidentiels et VPN | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Spur) |
| R8 | `radiflow` | Radiflow iSID | Sentinel (Radiflow) | Syslog CEF | Détections OT | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Radiflow) |
| R9 | `cynerio` | Cynerio | Sentinel (Cynerio) | Syslog / API | Sécurité IoT médical | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Cynerio) |
| R10 | `sonarqube` | SonarQube | Datadog (sonarqube) | filestream / API | Logs et audit qualité de code | [lien](https://github.com/DataDog/integrations-core) |

## EXCLUDE et HOLD

| Package | Produit | Décision | Catalogue / PR Elastic (18/12/2026) | Envoi natif vers Elastic | Valeur ajoutée | Lien de preuve |
|---|---|---|---|---|---|---|
| `tailscale` | Tailscale | EXCLUDE | Absent, aucune PR | Oui : log streaming natif vers Elasticsearch | Envoi natif déjà documenté par l'éditeur | [lien](https://tailscale.com/docs/features/logging/log-streaming) |
| `acronis` | Acronis Cyber Protect Cloud | EXCLUDE | Absent, aucune PR | Oui : intégration Elastic documentée (SIEM Connector) | Ingestion Elastic documentée par l'éditeur | [lien](https://www.acronis.com/en/integrations/elastic/) |
| `fastly` | Fastly | EXCLUDE | Absent, aucune PR | Oui : endpoint de log streaming Elasticsearch | Envoi natif | [lien](https://docs.fastly.com/en/guides/log-streaming-elasticsearch) |
| `delinea_secret_server` | Delinea Secret Server | EXCLUDE | Existe déjà : thycotic_ss | — | Déjà au catalogue | [lien](https://github.com/elastic/integrations/tree/main/packages/thycotic_ss) |
| `macos_unified_logs` | macOS Unified Logs | EXCLUDE | Existe déjà : unifiedlogs | — | Déjà au catalogue | [lien](https://github.com/elastic/integrations/issues/21060) |
| `projectdiscovery` | ProjectDiscovery Cloud | EXCLUDE | Existe déjà : projectdiscovery | — | Déjà au catalogue | [lien](https://github.com/elastic/integrations/issues/15061) |
| `crowdsec` | CrowdSec | EXCLUDE | Existe déjà : crowdsec | — | Déjà au catalogue | [lien](https://github.com/elastic/integrations/issues/21086) |
| `ti_whoisfreaks` | WhoisFreaks | EXCLUDE | Existe déjà : ti_whoisfreaks | — | Déjà au catalogue | [lien](https://github.com/elastic/integrations/issues/21000) |
| `virustotal` | VirusTotal | EXCLUDE | Couvert par ti_google_threat_intelligence | — | Déjà couvert | [lien](https://github.com/elastic/integrations/tree/main/packages/ti_google_threat_intelligence) |
| `urlhaus` | URLhaus | EXCLUDE | Couvert par ti_abusech | — | Déjà couvert | [lien](https://github.com/elastic/integrations/tree/main/packages/ti_abusech) |
| `wallix_bastion` | WALLIX Bastion | EXCLUDE | PR ouverte #18639 (IOITI) | — | PR déjà ouverte | [lien](https://github.com/elastic/integrations/pull/18639) |
| `cyberhaven` | Cyberhaven | EXCLUDE | PR ouverte #22983 (crestdatasystems) | — | PR déjà ouverte | [lien](https://github.com/elastic/integrations/pull/22983) |
| `leef` | Log Event Extended Format | EXCLUDE | PR ouverte #22931 | — | PR déjà ouverte | [lien](https://github.com/elastic/integrations/pull/22931) |
| `openshift` | Red Hat OpenShift Logging | EXCLUDE | PR ouverte #22758 | — | PR déjà ouverte | [lien](https://github.com/elastic/integrations/pull/22758) |
| `cisco_secure_access` | Cisco Secure Access | EXCLUDE | Issue assignée chez Elastic | — | Elastic la construit | [lien](https://github.com/elastic/integrations/issues/21169) |
| `dragos` | Dragos | EXCLUDE | Issue assignée chez Elastic | — | Elastic la construit | [lien](https://github.com/elastic/integrations/issues/23234) |
| `horizon3_nodezero` | Horizon3.ai NodeZero | EXCLUDE | Issue assignée chez Elastic | — | Elastic la construit | [lien](https://github.com/elastic/integrations/issues/23104) |
| `cursor_analytics` | Cursor Analytics | EXCLUDE | Issue assignée ; package cursor existe | — | Elastic la construit | [lien](https://github.com/elastic/integrations/issues/17709) |
| `pure_storage` | Pure Storage FlashArray | HOLD | Absent, aucune PR | À vérifier : Pure cite Elastic parmi ses intégrations SIEM | Vérifier d'abord la doc Pure/Elastic | [lien](https://www.purestorage.com/content/dam/pdf/en/solution-briefs/sb-optimize-your-security-analytics.pdf) |
| `qualys_fim` | Qualys File Integrity Monitoring | HOLD | Absent, aucune PR | Non vérifiée | Issue close sans package visible : vérifier pourquoi | [lien](https://github.com/elastic/integrations/issues/10806) |
| `ovhcloud_network_security` | OVHcloud Network Security | HOLD | Absent, aucune PR | Non vérifiée | Issue close sans package visible : vérifier pourquoi | [lien](https://github.com/elastic/integrations/issues/20970) |
| `tigera_calico` | Tigera Calico | HOLD | Absent, aucune PR | À vérifier : Calico Enterprise embarque son propre stockage de logs | Preuve de demande ancienne | [lien](https://github.com/elastic/integrations/issues/1165) |
| `egress_defend` | Egress Defend | HOLD | Absent, aucune PR | Non vérifiée | Produit repris par KnowBe4 (déjà dans les lots précédents) : preuve insuffisante | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Egress%20Defend) |
| `morphisec` | Morphisec | HOLD | Absent, aucune PR | Non vérifiée | Preuve de demande trop faible | [lien](https://github.com/Azure/Azure-Sentinel/tree/master/Solutions/Morphisec) |
