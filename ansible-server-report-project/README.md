# Linux inventory reports

The local example gathers the system hostname, virtual CPU count and total memory. It uses the inventory alias for the filename, so a DNS name or hostname change does not break collection.

```mermaid
flowchart LR
  A["Inventory alias"] --> B["Gather Linux facts"]
  B --> C["Validate names"]
  C --> D["Controller writes one CSV per alias"]
```

## Reproduce the check

Use a fresh checkout on Linux with Bash, Python 3.11 or 3.12 and venv support. Run from this directory. The local test uses ansible-core 2.17.14 for reproducibility.

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install ansible-core==2.17.14
ansible-playbook -i alias.ini report-safe.yml --list-hosts
bash check-report.sh
```

The [inventory](alias.ini) maps `ubuntu-alias` to the local connection. The [play](report-safe.yml) delegates file creation to the controller. The [test](check-report.sh) checks one CSV row, positive CPU and memory counts, permissions and a second run with no changes. It does not print hardware values.

## Expected behavior

- The controller creates `reports/` with mode 0700 and `reports/ubuntu-alias.csv` with mode 0600.
- The CSV includes the alias and the operating system hostname in separate columns.
- With unchanged facts, the second play reports zero changes. A host configuration change can legitimately update the file.

If gathering fails, verify Python and the connection type. If a filename assertion fails, check for spaces or punctuation in the inventory alias and the machine hostname. Keep report files private. Remove only the test output you created with `rm -f reports/ubuntu-alias.csv`.

## Original collector

The existing [playbook](playbook.yml), [Python collector](files/collect_info.py) and [command map](files/command_map.json) illustrate collecting additional host information and fetching a generated file. The original code uses the OS hostname when writing the report and the inventory name when fetching it. These can differ. Review all command-map entries and temporary file handling before any remote use.

The original mail script is independent of both playbooks. The local check never invokes it. Keep mail credentials in a private secret store and review the recipient and data before any external delivery. No scheduler is configured here.
