# DevOps Tools & Technologies – Installation Scripts and Commands

A beginner-friendly collection of installation scripts, configuration files, commands, and Jenkins CI/CD pipeline examples for setting up and understanding commonly used DevOps tools.

This repository is created for learning and practicing DevOps concepts through hands-on implementation.

## 🚀 Project Overview

This repository covers the installation and configuration of the following DevOps tools:

- **Jenkins:** Automates CI/CD pipelines.
- **SonarQube:** Performs static code analysis and checks code quality.
- **Nexus Repository:** Stores and manages build artifacts.
- **Maven:** Builds Java applications and manages dependencies.
- **Checkstyle:** Checks Java coding standards.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Ubuntu / Amazon Linux) | Operating System |
| Jenkins | CI/CD Automation |
| Java 17 / 21 | Java Runtime |
| Maven | Build Automation |
| SonarQube | Code Quality Analysis |
| Nexus 3 | Artifact Management |
| Bash | Installation Automation |
| Git & GitHub | Source Code Management |

## 📂 Repository Structure

```text
DevOps-Tools-Technologies-Installation-scripts-commands/
│
├── PAAC_CI_Sonar_Nexus.txt
│
├── PAAC_Checkstyle.tx
│
├── PAAC_SonarCodeAnalysis.txt
│
├── jenkins-setup.sh
│
├── nexus-setup.sh
│
├── sonar-analysis-properties
│
├── sonar-setup.sh
│
└── README.md
```

## 📖 File Descriptions

### 1. jenkins-setup.sh
Bash script for installing Jenkins on an Ubuntu-based Linux server.

**What it does:**
- Updates system packages.
- Installs Java 21.
- Adds the Jenkins repository.
- Installs Jenkins.
- Starts and enables the Jenkins service.

### 2. sonar-setup.sh
Installation and configuration script for SonarQube.

**What it does:**
- Configures Linux system parameters.
- Installs Java 21.
- Installs and configures PostgreSQL.
- Creates the SonarQube database and user.
- Installs SonarQube.
- Configures SonarQube as a system service.
- Configures Nginx as a reverse proxy.

### 3. nexus-setup.sh
Bash script for installing Nexus Repository Manager 3.

**What it does:**
- Installs Java 17.
- Downloads and extracts Nexus.
- Creates a dedicated Nexus user.
- Configures Nexus as a systemd service.
- Starts Nexus and enables it at boot.

### 4. PAAC_Checkstyle.tx
Jenkins pipeline example for building a Java application and checking code quality.

**Pipeline stages:**
1. Fetch source code from GitHub.
2. Build the application using Maven.
3. Archive generated WAR files.
4. Execute unit tests.
5. Perform Checkstyle analysis.

### 5. PAAC_SonarCodeAnalysis.txt
Jenkins pipeline example integrating SonarQube with Maven.

**Pipeline stages:**
1. Fetch source code.
2. Build the Java application.
3. Archive build artifacts.
4. Execute unit tests.
5. Run Checkstyle analysis.
6. Perform SonarQube code analysis.

### 6. PAAC_CI_Sonar_Nexus.txt
Complete Jenkins CI pipeline example integrating build, testing, code quality analysis and artifact publishing.

**Pipeline stages:**

1. Fetch code from GitHub.
2. Build using Maven.
3. Archive WAR artifacts.
4. Execute unit tests.
5. Run Checkstyle analysis.
6. Perform SonarQube analysis.
7. Wait for SonarQube Quality Gate.
8. Publish the WAR artifact to Nexus Repository.

### 7. sonar-analysis-properties
Contains SonarQube project configuration properties, including:

- Project key and name.
- Source code directory.
- Java binaries location.
- Test reports.
- Code coverage reports.
- Checkstyle report location.

## 🔄 CI/CD Pipeline Workflow

The following workflow explains how the tools work together:

```text
       Developer
           |
           v
       GitHub
           |
           v
        Jenkins
           |
           v
       Maven Build
           |
           v
       Unit Testing
           |
           v
       Checkstyle
           |
           v
       SonarQube
           |
           v
       Quality Gate
           |
           v
     Nexus Repository
           |
           v
   Build Artifact (WAR)
```

## ⚙️ Installation and Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/KetanBhirud07/DevOps-Tools-Technologies-Installation-scripts-commands.git

cd DevOps-Tools-Technologies-Installation-scripts-commands
```

### Step 2: Give Execute Permission

```bash
chmod +x jenkins-setup.sh
chmod +x sonar-setup.sh
chmod +x nexus-setup.sh
```

### Step 3: Run Installation Scripts

Run the relevant script on a compatible Linux server:

```bash
sudo bash jenkins-setup.sh
```

```bash
sudo bash sonar-setup.sh
```

```bash
sudo bash nexus-setup.sh
```

**Important:** These scripts target different Linux distributions. Jenkins and SonarQube scripts use Ubuntu/Debian commands, whereas the Nexus script uses Amazon Linux/RHEL-style commands. Run each script only on a compatible server.

## 🔍 Service Verification

Check whether the services are running:

**Jenkins**
```bash
sudo systemctl status jenkins
```

**SonarQube**
```bash
sudo systemctl status sonarqube
```

**Nexus**
```bash
sudo systemctl status nexus
```

## 🎯 Learning Objectives

By working with this repository, you can learn:

- How to install DevOps tools on Linux servers.
- How to automate installations using Bash scripts.
- How to configure Jenkins.
- How to create Jenkins declarative pipelines.
- How to build Java applications using Maven.
- How to perform static code analysis using SonarQube.
- How to implement Quality Gates.
- How to publish build artifacts to Nexus.
- How different DevOps tools integrate into a CI/CD workflow.

## 🔐 Security Notes

- Never commit actual passwords, access tokens or private credentials.
- Store Jenkins, SonarQube and Nexus credentials securely.
- Replace example passwords with strong secrets before deployment.
- Review installation scripts before executing them with sudo.
- Restrict access to administrative ports using AWS Security Groups or firewall rules.

## 👨‍💻 Author

**Ketan Vikram Bhirud**

- GitHub: [@KetanBhirud07](https://github.com/KetanBhirud07)
- Repository: [DevOps Tools & Technologies](https://github.com/KetanBhirud07/DevOps-Tools-Technologies-Installation-scripts-commands)

---

⭐ If you find this repository useful for learning DevOps, feel free to explore and use it for practice.

**Happy Learning & Keep Building!** 🚀
