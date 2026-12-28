---
layout: page
title: projeto 3 com um nome muito longo
description: um projeto que redireciona para outro site
img: assets/img/7.jpg
redirect: https://www.wikipedia.org/
importance: 3
category: trabalho
---

Cada projeto tem uma bela página de apresentação.
É fácil incluir imagens em um formato flexível de grade com 3 colunas.
Suas fotos podem ocupar 1/3, 2/3 ou a largura total.

Para dar um fundo ao seu projeto na página de portfólio, basta adicionar a tag img ao front matter, assim:

    ---
    layout: page
    title: projeto
    description: um projeto com imagem de fundo
    img: /assets/img/12.jpg
    ---

<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/1.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
    </div>
    <div class="col-sm mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/3.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
    </div>
    <div class="col-sm mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/5.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Coloque legendas nas fotos com facilidade. À esquerda, uma estrada atravessa um túnel. No meio, folhas caem artisticamente em um ensaio fotográfico hipster. À direita, em outro ensaio hipster, um lenhador segura um punhado de agulhas de pinheiro.
</div>
<div class="row">
    <div class="col-sm mt-3 mt-md-0">
        {% include figure.liquid loading="eager" path="assets/img/5.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Esta imagem também pode ter uma legenda. Parece mágica.
</div>

Você também pode colocar texto comum entre as fileiras de imagens.
Digamos que você queira escrever um pouco sobre o seu projeto antes de mostrar o restante das imagens.
Você descreve como trabalhou, suou, _deu o sangue_ pelo projeto e então... revela toda a sua glória na próxima fileira de imagens.

<div class="row justify-content-sm-center">
    <div class="col-sm-8 mt-3 mt-md-0">
        {% include figure.liquid path="assets/img/6.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
    </div>
    <div class="col-sm-4 mt-3 mt-md-0">
        {% include figure.liquid path="assets/img/11.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
    </div>
</div>
<div class="caption">
    Você também pode ter imagens com um estilo artístico de 2/3 + 1/3, como estas.
</div>

O código é simples.
Basta envolver suas imagens com `<div class="col-sm">` e colocá-las dentro de `<div class="row">` (leia mais sobre o sistema <a href="https://getbootstrap.com/docs/4.4/layout/grid/">Bootstrap Grid</a>).
Para tornar as imagens responsivas, adicione a classe `img-fluid` a cada uma; para cantos arredondados e sombras, use as classes `rounded` e `z-depth-1`.
Este é o código da última fileira de imagens acima:

{% raw %}

```html
<div class="row justify-content-sm-center">
  <div class="col-sm-8 mt-3 mt-md-0">
    {% include figure.liquid path="assets/img/6.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
  </div>
  <div class="col-sm-4 mt-3 mt-md-0">
    {% include figure.liquid path="assets/img/11.jpg" title="imagem de exemplo" class="img-fluid rounded z-depth-1" %}
  </div>
</div>
```

{% endraw %}
