# Azure Databricks certification Data Engineer professional

Preparation to the Databricks Data Engineer Professional certification using Azure Databricks.

⚠️ This cheaper configuration is just for the preparation not use in Production/dev environments ⚠️

## Pre-requisites

- `az`: Azure CLI authenticated to an Azure subscription active.
- `databricks`: Databricks CLI and authenticate to the Azure Databricks Workspace.
- Create your Azure Budget to avoid any surprise on your bill.

## Resources creation

Azure resources creation with Terraform:
1. Activate your Azure subscription Free or Pay-As-You-Go.
2. Create an Azure Storage Account and Azure Storage Container.
3. Copy the content of the file `backend.hcl.example` and complete with your own Azure Storage values.
4. Initialize your terraform with `terraform init -backend-config <your-backend-file.hcl>`.
5. Deploy executing `terraform apply` and if you are agree with the changes type 'yes' in the prompt.

> Note 1: the Terraform script is configured with an external backend, that means your terraform state won't be saved in your local machine. In this case, it will be store in an Azure Storage Container.

Once the Azure Databricks creation is complete, run the following command to authenticate with your Databricks CLI:
```
databricks auth login --host <host_name>
```

> Note 2: you can get the `<host_name>` value one using of the following methods:
> - Go to Azure Porta ➡️ Azure Databricks ➡️ Click in Launch Workspace.
> - That value will be printed when the Terraform script finish successfully.
> - Running the following Terraform command: `terraform output databricks_host`

DAB to deploy a cheaper cluster:
```
databricks bundle deploy
```

## Resources destruction

Once you've finished your preparation or if you want to avoid charges:
```Bash
# Delete your databricks resources created in the Azure Databricks with DAB
## Like clusters
databricks bundle destroy

# Delete the Azure resources
## Remember to prompt 'yes'
terraform destroy
```

>Note: if the Terraform fails by timeout, you can go to Azure Portal and delete the resources directly in there.
