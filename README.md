# Glicovida

Aplicativo pessoal de acompanhamento de glicemia (diabetes), em português, pensado para celular (iPhone) com jeito de app.

É um app de página única (HTML + CSS + JavaScript puro, sem dependências de build) no arquivo [`index.html`](index.html).

## Funcionalidades

- **Registro de glicemia** com data, hora e observação.
- **Classificação automática** pela faixa de regulamentação **70–180 mg/dL**:
  - abaixo de 70: **Hipoglicemia** (baixa)
  - de 70 a 180: **na faixa ideal**
  - acima de 180: **Hiperglicemia** (alta)
- **Gráficos** (diário, semanal, mensal e personalizado) com pontos clicáveis e janela ampliada arrastável.
- **Histórico** completo e **relatórios** por período.
- **Exportação** em Excel (.xlsx) e PDF, com a logo e o resumo do período.
- **Perfil** com onboarding (tipo de diabetes, nome, idade, peso, altura e meta) e um resumo do controle do mês.
- Dados guardados localmente no navegador (localStorage).

## Como usar

Abra o `index.html` em um navegador, ou hospede os arquivos em qualquer serviço de site estático.

## Próximos passos

- Login real (e-mail e senha) e banco de dados para sincronizar entre aparelhos e permitir vários usuários.

## Aviso

Ferramenta de acompanhamento pessoal. Não substitui orientação médica. Cada pessoa deve seguir a faixa e as metas definidas pelo seu médico.
