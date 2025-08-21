### harddat

    harthat +vscode 组成一个以太坊的开发环境，类似于Android studio

### 安装

    mkdir my-project
    cd my-project
    npm init -y
    npm install --save-dev hardhat
### 初始化项目
    npx hardhat

### 项目结构

    contract/  #合约代码
    scripts/  #部署脚本
    test/   #测试文件
    harhat.config.js #配置文件
### 常用命令
    npx hardhat compile  #编译合约
    npm hardhat test  #运行测试
    npx hardhat node        # 启动本地以太坊节点
    npx hardhat run scripts/deploy.js --network localhost  # 部署到本地链
    npx hardhat run scripts/deploy.js --network sepolia    # 部署到测试网

