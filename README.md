# Azure Databricks certification Data Engineer professional

Preparation to the Databricks Data Engineer Professional certification using Azure Databricks.

# Pre-requisites

Necessary programs to run the IaC scripts.

- `az`: Azure CLI authenticated to an Azure subscription active.
- `databricks`: Databricks CLI.
- Your favorite Browser and Editor.

# Resources creation

This step will create all the necessary resources in Azure.

Create the resources in Azure Databricks:
```
terraform init -backend-config <backend-file.hcl>
terraform apply
```

Create databricks resources using Declarative Asset Bundle (DAB):
```
databricks auth login --host <host_name>
databricks bundle deploy
```

