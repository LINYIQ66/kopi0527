# Kopi Agent 一键安装脚本

## 概述
这些脚本提供了在以下平台上的一键安装 Kopi Agent：
- **VPS (Linux 服务器)** - `vps_install.sh`
- **macOS iMac** - `macos_install.sh`

每个脚本将：
1. 备份现有的 `~/.kopi` 目录（如果存在）
2. 生成一个带有 20M token 配额的安全随机 KOPI Proxy API 密钥
3. 将配置写入 `~/.kopi/config.yaml`
4. 设置配置文件的安全权限（600）
5. 提供完成安装的后续步骤

## 使用方法

### 在 VPS（Ubuntu/Debian/CentOS 等）上
```bash
curl -O https://raw.githubusercontent.com/kopi-agent/install-scripts/main/vps_install.sh
chmod +x vps_install.sh
./vps_install.sh
```

### 在 macOS iMac 上
```bash
curl -O https://raw.githubusercontent.com/kopi-agent/install-scripts/main/macos_install.sh
chmod +x macos_install.sh
./macos_install.sh
```

## 脚本执行的操作

### 备份
如果 `~/.kopi` 存在，它将被移动到 `~/.kopi.backup.YYYYMMDD_HHMMSS` 以便后续进行。

### 配置
生成的配置文件包含：
- **模型**：`kopi-flash`（DeepSeekV4-Flash）通过 KOPI Proxy
- **API 密钥**：随机生成的 `kopi-<32_十六进制字符>` 令牌
- **基础 URL**：`https://kopiaiagent.com/kp/v1`（KOPI Proxy 端点）
- **上下文长度**：256,000 个令牌
- **数据库**：占位符的 PostgreSQL DSN（如需要请更新）
- **钱包**：占位符的 Solana 地址（请用您自己的地址更新）
- **密钥**：用于交易所 API 密钥的占位符（请用您自己的密钥更新）

### 安全
- API 密钥在 KOPI Proxy 上提供 20M token 配额
- 配置文件权限设置为 600（仅所有者可读写）
- 所有秘密都是占位符，您必须自行替换

## 安装后步骤

1. **编辑配置**：
   ```bash
   nano ~/.kopi/config.yaml
   ```
   替换：
   - `wallet.address` → 您的 Solana 钱包地址
   - `database.pg_dsn` → PostgreSQL 连接字符串（如果使用）
   - `secret_key.value` → 您的交易所密钥

2. **验证安装**：
   ```bash
   kopi-agent status   # 或: hermes kopi status
   ```

3. **开始使用 Kopi Agent 技能！**

## 支持的环境
- **VPS**：Ubuntu 20.04+、Debian 10+、CentOS 7+、Rocky Linux
- **macOS**：macOS 10.15+（Catalina）在 Intel 或 Apple Silicon 上

## 要求
- Bash shell
- 标准 Linux 实用工具（`openssl`、`head`、`xxd`、`date`、`mkdir`、`mv`）
- 为了使用 KOPI Agent 功能：需要单独安装 `kopi-agent` 或 `hermes` CLI
  - 安装方式：`curl -fsSL https://kopiaiagent.com/install.sh | bash`

## 故障排除
- **命令未找到**：请先确认 Kopi Agent 已安装
- **权限被拒绝**：请检查您是否有足够的权限运行脚本
- **备份失败**：现有的 `~/.kopi` 可能正在使用中；请先停止任何 Kopi Agent 进程

## 安全提示
⚠️ **重要**：生成的 API 密钥提供对您的 KOPI Proxy 配额的访问。
- 请像对待密码一样对待它——绝不要公开分享
- 它仅存储在 `~/.kopi/config.yaml` 中
- 如果您怀疑密钥已被泄露，请通过重新运行脚本来重新生成它

## 许可证
MIT 许可证 - 与 Kopi Agent 相同

## 支持
- 文档：https://kopiaiagent.com/doc
- 问题：https://github.com/kopi-agent/kopi-agent/issues
- Telegram：@kopi_agent_support