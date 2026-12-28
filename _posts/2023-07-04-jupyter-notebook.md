---
layout: post
title: um post com jupyter notebook
date: 2023-07-04 08:57:00-0400
description: um exemplo de post do blog com jupyter notebook
tags: formatação jupyter
categories: exemplos
giscus_comments: true
related_posts: false
---

Para incluir um jupyter notebook em um post, você pode usar o seguinte código:

{% raw %}

```liquid
{::nomarkdown}
{% assign jupyter_path = 'assets/jupyter/blog.ipynb' | relative_url %}
{% capture notebook_exists %}{% file_exists assets/jupyter/blog.ipynb %}{% endcapture %}
{% if notebook_exists == 'true' %}
  {% jupyter_notebook jupyter_path %}
{% else %}
  <p>Desculpe, o notebook que você procura não existe.</p>
{% endif %}
{:/nomarkdown}
```

{% endraw %}

Vamos por partes: isso é possível graças ao [plugin Jekyll Jupyter Notebook](https://github.com/red-data-tools/jekyll-jupyter-notebook), que permite incorporar jupyter notebooks aos seus posts. Basicamente, ele chama [`jupyter nbconvert --to html`](https://nbconvert.readthedocs.io/en/latest/usage.html#convert-html) para converter o notebook em uma página html e depois a inclui no post. Como o [Kramdown](https://jekyllrb.com/docs/configuration/markdown/) é o renderizador de Markdown padrão do Jekyll, precisamos envolver a chamada do plugin com a tag [::nomarkdown](https://kramdown.gettalong.org/syntax.html#extensions) para que o Kramdown não processe essa parte e mantenha o conteúdo como está.

O plugin recebe como entrada o caminho do notebook, mas supõe que o arquivo existe. Se quiser verificar se o arquivo existe antes de chamar o plugin, use o filtro `file_exists`. Isso evita que o plugin receba um erro 404 e acabe exibindo a página principal dentro dele. Se o arquivo não existir, você pode mostrar uma mensagem ao usuário. O código acima gera o seguinte:

{::nomarkdown}
{% assign jupyter_path = "assets/jupyter/blog.ipynb" | relative_url %}
{% capture notebook_exists %}{% file_exists assets/jupyter/blog.ipynb %}{% endcapture %}
{% if notebook_exists == "true" %}
{% jupyter_notebook jupyter_path %}
{% else %}

<p>Desculpe, o notebook que você procura não existe.</p>
{% endif %}
{:/nomarkdown}

Observe que o jupyter notebook é compatível com os temas claro e escuro.
