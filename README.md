# ERP INSS

## Especificações

- Ruby 3.3.6
- Rails 8.0.2

## Requisitos

- [Docker](https://docs.docker.com/engine/install/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- [Git](https://git-scm.com/downloads)

## Configuração Inicial

**1-** Clone o Repositório

```bash
git clone https://github.com/leon-siqueira/inss_calc.git
cd inss_calc
```

**2-** Configure o ambiente com Docker

```bash
docker compose up --build
```

**3-** Utilize os dados padrões semeando-os com `rails db:seed`

```bash
docker exec -it inss_calc-web-1 bash
root@containerid:/app# rails db:reset
[output explicando o que está sendo inserido: usuário admin, funcioários, etc.]
```

**4-** Acesse o aplicativo no seu [`localhost:3000`](http://localhost:3000)

**5-** Aproveite ✨

---

## O que tem de especial nesse projeto?

1. 💎 **Muito Rails:** O que há de melhor no framework está aqui: helpers, bastante modularização, I18n, jobs, padronização, etc. Tudo aplicado de acordo com as recomendações mais atuais de boas práticas.
2. 🐋 **Ambiente Dockerizado:** Nada de dor de cabeça na hora de desenvolver e testar em outro canto. Sem desculpas de  "na minha máquina funciona". Seguindo os passos listados acima, dá para desenvolver em qualquer ambiente.
3. 📱 **Responsividade:** As views foram testadas para não quebrarem e trazerem uma experiência agradável em diferentes tamanhos de tela.
4. ⚡ **Hotwire até dizer *chega!*** Uma das features mais legais é a interatividade de cada página, que dá um aspecto fluído e moderno ao app. Tudo desenvolvido em tempo recorde graças à dupla Turbo 🤝 Stimulus.

---

## Documentação

Mais documentação sobre o processo de desenvolvimento e requisitos está disponível na pasta [.docs](https://github.com/leon-siqueira/inss_calc/tree/main/.docs/). Lá você poderá ver:

- Rabiscos iniciais para entender o problema
- Descrições mais detalhadas de casos de uso
- Brainstorm de pretensões futuras para este projeto
