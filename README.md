# Netdata Installation & Testing Scripts

This repository contains scripts to **install**, **remove**, and **test** the Netdata monitoring agent on Linux systems. These scripts are designed to work without using the `curl` installation method, providing a safer and more auditable approach.

---

## Scripts

### 1. `setup.sh`
- **Purpose:** Installs the Netdata agent from source.
- **Supported Distros:** Debian/Ubuntu, RHEL/CentOS/Fedora.
- **Features:**
  - Installs required dependencies.
  - Clones the Netdata repository from GitHub.
  - Disables telemetry to keep your data private.
  - Enables and starts Netdata as a systemd service.
- **Usage:**
  ```bash
  chmod +x setup.sh
  ./setup.sh

* **Access Dashboard:** `http://<your-server-ip>:19999`

---

### 2. `cleanup.sh`

* **Purpose:** Completely removes Netdata from the system.
* **Actions Performed:**

  * Stops and disables the Netdata service.
  * Removes all Netdata directories and binaries.
  * Deletes the `netdata` system user if it exists.
  * Cleans up residual packages.
* **Usage:**

  ```bash
  chmod +x cleanup.sh
  ./cleanup.sh
  ```

---

### 3. `test_dashboard.sh`

* **Purpose:** Generates CPU, memory, and disk load to test the Netdata dashboard.
* **Features:**

  * CPU load via multiple `yes` processes.
  * Memory load via a temporary file allocation (\~500MB).
  * Disk I/O load via write and read of a temporary file (\~200MB).
* **Duration:** 60 seconds (adjustable).
* **Usage:**

  ```bash
  chmod +x test_dashboard.sh
  ./test_dashboard.sh
  ```
* **Verify:** Open the Netdata dashboard while the script runs to see system metrics spike in real time.

---

## Security Recommendations

* Restrict dashboard access to **localhost** or trusted IPs.
* Use a **reverse proxy with basic authentication** for multi-user access.
* Optionally use **SSH tunneling** if accessing remotely.

---

## Notes

* These scripts are designed to be **safe and non-destructive**.
* Always review scripts before running on production systems.
* Telemetry is disabled in the installation script to ensure privacy.

---

-------------------
project from : https://roadmap.sh/projects/simple-monitoring-dashboard

```

