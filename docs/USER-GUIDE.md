# Guia de uso do abntexto-ufc

Este guia explica o fluxo normal de produção de um trabalho com a classe `abntexto-ufc`. O arquivo `template/main.tex` é o tutorial executável: ele mostra um TCC curto e realista. Para consulta exaustiva de chaves, comandos e ambientes, use [COMMAND-REFERENCE.md](COMMAND-REFERENCE.md).

A classe concentra decisões de apresentação, mas o autor continua responsável pelo conteúdo acadêmico, pelas fontes citadas e pelas regras específicas do curso, programa, edital ou procedimento de depósito.

## Antes de começar: escolha a distribuição correta

A versão **v3.0.5** é a última publicada no [GitHub Releases](https://github.com/tiagosombrra/abntexto-ufc/releases/tag/v3.0.5) e no CTAN. A **v3.1.0 permanece em desenvolvimento**; configurações multilíngues e a correção de listagens aninhadas descritas neste guia referem-se ao código de desenvolvimento, não aos bundles publicados.

| Ambiente | O que usar | Primeira ação |
| --- | --- | --- |
| Overleaf | `abntexto-ufc-overleaf-3.0.5.zip` | Importar como novo projeto e editar `main.tex` |
| TeX Live local | `abntexto-ufc-template-3.0.5.zip` | Extrair preservando diretórios, verificar dependências e compilar `main.tex` |
| Autor que testa a v3.1.0 | `main` do repositório | Isolar do trabalho de entrega, executar testes e conferir resultados |

O pacote CTAN é a distribuição da classe e **não** equivale a um projeto TCC pronto para editar. Evite combinar arquivos da v3.0.5 com componentes da `main` na mesma compilação.

### Quatro exemplos TeX mínimos (somente v3.1.0)

O diretório [examples/quickstart](../examples/quickstart/README.md) fornece fontes autocontidas PT/EN/ES/FR no perfil `research-project`. Um workflow dedicado compila os quatro PDFs em TeX Live 2026 e conserva hashes do código e do PDF. A demonstração não equivale à homologação dos sete perfis, nem à aprovação institucional ou ao lançamento da v3.1.0.

## Fluxo recomendado

1. copie o Template ou importe o ZIP Overleaf da Release;
2. edite os metadados em `\ufcsetup{...}`;
3. substitua os arquivos de `frontmatter/`;
4. escreva o texto em `chapters/`;
5. mantenha as referências em `backmatter/references.bib`;
6. compile pelo fluxo completo;
7. revise o PDF e execute os validadores disponíveis;
8. antes da entrega, confira as orientações atuais da UFC e do seu curso/programa.

## Configuração principal

Toda configuração pública da classe parte de:

```tex
\ufcsetup{
  type = undergraduate-capstone,
  author = {Nome Completo do Autor},
  title = {Título do trabalho},
  location = {Fortaleza},
  year = {2026}
}
```

O tutorial mantém apenas os campos mais comuns visíveis no `main.tex`. Chaves especializadas continuam documentadas na referência de comandos.

### Idiomas e textos gerados pela classe (v3.1.0 em desenvolvimento)

Existem duas opções independentes: `labels-language=pt|en|es|fr` traduz somente os **nove títulos pré-textuais**; `document-language=pt|en|es|fr`, quando explicitamente configurada, seleciona o idioma principal Babel, as versões de resumo e **37 chaves de texto institucional/legendas no catálogo atual da classe** (natureza, banca, orientador, datas, fontes/notas, referências, glossário, apêndices e anexos). Sem escolha explícita de `labels-language`, os nove títulos acompanham `document-language`. Sem `document-language`, o legado continua em português.

Exemplo de configuração:

```tex
\DocumentMetadata{lang=en-US,pdfstandard=A-2b,pdfversion=1.7}
\documentclass{abntexto-ufc}
\ufcsetup{
  type=doctoral-thesis,
  document-language=en,
  labels-language=en,
  institution={Universidade Federal do Ceará}
}
```

Os comandos legados `\ufcPrintSummary` e `\ufcPrintAbstract` continuam produzindo títulos fixos em português e inglês; os novos comandos multilíngues devem ser usados para outros idiomas. Dentro de `\ufcPrintSummaryInLanguage{idioma}{arquivo}` (incluindo o par `\ufcPrintRequiredSummaries`), os auxiliares legados `\ufcSummaryKeywords` e `\keywords` agora geram o rótulo de palavras-chave do **idioma desse resumo**, mesmo quando diferente do idioma principal. Fora do fluxo multilíngue, os auxiliares legados permanecem PT/EN. A tradução das frases **automáticas** não traduz os nomes oficiais de instituições, programas ou titulações, nem conteúdo do autor, referências de dependências ou metadados PDF. Os textos institucionais estrangeiros são descritivos e exigem revisão pela autoridade competente. Veja [a cobertura](INTERNATIONALIZATION-COVERAGE.md) e [a auditoria](I18N-AUDIT-2026-10-23.md).

### Revisão prática do idioma e do PDF (v3.1.0 em desenvolvimento)

O idioma de composição, os títulos automáticos e a declaração de idioma do PDF são **três superfícies distintas**. Use este quadro para preparar o preâmbulo:

| Texto principal | `document-language` | `labels-language` (se personalizado) | `\DocumentMetadata{lang=...}` |
| --- | --- | --- | --- |
| Português do Brasil | `pt` | `pt` | `pt-BR` |
| Inglês | `en` | `en` | `en-US` |
| Espanhol | `es` | `es` | `es-ES` |
| Francês | `fr` | `fr` | `fr-FR` |

`labels-language` pode intencionalmente diferir de `document-language`, mas isso **não altera Babel nem a língua do catálogo PDF**. A declaração em `\DocumentMetadata` deve ficar antes de `\documentclass`. Se o manuscrito possuir trechos em outra língua, selecione e marque esses trechos com os recursos apropriados do LaTeX; não interprete o idioma global como marcação semântica individual de todos os parágrafos.

Após compilar a versão de desenvolvimento, verifique, nesta ordem:

1. **Fonte:** confirme que o trabalho usa a configuração de idioma pretendida e que nenhum nome oficial de instituição, programa ou titulação foi traduzido sem autorização.
2. **Saída:** examine fisicamente capa, folha de rosto, resumos, palavras-chave, lista de figuras/tabelas/códigos, referências e elementos próprios do perfil. A ausência de páginas ou elementos não aplicáveis a um perfil não é automaticamente uma falha.
3. **Idioma PDF:** confira o `/Lang` do catálogo com uma ferramenta de PDF apropriada. Isso não prova que o texto realmente foi traduzido, nem que cada trecho possui a marcação de idioma correta.
4. **Fontes e objetos:** confira as famílias realmente incorporadas e o conteúdo legível de código externo, equações e legendas no PDF. `strict-font=true` requer a família literal escolhida; se ela não estiver preparada, a compilação deve falhar, em vez de usar um substituto silencioso.
5. **Aceite:** confronte o PDF com as regras vigentes de seu programa e com uma revisão humana visual/linguística; os testes de CI são evidência técnica de cenários delimitados, não homologação institucional.

A matriz automatizada já exercita sete perfis em quatro idiomas em diferentes cenários; os testes funcionais de APIs públicas possuem abrangências menores e independentes. Em particular, os testes de `\ufcInputListing`, `\ufcMathFontPolicy` e `strict-font` da [etapa P0.8D-7](I18N-COMPLETION-MATRIX.md) cobrem **quatro PDFs no perfil `undergraduate-capstone` e `pdfLaTeX`**, não os sete perfis e todos os mecanismos de compilação. Para fontes proprietárias em Windows, consulte [a preparação específica](WINDOWS-FONT-SUPPORT.md). A revisão editorial e institucional permanece obrigatória.

### Política opcional de RESUMO, ABSTRACT, RESUMEN e RÉSUMÉ (v3.1.0)

A configuração **document-language=pt|en|es|fr** é independente de **labels-language**. Quando informada explicitamente, a primeira seleciona o idioma principal do texto no Babel e a política de resumos; sem essa opção, a classe não adiciona uma substituição de idioma, mas o próprio Babel pode redefinir uma seleção `\selectlanguage{english}` feita diretamente no preâmbulo para português brasileiro. Para obter inglês de forma explícita e verificável, use `document-language=en`. PT continua sendo o padrão dos novos comandos de resumo. A segunda seleciona somente os nove títulos gerais pré-textuais. Se `document-language` for explícito e `labels-language` não, os nove títulos passam automaticamente para o idioma do documento; uma escolha explícita de `labels-language` tem precedência. O par de resumos é explicitamente gerado com **\ufcPrintRequiredSummaries{arquivo-principal}{arquivo-complementar}**:

- Português: RESUMO seguido de ABSTRACT em inglês.
- Inglês: ABSTRACT seguido de RESUMO em português.
- Espanhol: RESUMEN seguido de RESUMO em português; ABSTRACT adicional é opcional.
- Francês: RÉSUMÉ seguido de RESUMO em português; ABSTRACT adicional é opcional.

Em espanhol ou francês, use **\ufcPrintOptionalEnglishSummary{arquivo-ingles}** apenas quando a versão inglesa complementar for necessária. Cada arquivo deve ter o conteúdo realmente traduzido e as palavras-chave no respectivo idioma, por meio de **\ufcSummaryKeywordsInLanguage{idioma}{termos}**. O documento deve declarar o idioma apropriado em **\DocumentMetadata** separadamente. A ordem é a política opt-in deste projeto, não uma declaração de que a ABNT estabelece automaticamente essa sequência para qualquer instituição.

Para artigos científicos, o título do resumo principal acompanha o idioma escolhido por **document-language** e uma tradução identificada pode ser acrescentada por **\ufcPrintArticleTranslatedSummary{idioma}{texto}**, sujeita às condições da revista. Os comandos antigos permanecem válidos e não mudam seus nomes ou semântica. Para o fluxo UFC opt-in use `\ufcArticleAddAuthor{nome}{metadados}` para cada autoria, `\ufcPrintArticleUFCFrontMatter{resumo}{título-estrangeiro}{idioma}{resumo-estrangeiro}` e, quando aplicável, `\ufcArticleIdentification{texto}`. Os títulos estrangeiro e resumo traduzido são opcionais de forma independente; para artigos de periódicos, a NBR 6028:2021 recomenda 100 a 250 palavras por resumo. Não combine o novo bloco com os comandos legados. O exemplo sintético mantido em `template/scientific-article.tex` demonstra o fluxo; `template/research-project.tex` exemplifica projeto com capa opcional, cronograma e pós-textuais. Nenhum desses exemplos é um manuscrito publicado ou reprodução integral dos modelos Word da UFC.

Consulte [Política de idiomas dos resumos](SUMMARY-LANGUAGE-POLICY.md) para exemplos completos, ressalvas quanto à UFC, limitações de conformidade e testes em PDFs reais. Nenhuma tradução automática do conteúdo ou dos dados institucionais é realizada.

### Perfis de documento

A chave `type` seleciona o perfil:

- `undergraduate-capstone`: TCC de graduação;
- `specialization-capstone`: trabalho de especialização;
- `masters-thesis`: dissertação;
- `doctoral-thesis`: tese;
- `research-project`: projeto de pesquisa;
- `anonymized-research-project`: projeto com anonimização pessoal;
- `scientific-article`: artigo científico.

Perfis controlam metadados, natureza do trabalho e elementos aplicáveis. Não adapte um perfil removendo manualmente partes internas da classe.

Nos perfis de projeto de pesquisa, a capa é opcional no contrato da NBR 15287:2025 adotado pelo projeto e a folha de rosto é obrigatória. Quando uma capa institucional UFC é produzida, o projeto usa o brasão por padrão como política de apresentação institucional. `coat-of-arms=false` permanece disponível para submissões sem marca ou processos cegos.

### Validação por tipo de documento (v3.1.0 em desenvolvimento)

Os validadores agora distinguem o **tipo de documento** (os sete valores da chave `type`) do **modo de validação** (`strict`, `portable` ou `accessibility`). Selecione sempre o tipo correspondente ao PDF; não confunda `--profile` (rigor/capacidade do validador) com `--document-type` (contrato de estrutura). Por compatibilidade, a seleção inicial é `undergraduate-capstone`.

Exemplo de validação CLI/Deep para artigo:

```bash
python3 tools/validate-ufc-pdf.py artigo.pdf --profile strict --document-type scientific-article --format json
```

A matriz única de aplicabilidade está em `validator/document-applicability.json`, com representação estática correspondente no Web/Lite. Ela distingue elementos **obrigatórios** (ausência do marcador textual resulta em `FAIL`), **opcionais** (ausência resulta em `NOT APPLICABLE`, presença requer revisão) e **não exigíveis naquele perfil** (não geram falha mesmo ausentes). Projetos de pesquisa não exigem a estrutura pré-textual de um trabalho concluído; artigos não exigem capa, folha de aprovação ou sumário do TCC.

Os testes da v3.1.0 também exercitam PDFs realmente compilados de artigo, projetos de pesquisa e um projeto anonimizado, incluindo documentos de controle deliberadamente incompletos. Eles comparam os resultados Web/Lite e CLI/Deep para os marcadores cobertos sem declarar equivalência completa entre os motores de leitura de PDF.

A verificação textual é **parcial**: encontrar uma palavra no PDF não prova que o elemento está corretamente localizado, completo ou semanticamente válido. Requisitos do periódico, condições institucionais, anonimização e elementos não cobertos pela matriz continuam sujeitos a avaliação própria. Esse mecanismo não certifica conformidade ABNT/UFC integral.

### Papel, margens e paginação

O projeto trabalha em papel A4 e aplica automaticamente as margens do perfil acadêmico. Em impressão simples, o anverso usa margens esquerda/superior de 3 cm e direita/inferior de 2 cm. Em frente e verso, a geometria é espelhada quando aplicável.

Use:

```tex
print-mode = single-sided
```

ou:

```tex
print-mode = double-sided
```

Os validadores distinguem agora o modo de impressão de seu rigor e do tipo documental. No Web/Lite, selecione **Single-sided** ou **Double-sided**; no CLI/Deep, use `--print-mode single-sided` (padrão de compatibilidade) ou `--print-mode double-sided`. Esta escolha precisa refletir o modo efetivamente utilizado na compilação e **não é inferida automaticamente do PDF**. Em `double-sided`, páginas internas ímpares usam `margin.recto` (esquerda 3 cm, direita 2 cm) e internas pares usam `margin.verso` (esquerda 2 cm, direita 3 cm). **A capa externa, quando incluída no PDF, não é contada como a primeira página interna**. O validador não infere se existe essa capa, pois o PDF não comprova por si só a política de impressão. Exemplo:

```bash
python3 tools/validate-ufc-pdf.py tese.pdf --profile portable --document-type doctoral-thesis --print-mode double-sided --format json
```

Se o **PDF começa na capa externa** e só depois apresenta a folha de rosto, use o parâmetro opt-in `--page-accounting external-cover-first` no CLI/Deep ou escolha **“O PDF inclui capa externa não contada”** no Web/Lite:

```bash
python3 tools/validate-ufc-pdf.py tese-com-capa.pdf --profile portable --document-type doctoral-thesis --print-mode double-sided --page-accounting external-cover-first --format json
```

O padrão `--page-accounting pdf-first-page` conserva a contagem física anterior (primeira página do PDF é o anverso interno). Na opção com capa externa, a página 1 continua sendo verificada quanto ao tamanho A4, mas fica fora da verificação das margens **internas**; a página 2 passa a ser o anverso interno. Quando **incluída**, a ficha catalográfica, mesmo sem numeração impressa, ocupa seu lado físico dentro do miolo e **não** deve provocar outro deslocamento. A ficha visual é facultativa para TCC, dissertações e teses da UFC, conforme a [orientação vigente do Sistema de Bibliotecas](https://biblioteca.ufc.br/pt/perguntas-frequentes/ficha-catalografica-2/). A opção `external-cover-first` exige `double-sided` e pelo menos duas páginas no PDF. Os relatórios JSON registram `page_accounting`; o método mede margens horizontais, não valida automaticamente se o usuário escolheu o modelo correto.

A verificação automática aqui mede somente limites **horizontais** do texto extraído. Não prova margens superior/inferior, organização semântica ou que o arquivo realmente foi composto para frente e verso.

Não simule margens com espaços, `\hspace`, minipages globais ou alterações locais de geometria.

### Tabelas que ocupam várias páginas

Para tabelas numéricas extensas com `tables = tabularray`, use o ambiente **`longabnttblr`**, sem envolvê-lo em um `table` flutuante. O ambiente `tallabnttblr` é destinado a tabelas que não atravessam páginas. O tema ABNT do pacote tabularray fornece os indicadores de continuação em português. Cada página da tabela deve manter sua identificação e cabeçalho; a fonte e as notas cabem ao rodapé da página de conclusão, conforme a aplicação de §8.3 das normas tabulares do IBGE. A evidência automática do projeto cobre, por enquanto, uma tabela sintética controlada com casos negativos de cabeçalho e fonte; outras tabelas ainda exigem inspeção visual.

**Correção do rodapé em tabelas longas (3.1.0):** o ambiente público `longabnttblr` usado com `tables=tabularray` mantém os argumentos e a sintaxe familiar de linhas com `\bottomrule`. A classe converte esse traço literal em uma linha do `lastfoot`, impressa somente na página de conclusão, antes de Fonte/Nota. Isso evita a repetição que o `tabularray` produziria em páginas intermediárias. `tallabnttblr` e `quadro` não mudam. A variante `\bottomrule[espessura]` não é suportada por esse adaptador. A evidência vetorial testa a tabela controlada de 168 linhas; tabelas mais complexas continuam exigindo inspeção visual.

### Fechamento correto em tabela longa: modo explícito v3.1

Quando `tables = tabularray`, utilize o ambiente **`ufcibgelongtblr`** para uma tabela numérica que possa atravessar páginas. Ele reutiliza a identificação e os cabeçalhos do tema ABNT, colocando o traço separador exclusivamente no `lastfoot` antes de Fonte/Nota. Não inclua `\\bottomrule` no corpo: a classe sinaliza um erro explícito porque esse comando repetiria a linha nas páginas intermediárias.

O bloco opcional `[...]` contém os metadados da tabela (título, fonte e notas). O ambiente funciona também **sem o bloco opcional**, embora nesse caso o autor continue responsável por fornecer identificação e fonte quando as normas aplicáveis as exigirem.

```tex
\ufcsetup{tables = tabularray}

\begin{ufcibgelongtblr}[
  caption = {Resultados numéricos da pesquisa},
  remark{Fonte} = {Elaboração própria.},
  remark{Nota} = {Dados ilustrativos.}
]{
  colspec = {X[l] X[r]},
  width = 0.80\linewidth,
  rowhead = 1,
}
\toprule
Indicador & Valor \\
\midrule
Amostra A & 10 \\
Amostra B & 20 \\
% Acrescente as demais linhas; não inclua \bottomrule.
\end{ufcibgelongtblr}
```

A forma sem metadados opcionais é `\begin{ufcibgelongtblr}{colspec={l r}}`, seguida das linhas e de `\end{ufcibgelongtblr}`. Essa possibilidade é um contrato de sintaxe, **não uma dispensa das exigências normativas de título ou fonte**.

O ambiente `longabnttblr` padrão já aplica o mesmo rodapé final quando o autor usa o comando literal `\bottomrule`; `ufcibgelongtblr` continua sendo a variante explícita e estrita que rejeita esse comando no corpo. A evidência automática é parcial, com uma tabela longa controlada e casos curtos do modo estrito; revise visualmente o PDF de depósito. Ao definir explicitamente `theme=...` nos metadados, o adaptador preserva o `\\bottomrule` original, pois o tema pode substituir o rodapé final; nesse caso, verifique a paginação e a conformidade manualmente. Larguras variáveis, tabelas complexas, temas personalizados e exceções normativas requerem validações adicionais.

### Fonte, tamanho e espaçamento

A política institucional coberta pelo projeto admite Times New Roman ou Arial para o corpo textual. Configure:

```tex
font = times,
strict-font = false
```

ou:

```tex
font = arial,
strict-font = true
```

`strict-font=true` exige a identidade literal da família configurada; ambientes portáveis podem usar fallback somente quando a política não for estrita. A classe controla o tamanho, o espaçamento e o recuo dos parágrafos normais.

### Seções e subseções

Use a hierarquia normal do LaTeX:

```tex
\section{Introdução}
\subsection{Objetivos}
\subsubsection{Objetivo específico}
\paragraph{Detalhamento}
\subparagraph{Observação}
```

A classe mantém até cinco níveis, aplica a numeração progressiva e controla a abertura das seções primárias. Evite construir títulos manualmente com negrito e quebras de linha.

## Elementos pré-textuais

O fluxo básico é:

```tex
\pretextual

\ufcPrintCover
\ufcPrintTitlePage
\ufcPrintApprovalPage
\ufcPrintSummary{frontmatter/summary}
\ufcPrintAbstract{frontmatter/abstract}
\ufcPrintTableOfContents
```

### Capa e folha de rosto

`\ufcPrintCover` usa os metadados de `\ufcsetup`. A chave `cover=false` omite a capa quando o perfil ou edital permitir.

`\ufcPrintTitlePage` produz a folha de rosto conforme o perfil selecionado.

### Folha de aprovação

`\ufcPrintApprovalPage` usa `approval-date`, orientador, coorientador e membros da banca configurados. Para divulgação no Repositório Institucional da UFC, as [regras de recebimento de TCC](https://biblioteca.ufc.br/pt/normas-sibi/normas-para-o-recebimento-de-tcc/) e de [teses e dissertações](https://biblioteca.ufc.br/pt/normas-sibi/normas-para-o-recebimento-de-teses-e-dissertacoes/) determinam que a folha de aprovação seja apresentada **sem as assinaturas dos membros da banca**. A classe não deve inserir imagens de assinaturas como substituto do procedimento institucional; confirme os trâmites com a secretaria responsável.

### Elementos pré-textuais opcionais

Os seguintes elementos são ativados apenas quando fizerem sentido no trabalho:

```tex
\ufcPrintCatalogCard{frontmatter/catalog-card}
\ufcPrintErrata{frontmatter/errata}
\ufcPrintDedication{frontmatter/dedication}
\ufcPrintAcknowledgments{frontmatter/acknowledgments}
\ufcPrintEpigraph{frontmatter/epigraph}
```

**Ficha catalográfica visual facultativa na UFC:** a [Instrução Normativa Conjunta nº 2/2026](https://biblioteca.ufc.br/pt/servicos-e-produtos/recebimento-e-divulgacao-de-dissertacoes-teses-e-tccs/), conforme a [FAQ oficial do Sistema de Bibliotecas](https://biblioteca.ufc.br/pt/perguntas-frequentes/ficha-catalografica-2/), tornou facultativa sua inclusão em TCC, dissertações e teses; sua ausência não impede a aprovação nem o depósito institucional. O antigo módulo Catalog foi descontinuado. Portanto, use `\ufcPrintCatalogCard` apenas quando tiver uma ficha válida e desejar incluí-la; não considere sua ausência um erro de conformidade. Essa dispensa específica **não elimina** a coleta institucional de metadados nem altera outros requisitos de depósito. Dedicatória, agradecimentos e epígrafe também dependem da aplicabilidade ao trabalho. Quando houver financiamento sujeito à Portaria CAPES nº 206/2018, inclua o agradecimento exigido segundo a condição real do trabalho.

### Resumo, abstract e palavras-chave

O arquivo do resumo termina com:

```tex
\ufcSummaryKeywords{palavra 1; palavra 2; palavra 3.}
```

O abstract usa:

```tex
\keywords{keyword 1; keyword 2; keyword 3.}
```

O projeto valida a faixa de 150 a 500 palavras aplicada ao trabalho acadêmico de referência e a apresentação prevista no contrato vigente.

### Sumário e listas

O sumário é gerado com:

```tex
\ufcPrintTableOfContents
```

Elementos pré-textuais não entram no sumário. A hierarquia visual acompanha a hierarquia das seções e os números de página permanecem alinhados à direita.

As listas são opcionais. Exemplos:

```tex
\ufcPrintListOfIllustrations
\ufcPrintListOfTables
\ufcPrintListOfCodeListings
\ufcPrintListOfAlgorithms
\ufcPrintListOfAbbreviationsAndAcronyms{frontmatter/abbreviations-and-acronyms}
\ufcPrintListOfSymbols{frontmatter/symbols}
```

Produza apenas as listas úteis para o documento real.

## Texto acadêmico

Depois dos elementos pré-textuais:

```tex
\textual
```

Divida o trabalho em arquivos pequenos, por exemplo:

```tex
\input{chapters/1-introduction}
\input{chapters/2-theoretical-background}
\input{chapters/3-methodology}
\input{chapters/4-results}
\input{chapters/5-conclusion}
```

O tutorial distribuído segue exatamente essa estrutura.

### Citações

A infraestrutura bibliográfica usa `biblatex-abnt`. Prefira comandos bibliográficos em vez de digitar autor e ano manualmente.

Forma narrativa:

```tex
\textcite{lamport1994} descreve...
```

Forma parentética:

```tex
... no processo de preparação do documento \parencite{lamport1994}.
```

Uma citação direta real deve reproduzir a fonte consultada e informar o localizador aplicável. Citações longas usam o mecanismo da classe para manter recuo, fonte e espaçamento coerentes; não simule o bloco com espaços.

### Referências

Registre a base bibliográfica:

```tex
\ufcAddBibliographyResource{backmatter/references.bib}
```

e imprima a lista ao final:

```tex
\ufcPrintReferences
```

A apresentação segue o contrato da NBR 6023:2025 adotado pelo projeto: alinhamento à esquerda, espaço simples internamente e separação entre entradas conforme a regra implementada.

### Figuras, gráficos e outros objetos

O padrão de objeto da classe separa identificação, fonte e conteúdo:

```tex
\legend{figure}{Fluxo simplificado da análise}
\ufcSource{Elaboração própria.}
\label{fig:fluxo}
\begin{ufcobject}[here]
  \centering
  \includegraphics[width=.65\linewidth]{figures/example-flow.png}
\end{ufcobject}
```

A indicação de fonte é obrigatória no escopo exercitado pelo projeto. Para fonte externa, associe também a citação correspondente quando aplicável.

### Tabelas numéricas

Com `tables=tabularray`, o tutorial usa `tallabnttblr`. Tabelas numéricas seguem a apresentação tabular adotada pelo projeto: laterais abertas e regras horizontais estruturais, sem grade completa no corpo.

### Código-fonte e algoritmos

Ative o módulo desejado em `\ufcsetup`:

```tex
code = listings,
algorithms = algpseudocodex
```

Código externo pode ser incluído com:

```tex
\ufcInputListing[language=Python]{code/analysis.py}
```

A referência completa também documenta `ufclisting`, `\ufcInputMinted` e `ufcalgorithm`. A escolha do módulo de código ou da numeração de linhas é política editorial, não uma exigência geral da ABNT.

**Listagens dentro de caixas (v3.1.0):** `\ufcInputListing` suporta a importação no texto e, com a correção incorporada pela [PR #592](https://github.com/tiagosombrra/abntexto-ufc/pull/592), em `ufcobject`/`place` no contexto funcional testado. Entretanto, a caixa não se divide entre páginas: para um arquivo grande use `\ufcInputListing` diretamente no corpo textual. O comando upstream `\lstinputlisting` não herda automaticamente essa correção. Consulte a [referência de listagens](COMMAND-REFERENCE.md#ufcinputlistingopçõesarquivo).

### Equações

Use os ambientes matemáticos normais do LaTeX:

```tex
\begin{equation}
  \bar{x}=\frac{1}{n}\sum_{i=1}^{n}x_i
  \label{eq:media}
\end{equation}
```

Referencie a equação com `\ref{eq:media}` quando ela precisar ser identificada no texto.

As expressões destacadas são centralizadas por padrão. Para alinhá-las à
esquerda, use a opção nativa do LaTeX `\documentclass[fleqn]{abntexto-ufc}`
e, se necessário, ajuste `\mathindent` no preâmbulo. A numeração permanece à
direita, entre parênteses; o alinhamento da expressão não altera essa regra.
A opção também se aplica a ambientes matemáticos do `amsmath`.

## Elementos pós-textuais

### Referências

`\ufcPrintReferences` deve aparecer depois do texto principal e antes dos demais elementos pós-textuais aplicáveis.

### Glossário

Com `glossary=glossaries`, declare as entradas em um arquivo carregado no preâmbulo e imprima:

```tex
\ufcPrintGlossary
```

Use glossário somente quando as definições realmente ajudarem o leitor.

### Apêndices e anexos

Material elaborado pelo autor:

```tex
\appendix{Instrumento de validação}
\input{backmatter/appendices/appendix-a}
```

Material externo:

```tex
\annex{Documento complementar externo}
\input{backmatter/annexes/annex-a}
```

Cada elemento inicia em página própria e recebe a apresentação de cabeçalho definida pela classe.

Se o anexo tiver referências próprias, a ABNT NBR 14724:2024, § 4.2.3.1 (versão corrigida de 2025), prevê apresentá-las em nota de rodapé do próprio anexo ou em lista específica. Não deixe essas referências apenas na lista geral. Se usar BibLaTeX e quiser evitar duplicar ali uma obra citada somente no anexo, isole as citações do anexo em um ambiente `refsection`; use a referência completa na nota (`\fullcite`) ou imprima a lista local (`\printbibliography`).

### Índice

O índice remissivo é opcional. O título segue o Guia UFC (§ 3.2.3.5): centralizado, em maiúsculas, negrito e tamanho 12. O guia referencia a ABNT NBR 6034:2004, substituída na ABNT pela edição de 2026. A verificação do título segundo o guia não certifica o conteúdo ou a estrutura do índice conforme a edição de 2026.

Para habilitar o índice:

```tex
index = imakeidx
```

marque termos com `\index{...}` e imprima `\ufcPrintIndex`. O tutorial não gera índice por padrão.

## PDF/A e validação

O template declara os metadados PDF antes de `\documentclass`:

```tex
\DocumentMetadata{
  lang = pt-BR,
  pdfstandard = A-2b,
  pdfversion = 1.7
}
```

PDF/A-2b é o **alvo técnico de certificação do projeto**, não um subtipo expressamente imposto pelas orientações públicas de depósito da UFC. Para TCC, teses e dissertações recebidos pelo Sistema de Bibliotecas da UFC, as páginas oficiais exigem o arquivo eletrônico em **PDF/A, da capa aos anexos** ([TCC](https://biblioteca.ufc.br/pt/normas-sibi/normas-para-o-recebimento-de-tcc/) e [pós-graduação](https://biblioteca.ufc.br/pt/normas-sibi/normas-para-o-recebimento-de-teses-e-dissertacoes/)). A presença de `pdfstandard = A-2b` no fonte **não comprova** que o arquivo gerado esteja conforme: valide o PDF efetivo, as fontes incorporadas e o relatório da ferramenta especializada, além da inspeção visual. Consulte a secretaria do curso ou programa para eventuais exigências adicionais de depósito.

Para validação local profunda:

```bash
python3 tools/validate-ufc-pdf.py template/main.pdf --profile strict
```

O Web/Lite oferece verificações compatíveis com o navegador, mas não promove checks profundos indisponíveis a PASS automático.

## Compilação

No repositório:

```bash
make compile
```

O fluxo chama Biber, glossário e índice quando necessários e executa as passagens adicionais de LaTeX para estabilizar referências.

Para desenvolvimento:

```bash
make check
```

Para certificação de release:

```bash
make release-check
```

O último comando é um gate de engenharia do projeto, não uma etapa exigida de um aluno que apenas usa o template.

## Solução de problemas de compilação e validação

| Sintoma | Diagnóstico inicial | Próxima ação |
| --- | --- | --- |
| Arquivo de imagem ou `.tex` ausente | Diretórios foram reorganizados ou `coat-of-arms=true` sem ativo | Restaurar a estrutura do bundle; para um teste sem marca institucional, selecionar `coat-of-arms=false` |
| Referências/citações indefinidas | Biber não executado, entrada `.bib` ausente ou chave divergente | Verificar o arquivo bibliográfico e executar o fluxo completo de compilação, com as passagens adicionais |
| Títulos automáticos em idioma diferente do corpo | `document-language`, `labels-language` e `\DocumentMetadata` não estão coerentes | Conferir a [tabela de idiomas](#revisão-prática-do-idioma-e-do-pdf-v310-em-desenvolvimento) e testar os quatro rótulos separados |
| Erro em `\ufcInputListing` aninhado ou listagem longa truncada | Classe publicada antiga, importador upstream ou caixa sem quebra de páginas | Na prévia v3.1.0 usar `\ufcInputListing` público; deslocar listagens longas para fora de `place` |
| Erro de fonte com `strict-font=true` | Família literal solicitada não disponível ao mecanismo TeX | Instalar/configurar legalmente a fonte ou mudar de política editorial; não tratar substituição silenciosa como aprovação |
| PDF/A não validado pelo Web/Lite | O navegador não executa a auditoria completa da estrutura/fontes | Validar com CLI/Deep e, quando exigido, com veraPDF; revisar o relatório e o PDF visualmente |

Se o erro persistir, abra uma [issue](https://github.com/tiagosombrra/abntexto-ufc/issues) informando versão, `type`, engine (`pdfLaTeX`/`LuaLaTeX`), log e um exemplo mínimo sem dados pessoais.

## Checklist de entrega

Antes de entregar:

1. confirme o perfil e os metadados;
2. remova conteúdo e arquivos demonstrativos que não pertencem ao trabalho;
3. confira todas as citações contra as fontes realmente consultadas;
4. revise referências, figuras, tabelas, códigos e equações;
5. mantenha apenas elementos pré e pós-textuais aplicáveis;
6. execute a compilação completa;
7. verifique visualmente o PDF inteiro;
8. valide PDF/A e fontes quando o procedimento de depósito exigir;
9. confira as regras atuais do curso/programa e do Sistema de Bibliotecas da UFC.

## Autoridade normativa

A rastreabilidade normativa detalhada permanece em [NORMATIVE-BASE.md](NORMATIVE-BASE.md), [NORMATIVE-CURRENCY.md](NORMATIVE-CURRENCY.md) e no contrato de máquina em `standards/`. Este guia é documentação secundária de uso e não cria requisitos novos.
