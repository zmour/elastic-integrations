# Elastic Integrations (zmour)

Les 40 intégrations Elastic Agent / Fleet de ce dépôt ont été réparties dans **8 dépôts par famille**.
Chacun a sa propre release (un `.zip` par intégration + `all-integrations.zip`) et son script `install.sh`.

| Dépôt | Famille | Intégrations | Packages | À venir (lot 3) |
|---|---|---|---|---|
| [elastic-identity-integrations](https://github.com/zmour/elastic-identity-integrations) | Les sources d'identité, d'IAM et de PAM | 3 | `onelogin`, `netwrix_privilege_secure`, `netwrix_threat_manager` | 5 |
| [elastic-threat-intel-integrations](https://github.com/zmour/elastic-threat-intel-integrations) | La threat intelligence, la déception et la surface d'attaque | 5 | `analyst1`, `shodan`, `haveibeenpwned`, `thinkst_canary`, `attackiq` | 11 |
| [elastic-cloud-saas-integrations](https://github.com/zmour/elastic-cloud-saas-integrations) | Les plateformes cloud, le CNAPP et l'audit des applications SaaS | 7 | `alibaba_cloud`, `oci`, `qualys_totalcloud`, `vanta`, `zendesk`, `teamviewer`, `webex` | 8 |
| [elastic-devsecops-integrations](https://github.com/zmour/elastic-devsecops-integrations) | Le CI/CD, la sécurité du code, les dépôts d'artefacts et les passerelles d'API | 5 | `azure_devops`, `circleci`, `checkmarx_one`, `gitguardian`, `jfrog_artifactory` | 2 |
| [elastic-infrastructure-integrations](https://github.com/zmour/elastic-infrastructure-integrations) | La virtualisation, les équipements réseau, les bases de données et les serveurs d'applications | 10 | `proxmox`, `nutanix`, `hyperv`, `cisco_catalyst_center`, `mikrotik`, `unifi`, `vmware_avi`, `neo4j`, `aws_documentdb`, `azure_sql` | 5 |
| [elastic-data-protection-integrations](https://github.com/zmour/elastic-data-protection-integrations) | La sauvegarde et le stockage | 1 | `dell_ppdm` | 7 |
| [elastic-endpoint-email-integrations](https://github.com/zmour/elastic-endpoint-email-integrations) | Les postes, les mobiles, la messagerie et la sensibilisation | 6 | `automox`, `ninjaone`, `ivanti_device_control`, `knowbe4`, `hoxhunt`, `material_security` | 7 |
| [elastic-network-security-integrations](https://github.com/zmour/elastic-network-security-integrations) | Les pare-feu, proxys, NDR, VPN et la micro-segmentation | 3 | `fortinet_fortianalyzer`, `twingate`, `authentic8_silo` | 5 |

> ⚠️ Statut : version 0.1.0, contribution personnelle réalisée avec l'aide de l'IA. Chaque intégration est proposée à Elastic dans une PR sur [elastic/integrations](https://github.com/elastic/integrations) (#23157–#23196) ; aucune n'est encore acceptée.

## Documentation

- [Lot 3 : décision Go / No-Go](docs/lot3-go-no-go.md) ([CSV](docs/lot3-go-no-go.csv)) : intégrations retenues, en réserve ou écartées, avec les preuves.

L'ancienne release *latest* de ce dépôt n'est plus mise à jour : utilisez celles des dépôts par famille.
