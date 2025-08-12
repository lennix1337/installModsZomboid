# Project Zomboid - Instalador de Mods via Script

Este repositório contém um script PowerShell (`InstallMods.ps1`) para automatizar o download e a instalação de uma lista pré-definida de mods do Project Zomboid diretamente da Oficina Steam.

## Funcionalidades

- **Download Automatizado**: Baixa e instala mods do Project Zomboid usando o SteamCMD.
- **Verificação de Pré-requisitos**: Verifica se o SteamCMD está presente e o baixa automaticamente se necessário.
- **Instalação Inteligente**: Move os mods para a pasta correta (`%USERPROFILE%\Zomboid\mods`) e os renomeia de acordo com o `id` oficial definido no arquivo `mod.info` de cada mod.
- **Evita Duplicatas**: O script não baixa novamente um mod se ele já estiver presente na pasta de destino final.
- **Relatório de Status**: Informa o progresso e exibe quais mods foram baixados, ignorados ou falharam durante o processo.

## Como Usar

1.  **Clone ou baixe** este repositório.
2.  **Abra o PowerShell**: Navegue até a pasta onde o script `InstallMods.ps1` está localizado.
3.  **Execute o script**:
    ```powershell
    .\InstallMods.ps1
    ```
4.  **Política de Execução**: Se você encontrar um erro sobre a execução de scripts ser desabilitada no seu sistema, pode ser necessário alterar a política de execução do PowerShell. Execute o seguinte comando e tente novamente:
    ```powershell
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
    ```

## Customização

Para alterar a lista de mods a serem baixados, edite o arquivo `InstallMods.ps1` e modifique as seguintes variáveis no início do script:

-   `$numericIDList`: A lista de IDs numéricos dos mods da Oficina Steam.
-   `$textIDMap`: O mapeamento do ID numérico para o ID de texto do mod (usado para verificação inicial). Você precisará adicionar uma nova entrada aqui para cada mod adicionado à `$numericIDList`.

---
*Este script foi desenvolvido para simplificar a instalação de mods. Use por sua conta e risco.*
