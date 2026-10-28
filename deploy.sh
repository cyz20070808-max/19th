#!/bin/bash
# 自动化部署脚本
set -e

echo "=== IaC 静态网站自动化部署 ==="

# 1. Terraform 初始化
echo "[1/4] Terraform init..."
terraform init -upgrade

# 2. 格式检查
echo "[2/4] Terraform fmt & validate..."
terraform fmt -check -recursive
terraform validate

# 3. 执行计划
echo "[3/4] Terraform plan..."
terraform plan -out=tfplan

# 4. 应用部署
echo "[4/4] Terraform apply..."
terraform apply -auto-approve tfplan

echo "=== 部署完成 ==="
terraform output
