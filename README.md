# Sistema de Recomendação de Filmes em Prolog

Projeto avaliativo desenvolvido em Prolog para representar conhecimento sobre filmes e responder consultas com base em fatos e regras lógicas.


**Instituição:** Universidade Federal do Vale do São Francisco (UNIVASF)  
**Disciplina:** Lógica para Ciência da Computação  
**Professor:** Allanyo Santos  
**Semestre:** 2026.2  
**Equipe:** Carolina Cornélio, Fernanda Abreu e Natália Lira  
**Linguagem:** Prolog (SWI-Prolog)  

---

## Descrição

O sistema recomenda filmes para pessoas de acordo com o gênero favorito e a idade de cada uma, respeitando a classificação indicativa dos filmes. Além das recomendações, ele identifica filmes clássicos, filmes excelentes, filmes para a família, filmes parecidos entre si e filmes que duas pessoas podem assistir juntas.

**Situação-problema:** com tantos filmes disponíveis, como escolher algo que agrade ao usuário, seja adequado à idade dele e que ele ainda não tenha assistido?

---

## Regras lógicas

| # | Regra | O que faz |
|---|---|---|
| 1 | `recomendado(Pessoa, Filme)` | A pessoa gosta do gênero **e** tem idade para ver o filme |
| 2 | `classico(Filme)` | Filme lançado antes do ano 2000 |
| 3 | `excelente(Filme)` | Filme com nota maior ou igual a 8 |
| 4 | `para_familia(Filme)` | Filme com classificação livre (0) |
| 5 | `parecidos(Filme1, Filme2)` | Dois filmes diferentes do mesmo gênero |
| 6 | `recomendado_premium(Pessoa, Filme)` | Filme recomendado (regra 1) **e** excelente (regra 3) |
| 7 | `nao_visto(Pessoa, Filme)` | Filme recomendado (regra 1) que a pessoa ainda não assistiu |
| 8 | `para_assistir_juntos(P1, P2, Filme)` | Filme recomendado (regra 1) para as duas pessoas, que devem ser diferentes |

As regras 6, 7 e 8 reaproveitam a regra 1, mostrando como o Prolog permite construir regras a partir de outras.

### Predicados de consulta

| Predicado | O que faz |
|---|---|
| `lista_recomendacoes(Pessoa, Lista)` | Lista as recomendações novas (gosta, tem idade e ainda não assistiu) |
| `filmes_do_genero(Genero, Lista)` | Lista todos os filmes de um gênero |
| `quantos_filmes(Genero, Qtd)` | Conta quantos filmes existem em um gênero |
| `filmes_classicos(Lista)` | Lista todos os clássicos |
| `pares_para_assistir(Filme, Pares)` | Lista os pares de pessoas que podem assistir ao filme juntas |

---

## Como executar

1. Instale o [SWI-Prolog](https://www.swi-prolog.org/Download.html).
2. Clone o repositório:

```bash
git clone https://github.com/carolinacornelio/logica2026.2.git
cd logica2026.2
```

3. Abra o interpretador carregando o arquivo (ajuste o nome se o seu `.pl` for diferente):

```bash
swipl filmes.pl
```

4. Digite as consultas. Quando houver mais de uma resposta, pressione `;` para ver a próxima.

---

## Estrutura do repositório

```
.
├── filmes.pl          # código-fonte em Prolog (fatos, regras e comentários)
├── apresentacao.pdf   # slides: tema, objetivo, regras e exemplos de consultas
└── README.md          # este arquivo
```

---

## 👥 Equipe

- Carolina Cornélio
- Fernanda Abreu
- Natália Lira

**Professor:** Allanyo Santos
**Disciplina:** Lógica para Ciência da Computação, UNIVASF
