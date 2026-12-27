# Linux automation with Ansible

Seven hands-on projects cover Linux configuration, deployment and reporting. The quickest way to review the code is the local inventory reporting exercise. It runs against the control machine, requires no remote credentials and sends no email.

## Start with an inventory alias

A server can be called `ubuntu-alias` in Ansible while the operating system reports a different hostname. A collector that writes a file using one name and fetches it using the other can fail. The [reporting playbook](ansible-server-report-project/report-safe.yml) gathers facts and writes a private CSV on the controller using a single, consistent key.

From a Linux checkout with Python 3.11 or 3.12 and ansible-core installed, run the following command to compare two runs.

```bash
cd ansible-server-report-project
bash check-report.sh
```

The check runs the playbook twice, validates the report format and permissions and requires zero changes on the second run. See the [reporting guide](ansible-server-report-project/README.md) for setup and cleanup.

## Project index

| Project | Engineering task |
| --- | --- |
| [Server reports](ansible-server-report-project/) | Generate one CSV per inventory alias and compare repeated runs. |
| [Apache](ansible-apache-project/) | Organize web server configuration into a role, templates and handlers. |
| [NGINX](ansible-nginx-project/) | Manage a web server using a separate playbook and role. |
| [Copy and fetch](ansible-copy-fetch-project/) | Move files between a controller and managed Linux hosts. |
| [Disk reporting](collect-remote-output/) | Collect disk usage from managed hosts and retain local output. |
| [Docker web application](ansible-docker-webapp-deploy/) | Stage Compose configuration and application files on a web host. |
| [Git deployment](ansible-git-auto-deploy/) | Configure deployment through a bare repository and a post-receive hook. |

## Operational boundaries

Use the supplied localhost alias for the reporting exercise. Review inventories, targets, package changes, handlers and privilege escalation before using other projects. Keep credentials, host reports and actual infrastructure inventories out of Git. Use a disposable lab and inspect each playbook before execution.

For a remote test, supply your own inventory, check the host list first and limit the run to one test machine. A successful localhost check does not establish remote connectivity or idempotence for the other six projects.

[Suffyan Ali](https://github.com/Suffyan-Ali) · [LinkedIn](https://www.linkedin.com/in/suffyanali)
