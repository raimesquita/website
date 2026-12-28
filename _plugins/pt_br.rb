# frozen_string_literal: true

# Brazilian Portuguese for text hard-coded in the al-folio gems.
#
# The theme has no translation files, so this rewrites its fixed labels after
# each page renders instead of shadowing ~20 gem templates that would go stale
# on every gem update. If a gem changes a label, that label simply shows up in
# English again until the pattern here is updated.
#
# Page content is NOT handled here: edit _pages/, _posts/, _data/ and so on.
module PtBr
  MONTHS = %w[janeiro fevereiro março abril maio junho julho agosto setembro outubro novembro dezembro].freeze
  SHORT_MONTHS = %w[jan. fev. mar. abr. maio jun. jul. ago. set. out. nov. dez.].freeze
  ENGLISH_MONTHS = %w[Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec].freeze

  # English display format => Portuguese one. Other formats (years, BibTeX
  # months, ISO dates) are left untouched because machines read them.
  DATE_FORMATS = {
    "%B %d, %Y" => "%-d de %B de %Y",
    "%b %d, %Y" => "%-d de %b de %Y",
    "%-d %B %Y" => "%-d de %B de %Y",
    "%b %Y" => "%b %Y"
  }.freeze

  module DateFilter
    def date(input, format)
      translated = DATE_FORMATS[format.to_s]
      # The Distill runtime parses its date with JavaScript, so it must stay in English.
      page = @context && @context.registers[:page]
      return super unless translated && !(page && page["layout"] == "distill")

      month = super(input, "%-m").to_s
      return super unless month.match?(/\A\d{1,2}\z/)

      index = month.to_i - 1
      super(input, translated.gsub("%B", MONTHS[index]).gsub("%b", SHORT_MONTHS[index]))
    end
  end

  # Text of a whole element: >Label<
  LABELS = {
    # publications
    "Abs" => "Resumo", "Supp" => "Supl.", "Video" => "Vídeo", "Code" => "Código",
    "Poster" => "Pôster", "Website" => "Site", "Awarded" => "Premiado",
    "References" => "Referências", "selected publications" => "publicações selecionadas",
    "news" => "notícias", "latest posts" => "posts recentes",
    "No news so far..." => "Nenhuma notícia por enquanto...",
    "No posts so far..." => "Nenhum post por enquanto...",
    # navigation, posts
    "(current)" => "(atual)", "Toggle navigation" => "Alternar navegação", "Contents" => "Sumário",
    "Enjoy Reading This Article?" => "Gostou deste artigo?",
    "Here are some more articles you might like to read next:" => "Veja outros artigos que talvez você goste de ler:",
    "Subscribe to be notified of future articles:" => "Inscreva-se para ser avisado sobre novos artigos:",
    "or as a BibTeX entry:" => "ou como uma entrada BibTeX:",
    # courses
    "No courses available yet." => "Nenhuma disciplina disponível ainda.",
    "No schedule available for this course." => "Nenhum cronograma disponível para esta disciplina.",
    "Instructor:" => "Docente:", "Term:" => "Período:", "Location:" => "Local:", "Time:" => "Horário:",
    "Schedule" => "Cronograma", "Week" => "Semana", "Date" => "Data", "Topic" => "Tema", "Materials" => "Materiais",
    "Show Calendar" => "Mostrar calendário",
    # books
    "UNCATEGORIZED" => "SEM CATEGORIA", "ABANDONED" => "ABANDONADO", "FINISHED" => "LIDO",
    "INTERESTED" => "TENHO INTERESSE", "PAUSED" => "PAUSADO", "QUEUED" => "NA FILA",
    "READING" => "LENDO", "REREAD" => "RELIDO",
    # CV (section keys in _data/cv.yml must stay in English: the CV gem matches on them)
    "Contact Information" => "Informações de contato", "Name" => "Nome", "Professional Title" => "Título profissional",
    "Email" => "E-mail", "Phone" => "Telefone", "Location" => "Localização",
    "Professional Summary" => "Resumo profissional", "Experience" => "Experiência", "Volunteer" => "Voluntariado",
    "Education" => "Formação", "Awards" => "Prêmios", "Honors and Awards" => "Honrarias e prêmios",
    "Publications" => "Publicações", "Skills" => "Habilidades", "Languages" => "Idiomas",
    "Interests" => "Interesses", "Academic Interests" => "Interesses acadêmicos", "Certificates" => "Certificados",
    "Projects" => "Projetos", "Open Source Projects" => "Projetos de código aberto",
    # comments, newsletter
    "giscus comments misconfigured" => "comentários do giscus não configurados",
    "comments powered by giscus." => "comentários fornecidos pelo giscus.",
    "comments powered by Disqus." => "comentários fornecidos pelo Disqus.",
    "subscribe" => "inscrever-se", "Please wait..." => "Aguarde...", "You're subscribed!" => "Inscrição confirmada!",
    "Oops! Something went wrong, please try again" => "Ops! Algo deu errado, tente novamente"
  }.freeze
  LABEL_PATTERN = />(\s*)(#{Regexp.union(LABELS.keys.sort_by { |k| -k.length }).source})(\s*)</.freeze

  # Attribute values: title, aria-label, alt, placeholder.
  ATTRIBUTES = {
    "Toggle navigation" => "Alternar navegação", "Search" => "Buscar", "Open search" => "Abrir busca",
    "Change theme" => "Mudar tema", "Change color theme" => "Mudar tema de cores",
    "Table of contents" => "Sumário", "Blog page navigation" => "Navegação das páginas do blog",
    "Type to filter" => "Digite para filtrar", "Type to start searching" => "Digite para começar a buscar",
    "project thumbnail" => "miniatura do projeto", "Code Repository" => "Repositório de código",
    "GitHub Stars" => "Estrelas no GitHub", "Google Scholar link" => "Link do Google Acadêmico",
    "Inspirehep link" => "Link do Inspirehep"
  }.freeze
  ATTRIBUTE_PATTERN = /\b(title|aria-label|alt|placeholder)="(#{Regexp.union(ATTRIBUTES.keys).source})"/.freeze

  COLLECTIONS = { "posts" => "posts", "books" => "livros", "news" => "notícias", "projects" => "projetos", "teachings" => "disciplinas" }.freeze

  # Entries of the ctrl-k search menu, which is an inline script.
  SEARCH = {
    'section: "Navigation"' => 'section: "Navegação"', 'section: "Dropdown"' => 'section: "Menu"',
    'section: "Books"' => 'section: "Livros"', 'section: "News"' => 'section: "Notícias"',
    'section: "Projects"' => 'section: "Projetos"', 'section: "Teachings"' => 'section: "Disciplinas"',
    "section: 'Socials'" => "section: 'Redes sociais'", "section: 'Theme'" => "section: 'Tema'",
    "title: 'email'" => "title: 'e-mail'", "title: 'Work'" => "title: 'Trabalho'",
    "title: 'Custom_social'" => "title: 'Rede social personalizada'",
    "'Change theme to light'" => "'Mudar para o tema claro'", "'Change theme to dark'" => "'Mudar para o tema escuro'",
    "'Use system default theme'" => "'Usar o tema padrão do sistema'",
    "'Change the theme of the site to Light'" => "'Muda o tema do site para claro'",
    "'Change the theme of the site to Dark'" => "'Muda o tema do site para escuro'",
    "'Change the theme of the site to System Default'" => "'Muda o tema do site para o padrão do sistema'"
  }.freeze

  # Text inside the theme's JavaScript files, relative to the built site.
  SCRIPTS = {
    "assets/js/copy_code.js" => { "Copy code to clipboard" => "Copiar código para a área de transferência" },
    "assets/js/calendar-setup.js" => { "Hide Calendar" => "Ocultar calendário", "Show Calendar" => "Mostrar calendário" },
    "assets/js/table-engine.js" => {
      "Search table..." => "Buscar na tabela...", "Search table rows" => "Buscar nas linhas da tabela",
      '"Prev"' => '"Anterior"', '"Next"' => '"Próxima"', "Select row" => "Selecionar linha", "`Page $" => "`Página $"
    },
    "assets/al_search/js/search/ninja-footer.min.js" => {
      "to select" => "selecionar", "to navigate" => "navegar", "to close" => "fechar", "move to parent" => "voltar ao nível anterior"
    }
  }.freeze

  # The Distill runtime is pinned by an integrity hash and cannot be edited, so
  # the few labels it creates in the browser are translated there.
  DISTILL_SCRIPT = <<~HTML
    <script>
      (function () {
        var labels = {
          Authors: "Autores", Affiliations: "Afiliações", Published: "Publicado em", Footnotes: "Notas de rodapé",
          References: "Referências", "Updates and Corrections": "Atualizações e correções", "Not published yet.": "Ainda não publicado."
        };
        var months = {
          Jan: "jan.", Feb: "fev.", Mar: "mar.", Apr: "abr.", May: "maio", Jun: "jun.",
          Jul: "jul.", Aug: "ago.", Sep: "set.", Oct: "out.", Nov: "nov.", Dec: "dez."
        };
        function translate() {
          document.querySelectorAll("d-byline h3, d-byline p, d-byline em, d-appendix h3").forEach(function (el) {
            if (el.children.length) return;
            var text = el.textContent.trim();
            var date = text.match(/^([A-Z][a-z]{2})[a-z]*\\.? (\\d{1,2}), (\\d{4})$/);
            var result = labels[text] || (date && months[date[1]] && date[2] + " de " + months[date[1]] + " de " + date[3]);
            if (result) el.textContent = result;
          });
        }
        new MutationObserver(translate).observe(document.body, { childList: true, subtree: true });
        translate();
      })();
    </script>
  HTML

  module_function

  def translate(html, distill: false)
    html = html.gsub(LABEL_PATTERN) { ">#{$1}#{LABELS[$2]}#{$3}<" }
    html = html.gsub(ATTRIBUTE_PATTERN) { %(#{$1}="#{ATTRIBUTES[$2]}") }
    html = html.gsub(/an archive of (\w+) (in this category|from this year|with this tag)/) do
      where = { "in this category" => "nesta categoria", "from this year" => "deste ano", "with this tag" => "com esta tag" }[$2]
      "arquivo de #{COLLECTIONS.fetch($1, $1)} #{where}"
    end
    SEARCH.each { |english, portuguese| html = html.gsub(english, portuguese) }

    html = html.gsub(%r{<p class="post-meta">\s*Created on .*?</p>}m) do |meta|
      meta.sub("Created on", "Criado em").sub("last updated on", "atualizado em").sub(/^(\s*)by /, '\1por ')
    end
    html = translate_publications(html)

    html = html.gsub("&copy; Copyright", "&copy;").gsub("Last updated:", "Última atualização:")
    html = html.gsub("If you found this useful, please cite this as:", "Se este conteúdo foi útil, cite-o assim:")
    html = html.gsub("Upcoming Events</h2>", "Próximos eventos</h2>").gsub(/&larr; Back\b/, "&larr; Voltar")
    html = html.gsub("Please enable JavaScript to view the", "Ative o JavaScript para ver os")
    html = html.gsub(/Please follow instructions at (.*?) and update your giscus configuration\./, 'Siga as instruções em \1 e atualize a configuração do giscus.')
    html = html.gsub("Missing required keys:", "Chaves obrigatórias ausentes:")
    html = html.gsub(/Cover of (<em>.*?<\/em>)( on the)?/) { "Capa de #{$1}#{$2 && " na"}" }
    html = html.gsub(/alt="([^"]*) cover"/, 'alt="Capa de \1"')
    html = html.sub("</body>") { "#{DISTILL_SCRIPT}</body>" } if distill
    html
  end

  def translate_publications(html)
    html = html.gsub(%r{<div class="author">.*?</div>}m) do |authors|
      # The same phrase is repeated in the click handler and must stay identical.
      authors.gsub(/click to view (\d+) more authors?/) { "clique para ver mais #{$1} #{$1 == "1" ? "autor" : "autores"}" }
             .gsub(/(\d+) more authors?/) { "mais #{$1} #{$1 == "1" ? "autor" : "autores"}" }
             .gsub(/\band(?=\s)/, "e")
    end
    html = html.gsub(%r{<div class="periodical">.*?</div>}m) do |line|
      line.gsub(/\b(#{ENGLISH_MONTHS.join("|")})[a-z]*\.? (?=\d{4}\b)/) { "#{SHORT_MONTHS[ENGLISH_MONTHS.index($1)]} " }.sub("<em>In ", "<em>Em ")
    end
    html.gsub(/(\d+) (Google Scholar|InspireHEP) citations/) { "#{$1} citações no #{$2 == "InspireHEP" ? $2 : "Google Acadêmico"}" }
  end
end

Liquid::Template.register_filter(PtBr::DateFilter)

Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  next unless item.output_ext == ".html" && item.output

  item.output = PtBr.translate(item.output, distill: item.data["layout"] == "distill")
end

Jekyll::Hooks.register :site, :post_write do |site|
  PtBr::SCRIPTS.each do |path, strings|
    file = site.in_dest_dir(path)
    next unless File.file?(file)

    source = File.read(file, encoding: "UTF-8")
    translated = strings.reduce(source) { |text, (english, portuguese)| text.gsub(english, portuguese) }
    File.write(file, translated) unless translated == source
  end
end
