> **Part of the [QorVertex live demo](https://qorvertex.com).** A small sample application that shows one part of Larkspan Outfitters, a fictional retailer whose repositories span two generations of technology, coupled through shared databases, message queues and API contracts. It is intentionally minimal and not production code.

# erp-ops

> **Larkspan Outfitters is a fictional company.** This repository is sample code
> written for the QorVertex demo; the business, its people and its data are invented.

How the 2014 generation is deployed: the **Ansible** inventories and playbooks
for the on-premises ERP servers. Nothing here builds anything; each legacy
application's own pipeline builds it, checks this repository out, and runs its
playbook.

| application | built by | playbook | host group | what it does there |
|---|---|---|---|---|
| erp-order-service | `Jenkinsfile` (Maven WAR) | `playbooks/erp-order-service.yml` | `wildfly_erp` | WAR into WildFly's deployments directory |
| erp-billing | `Jenkinsfile` (Maven WAR) | `playbooks/erp-billing.yml` | `wildfly_erp` | same WildFly hosts |
| erp-db | `Jenkinsfile` (dacpac) | `playbooks/erp-db.yml` | `sqlserver_erp` | SqlPackage publish to `LarkspanERP` |
| store-admin | `azure-pipelines.yml` (MSBuild) | `playbooks/store-admin.yml` | `iis_backoffice` | IIS site `StoreAdmin`, Web Deploy |

## Layout

```
inventory/production.ini, staging.ini   host groups (data centre 1)
inventory/group_vars/                   per-group settings (WinRM, WildFly home, SqlPackage)
playbooks/                              one per application, plus site.yml
roles/wildfly_deploy                    copy a WAR into standalone/deployments and wait for .deployed
roles/sqlserver_dacpac                  SqlPackage /Action:Publish
roles/iis_site                          app pool, site, msdeploy
playbooks/baseline.yml                  every server first: the cloud team's larkspan.platform roles
                                        (ansible-roles, pinned in requirements.yml)
```

## Checked, never run

`scripts/validate.sh` runs `ansible-playbook --syntax-check` on every playbook
against both inventories. Nothing has ever been run against a host: the host
names are under `larkspan.example`, which does not resolve.
