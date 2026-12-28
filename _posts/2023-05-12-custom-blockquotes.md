---
layout: post
title: um post com blocos de citação personalizados
date: 2023-05-12 15:53:00-0400
description: um exemplo de post do blog com blocos de citação personalizados
tags: formatação citações
categories: exemplos
giscus_comments: true
related_posts: true
---

Este post mostra como adicionar estilos personalizados aos blocos de citação. Baseado na implementação do [jekyll-gitbook](https://github.com/sighingnow/jekyll-gitbook).

Decidimos oferecer os mesmos blocos de citação personalizados do [jekyll-gitbook](https://sighingnow.github.io/jekyll-gitbook/jekyll/2022-06-30-tips_warnings_dangers.html), que também aparecem nos estilos de muitos outros sites. As definições dos estilos estão no arquivo [\_sass/\_typograms.scss](https://github.com/al-org-dev/al-folio-core/blob/main/_sass/_typograms.scss), mais especificamente:

```scss
/* Tips, warnings, and dangers */
.post .post-content blockquote {
  &.block-tip {
    border-color: var(--global-tip-block);
    background-color: var(--global-tip-block-bg);

    p {
      color: var(--global-tip-block-text);
    }

    h1,
    h2,
    h3,
    h4,
    h5,
    h6 {
      color: var(--global-tip-block-title);
    }
  }

  &.block-warning {
    border-color: var(--global-warning-block);
    background-color: var(--global-warning-block-bg);

    p {
      color: var(--global-warning-block-text);
    }

    h1,
    h2,
    h3,
    h4,
    h5,
    h6 {
      color: var(--global-warning-block-title);
    }
  }

  &.block-danger {
    border-color: var(--global-danger-block);
    background-color: var(--global-danger-block-bg);

    p {
      color: var(--global-danger-block-text);
    }

    h1,
    h2,
    h3,
    h4,
    h5,
    h6 {
      color: var(--global-danger-block-title);
    }
  }
}
```

Um bloco de citação comum pode ser usado assim:

```markdown
> Este é um bloco de citação comum
> e pode ser usado normalmente
```

> Este é um bloco de citação comum
> e pode ser usado normalmente

Esses estilos personalizados podem ser usados adicionando a classe específica ao bloco de citação, assim:

<!-- prettier-ignore-start -->

```markdown
> ##### DICA
>
> Uma dica pode ser usada quando você quer dar um conselho
> relacionado a determinado conteúdo.
{: .block-tip }
```

> ##### DICA
>
> Uma dica pode ser usada quando você quer dar um conselho
> relacionado a determinado conteúdo.
{: .block-tip }

```markdown
> ##### AVISO
>
> Isto é um aviso e, portanto, deve
> ser usado quando você quer alertar o usuário
{: .block-warning }
```

> ##### AVISO
>
> Isto é um aviso e, portanto, deve
> ser usado quando você quer alertar o usuário
{: .block-warning }

```markdown
> ##### PERIGO
>
> Esta é uma zona de perigo e, portanto, deve
> ser usada com cuidado
{: .block-danger }
```

> ##### PERIGO
>
> Esta é uma zona de perigo e, portanto, deve
> ser usada com cuidado
{: .block-danger }

<!-- prettier-ignore-end -->
