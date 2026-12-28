---
layout: post
title: um post com componentes avançados de imagem
date: 2024-01-27 11:46:00
description: é assim que componentes avançados de imagem podem ficar
tags: formatação imagens
categories: exemplos
thumbnail: assets/img/9.jpg
images:
  compare: true
  slider: true
---

Este é um post de exemplo com componentes avançados de imagem.

## Carrossel de imagens

Este é um carrossel de imagens simples. Ele usa a biblioteca [Swiper](https://swiperjs.com/). Consulte a [página de exemplos](https://swiperjs.com/demos) para saber mais sobre o que é possível fazer com ela.

<swiper-container keyboard="true" navigation="true" pagination="true" pagination-clickable="true" pagination-dynamic-bullets="true" rewind="true">
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/9.jpg" class="img-fluid rounded z-depth-1" %}</swiper-slide>
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/7.jpg" class="img-fluid rounded z-depth-1" %}</swiper-slide>
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/8.jpg" class="img-fluid rounded z-depth-1" %}</swiper-slide>
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/10.jpg" class="img-fluid rounded z-depth-1" %}</swiper-slide>
  <swiper-slide>{% include figure.liquid loading="eager" path="assets/img/12.jpg" class="img-fluid rounded z-depth-1" %}</swiper-slide>
</swiper-container>

## Comparador de imagens

Este é um comparador de imagens simples. Ele usa a biblioteca [img-comparison-slider](https://img-comparison-slider.sneas.io/). Consulte a [página de exemplos](https://img-comparison-slider.sneas.io/examples.html) para saber mais sobre o que é possível fazer com ela.

<img-comparison-slider>
  {% include figure.liquid path="assets/img/prof_pic.jpg" class="img-fluid rounded z-depth-1" slot="first" %}
  {% include figure.liquid path="assets/img/prof_pic_color.png" class="img-fluid rounded z-depth-1" slot="second" %}
</img-comparison-slider>
