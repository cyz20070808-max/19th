# 基于IaC的静态网站自动化部署与访问控制

## 项目简介
基于 Terraform 在华为云上实现静态网站的自动化部署与访问控制。使用 OBS 对象存储托管静态网站，通过 CDN 加速分发，配合 IAM 策略和桶策略实现细粒度访问控制。

## 文件结构
```
├── main.tf          # 主配置：OBS桶+CDN+IAM策略
├── variables.tf     # 变量定义
├── outputs.tf       # 输出定义
├── website/         # 静态网站文件
│   ├── index.html
│   └── error.html
├── deploy.sh        # 自动化部署脚本
└── 方案说明.md       # 完整方案说明
```

## 使用方法
```bash
# 初始化
terraform init

# 查看计划
terraform plan

# 部署
terraform apply

# 销毁
terraform destroy
```

## 技术栈
- Terraform >= 1.0
- 华为云 Provider (huaweicloud)
- OBS 对象存储（静态网站托管）
- CDN 内容分发网络
- IAM 访问控制策略
