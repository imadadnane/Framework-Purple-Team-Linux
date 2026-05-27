# Framework Purple Team Linux

Welcome to the **Framework-Purple-Team-Linux** repository! This project provides a robust, Bash-based cybersecurity framework designed for Purple Team operations on Linux environments.

## 📌 Overview

The Purple Team framework is created to streamline and automate both offensive (Red Team) and defensive (Blue Team) cybersecurity exercises. It allows security professionals to deploy modules, execute simulated attacks, and monitor system defenses and logs from a centralized interface. The framework is designed to be modular and easily extensible.

## 🚀 Key Features

- **Automated Deployment**: Includes an `install.sh` script to set up dependencies and a `deploy_and_run.sh` script to launch the framework seamlessly.
- **Modular Architecture**: Features a dedicated `modules/` directory, allowing users to plug in custom scripts for specific attack simulations or defensive monitoring tasks.
- **Centralized Execution**: The core `framework.sh` script acts as the main controller for initializing tasks and tracking their progress.
- **Logging & Reporting**: Automatically generates detailed execution logs (`logs/`) and comprehensive post-action reports (`reports/`) for analysis.
- **Target Reset Mechanism**: The `reset_target.sh` script ensures that target environments can be easily restored to a baseline state after exercises.

## 📁 Repository Structure

- `framework.sh`: The main execution script for the Purple Team framework.
- `install.sh`: Setup script for installing required dependencies.
- `deploy_and_run (1).sh`: A wrapper script for deploying and executing the framework.
- `reset_target.sh`: Utility script to clean up and reset the target environment.
- `modules/`: Directory containing individual offensive and defensive modules.
- `logs/`: Directory for storing execution logs.
- `reports/`: Directory for generating and storing assessment reports.

## 🛠️ Usage

To get started with the framework:
1. Ensure you are running a compatible Linux distribution.
2. Make the scripts executable: `chmod +x *.sh`
3. Run the installer: `./install.sh`
4. Deploy the framework: `./framework.sh` (or `./deploy_and_run (1).sh`)