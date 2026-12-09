<p align="center"><img src="icone.png" width="88" alt=""></p>

# Pedidos

Lista de pedidos pessoal num **único arquivo HTML**: não tem servidor, nem instalação, nem conta. Basta abrir o `index.html` no Chrome ou no Edge.

## O que faz
- **Captura numa linha só:** nome do pedido, quem pediu, entrega e urgente. A tecla Enter salva.
- **Calendário de entrega com carga por dia:** mostra quantas entregas cada dia já tem, como ao marcar uma reunião.
- **Vistas:** Lista, Semana (arrastar muda a data) e Quadro (arrastar muda o status). A aba Entregues separa os pedidos pelo dia da entrega.
- **Notas rápidas:** bloco fixo na lateral. Enter salva a nota. Para levar uma nota a um pedido, arraste-a para ele ou clique na seta; o texto vai para as anotações do pedido.
- **Pedidos recorrentes:** diário útil, semanal e mensal.
- **No pedido:** cronômetro por pedido, checklist, anotações, anexos (colar um print com Ctrl+V) e histórico automático.
- **Gravação de tela com som:**
  - Grava a tela inteira, o áudio do sistema e o microfone.
  - Aplica redução de ruído no microfone e cancelamento de eco das chamadas.
  - A gravação pode ser feita a qualquer momento e depois arrastada para um pedido.
  - **Marcas:** durante a gravação, o botão Marcar (ou a tecla M, com o Pedidos em foco e fora de campo de texto) marca o momento. No replay, as marcas viram botões que pulam para 2 s antes; na edição aparecem como traços na trilha e acompanham o corte.
  - Leve: a prévia usa uma cópia pequena da tela (480 px, 5 quadros/s), e o vídeo vai para o disco a cada segundo em vez de ficar na memória. A qualidade da gravação não muda.
- **Botão direito em qualquer pedido:** abrir, mudar status, mudar entrega, duplicar ou excluir (com Desfazer).
- **Outros:** lembretes do Windows, resumo da semana para colar no Teams ou no e-mail, temas claro e escuro.

## Como usar
1. Baixe a pasta e abra o `index.html` com dois cliques.
2. Na primeira gravação, escolha (ou crie) a pasta `Documentos › Pedidos`. Lá ficam os vídeos, os anexos e o `pedidos_backup.json`.
3. Para ver como o app funciona sem mexer nos seus dados, abra `index.html#demo`. Esse modo usa dados fictícios e não grava nada.

### Gravar sem escolher tela e som toda vez
O Chrome sempre pergunta o que compartilhar. Para pular essa pergunta, rode `criar_atalho.ps1` (botão direito › Executar com PowerShell). Ele cria um atalho "Pedidos" na área de trabalho que:
- abre o app numa janela própria, com um perfil separado do Chrome;
- já grava a Tela 1, o som do sistema e o microfone.

Como esse perfil libera tela e microfone sem perguntar, use-o só para o Pedidos. Na primeira vez, clique em "Conectar a pasta Pedidos": os pedidos voltam do backup.

## Onde ficam os dados
Tudo fica no seu computador:
- os pedidos ficam no `localStorage` do navegador;
- os vídeos ficam no IndexedDB e na pasta escolhida.

Nada é enviado para servidor nenhum. A única coisa carregada da internet é a fonte Montserrat, do Google Fonts.

## Arquivos
| Arquivo | Para quê |
|---|---|
| `index.html` | o app inteiro |
| `icone.svg` / `icone.png` / `icone.ico` | ícone (página, README e atalho) |
| `criar_atalho.ps1` | cria o atalho de gravação automática |
