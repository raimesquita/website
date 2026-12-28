---
layout: page
title: plugins
permalink: /plugins/
nav: false
description: catálogo do ecossistema de plugins em destaque e incluídos no al-folio v1.x
---

O `al-folio` `v1.x` é um projeto inicial cujos recursos de execução pertencem a plugins.
Esta página lista os plugins reconhecidos no catálogo do ecossistema (`_data/featured_plugins.yml`).

## Convenção de nomes

- Plugins acoplados ao tema:
  - repositório: `al-folio-<recurso>`
  - id da gem/do plugin: `al_folio_<recurso>`
- Plugins reutilizáveis:
  - repositório: `al-<recurso>` ou nome neutro
  - id da gem/do plugin alinhado ao namespace do plugin

Plugins de terceiros que não sejam `al-*` também podem ser destacados.

## Plugins incluídos

{% assign bundled_plugins = site.data.featured_plugins | where: "status", "bundled" %}

<table>
  <thead>
    <tr>
      <th>Nome</th>
      <th>Gem</th>
      <th>ID do plugin</th>
      <th>Compatibilidade</th>
      <th>Responsável</th>
      <th>Demonstração</th>
      <th>Observações</th>
    </tr>
  </thead>
  <tbody>
    {% for plugin in bundled_plugins %}
      <tr>
        <td>{{ plugin.name }}<br><small><code>{{ plugin.repo_url }}</code></small></td>
        <td><code>{{ plugin.gem_name }}</code></td>
        <td><code>{{ plugin.jekyll_plugin_id }}</code></td>
        <td><code>{{ plugin.compat.al_folio_min }}</code> - <code>{{ plugin.compat.al_folio_max }}</code></td>
        <td>{{ plugin.owner }}</td>
        <td><code>{{ plugin.demo_path }}</code></td>
        <td>{{ plugin.notes }}</td>
      </tr>
    {% endfor %}
  </tbody>
</table>

## Plugins somente em destaque

{% assign featured_only_plugins = site.data.featured_plugins | where: "status", "featured" %}
{% if featured_only_plugins.size == 0 %}
Ainda não há plugins somente em destaque.
Abra uma issue do tipo **Plugin Feature Proposal** se quiser que seu plugin seja considerado.
{% else %}

<table>
  <thead>
    <tr>
      <th>Nome</th>
      <th>Gem</th>
      <th>ID do plugin</th>
      <th>Compatibilidade</th>
      <th>Responsável</th>
      <th>Demonstração</th>
      <th>Observações</th>
    </tr>
  </thead>
  <tbody>
    {% for plugin in featured_only_plugins %}
      <tr>
        <td>{{ plugin.name }}<br><small><code>{{ plugin.repo_url }}</code></small></td>
        <td><code>{{ plugin.gem_name }}</code></td>
        <td><code>{{ plugin.jekyll_plugin_id }}</code></td>
        <td><code>{{ plugin.compat.al_folio_min }}</code> - <code>{{ plugin.compat.al_folio_max }}</code></td>
        <td>{{ plugin.owner }}</td>
        <td><code>{{ plugin.demo_path }}</code></td>
        <td>{{ plugin.notes }}</td>
      </tr>
    {% endfor %}
  </tbody>
</table>
{% endif %}

## Como propor um plugin para destaque

1. Abra uma issue do tipo **Plugin Feature Proposal** neste repositório.
2. Forneça os metadados do plugin (URL do repositório, nome da gem, id do plugin, compatibilidade, caminho da demonstração, contato do mantenedor).
3. Abra um PR atualizando `_data/featured_plugins.yml`.
4. Se quiser que o plugin venha incluído por padrão, inclua no mesmo PR as alterações em `Gemfile` e `_config.yml`.

Destacar e incluir um plugin são decisões separadas dos mantenedores.
