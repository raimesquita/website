---
layout: post
title: um post com bibliografia
date: 2023-07-12 09:56:00-0400
description: um exemplo de post do blog com bibliografia
tags: formatação bibliografia
categories: exemplos
giscus_comments: true
related_posts: false
related_publications: true
---

Este post mostra como adicionar bibliografia a posts simples do blog. Aceitamos todos os estilos de citação do [jekyll-scholar](https://github.com/inukshuk/jekyll-scholar). Isso inclui citações simples como {% cite einstein1950meaning %}, citações múltiplas como {% cite einstein1950meaning einstein1905movement %}, referências longas como {% reference einstein1905movement %} e também transcrições:

{% quote einstein1905electrodynamics %}
Lorem ipsum dolor sit amet, consectetur adipisicing elit,
sed do eiusmod tempor.

Lorem ipsum dolor sit amet, consectetur adipisicing.
{% endquote %}

Se preferir algo mais acadêmico, veja o [post no estilo distill]({% post_url 2018-12-22-distill %}).
