# AWS Architecture Diagram - São Paulo (sa-east-1)

```mermaid
graph TB
    subgraph "AWS Region: sa-east-1 (São Paulo)"
        subgraph "VPC"
            subgraph "Public Subnet"
                EC2_WEB[🖥️ EC2<br/>Apps Web IIS]
                EC2_SYNC[🖥️ EC2<br/>Sync AD + O365]
            end
            
            subgraph "Private Subnet"
                EC2_FISCAL[🖥️ EC2<br/>App Fiscal]
                EC2_TABLEAU[🖥️ EC2<br/>Tableau]
                EC2_AD[🖥️ EC2<br/>Active Directory]
                EC2_PROTHEUS[🖥️ EC2<br/>Protheus]
                RDS_SQL[🗄️ RDS<br/>SQL Server Web]
            end
            
            IGW[🌐 Internet Gateway]
            NAT[🔄 NAT Gateway]
        end
        
        DX[⚡ Direct Connect]
        VPN[🔒 VPN Gateway]
    end
    
    subgraph "On-Premises (Matriz)"
        CORP[🏢 Corporate Network]
    end
    
    INTERNET[☁️ Internet]
    
    %% Connections
    INTERNET --> IGW
    IGW --> EC2_WEB
    IGW --> EC2_SYNC
    IGW --> NAT
    NAT --> EC2_FISCAL
    NAT --> EC2_TABLEAU
    NAT --> EC2_AD
    NAT --> EC2_PROTHEUS
    
    EC2_FISCAL --> RDS_SQL
    EC2_TABLEAU --> RDS_SQL
    EC2_PROTHEUS --> RDS_SQL
    
    %% Hybrid Connectivity
    CORP -.->|Primary| DX
    CORP -.->|Backup| VPN
    DX --> EC2_AD
    DX --> EC2_FISCAL
    DX --> EC2_PROTHEUS
    VPN --> EC2_AD
    
    %% Styling
    classDef aws fill:#FF9900,stroke:#232F3E,stroke-width:2px,color:#fff
    classDef ec2 fill:#FF9900,stroke:#232F3E,stroke-width:2px,color:#fff
    classDef rds fill:#3F48CC,stroke:#232F3E,stroke-width:2px,color:#fff
    classDef network fill:#8C4FFF,stroke:#232F3E,stroke-width:2px,color:#fff
    classDef onprem fill:#232F3E,stroke:#FF9900,stroke-width:2px,color:#fff
    
    class EC2_FISCAL,EC2_TABLEAU,EC2_AD,EC2_PROTHEUS,EC2_SYNC,EC2_WEB ec2
    class RDS_SQL rds
    class IGW,NAT,DX,VPN network
    class CORP onprem
```

## Componentes da Arquitetura

### Compute (EC2)
- **App Fiscal**: Aplicação fiscal em subnet privada
- **Tableau**: Servidor de BI em subnet privada  
- **Active Directory**: Controlador de domínio em subnet privada
- **Protheus**: ERP em subnet privada
- **Sync AD + O365**: Sincronização em subnet pública
- **Apps Web (IIS)**: Aplicações web em subnet pública

### Database
- **RDS SQL Server Web Edition**: Banco de dados em subnet privada

### Network
- **VPC**: Rede virtual isolada
- **Subnets**: Públicas (acesso internet) e privadas (isoladas)
- **Direct Connect**: Conexão dedicada primária com matriz
- **VPN Site-to-Site**: Conexão backup com matriz
- **Internet Gateway**: Acesso à internet para subnet pública
- **NAT Gateway**: Acesso internet para subnet privada

### Conectividade Híbrida
- Conexão primária via Direct Connect
- Conexão de contingência via VPN
- Integração com Active Directory corporativo
