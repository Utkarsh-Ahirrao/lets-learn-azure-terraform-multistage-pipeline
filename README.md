# 🚀 Multi-Stage Terraform Pipeline (Azure DevOps)

An Azure Pipeline that scans, plans and deploys Azure infrastructure with Terraform, with a ✋ manual approval before anything is applied.

📦 The Terraform **infra code is also included** in this repo.

## 🗺️ Pipeline Flow

```mermaid
flowchart LR
    A[🔒 tfsec<br/>optional] --> C[🏗️ Init, Validate, Plan]
    B[🧹 TFLint<br/>optional] --> C
    C --> D[✋ Manual Approval]
    D --> E[🚀 Apply]
```

## 🧩 Stages Explained

| Stage | What it does |
|---|---|
| 🔒 **TFSEC** | Checks the Terraform code in `Environments/Prod` for security issues. |
| 🧹 **TFLINT** | Checks the code in `Parent-Module/Dev` for errors and bad practices. |
| 🏗️ **AllStages** | Installs Terraform, then runs `init` (connect backend), `validate` (check code) and `plan` (preview changes). |
| ✋ **ApprovalStage** | Waits for a person to review the plan. Rejects automatically after 60 minutes. |
| 🚀 **ApplyStage** | Runs `init` again, then `apply` to create or update resources in Azure. |

## ⚙️ How It Works

- 🔔 **Trigger:** runs on every push to the `master` branch.
- 🎛️ **Optional scans:** tick **Run tfsec** or **Run TFLint** when running manually. Both are off by default.
- 🚦 **Safety:** if a selected scan fails, the Terraform stages don't run. Skipped scans don't block the pipeline.
- 🗄️ **Remote state:** the Terraform state file is stored in Azure Blob Storage.

## ✅ Setup After Cloning

1. 🔑 **Service connection:** create **your own** Azure Resource Manager service connection in Azure DevOps (*Project Settings → Service connections*), then put its name in `serviceArm`. `UtServiceConnection` will not work for you.
2. 🗄️ **Backend storage:** create your own resource group, storage account and container, then update the `backendAzureRm...` values in **both** `init` tasks.
3. 🖥️ **Agent pool:** replace `Jarvis` with your own self-hosted agent pool.
4. 🧰 **Agent tools:** install Terraform, tfsec and TFLint on the agent.
5. 🔌 **Extension:** install the **Terraform** extension from the Azure DevOps Marketplace.
6. 📁 **Paths:** check that `workingDirectory` and the TFLint folder match your structure.
7. 🌿 **Branch:** if your branch is `main`, change the `trigger`.
8. ▶️ **Run:** create a new pipeline in Azure DevOps, select this GitHub repo and choose the existing YAML file.

## ▶️ Approving a Deployment

Open the pipeline run → read the **plan** logs → click **Review** → **Resume** ✅ or **Reject** ❌

---

⭐ If this helped you, consider giving the repo a star!
