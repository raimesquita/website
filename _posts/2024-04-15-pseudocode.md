---
layout: post
title: um post com pseudocódigo
date: 2024-04-15 00:01:00
description: é assim que pseudocódigo incluído pode ficar
tags: formatação código
categories: exemplos
pseudocode: true
---

Este é um post de exemplo com pseudocódigo renderizado pelo [pseudocode](https://github.com/SaswatPadhi/pseudocode.js). O exemplo apresentado aqui é o mesmo da documentação do [pseudocode.js](https://saswat.padhi.me/pseudocode.js/), com apenas uma mudança simples, mas importante: sempre que você usaria `$`, deve usar `$$`. Observe também que a chave `pseudocode` no front matter está definida como `true` para ativar a renderização de pseudocódigo. Por exemplo, usando este código:

````markdown
```pseudocode
% Este algoritmo quicksort foi extraído do Capítulo 7 de Introduction to Algorithms (3ª edição)
\begin{algorithm}
\caption{Quicksort}
\begin{algorithmic}
\PROCEDURE{Quicksort}{$$A, p, r$$}
    \IF{$$p < r$$}
        \STATE $$q = $$ \CALL{Partition}{$$A, p, r$$}
        \STATE \CALL{Quicksort}{$$A, p, q - 1$$}
        \STATE \CALL{Quicksort}{$$A, q + 1, r$$}
    \ENDIF
\ENDPROCEDURE
\PROCEDURE{Partition}{$$A, p, r$$}
    \STATE $$x = A[r]$$
    \STATE $$i = p - 1$$
    \FOR{$$j = p$$ \TO $$r - 1$$}
        \IF{$$A[j] < x$$}
            \STATE $$i = i + 1$$
            \STATE trocar
            $$A[i]$$ com $$A[j]$$
        \ENDIF
        \STATE trocar $$A[i]$$ com $$A[r]$$
    \ENDFOR
\ENDPROCEDURE
\end{algorithmic}
\end{algorithm}
```
````

O que gera:

```pseudocode
% Este algoritmo quicksort foi extraído do Capítulo 7 de Introduction to Algorithms (3ª edição)
\begin{algorithm}
\caption{Quicksort}
\begin{algorithmic}
\PROCEDURE{Quicksort}{$$A, p, r$$}
    \IF{$$p < r$$}
        \STATE $$q = $$ \CALL{Partition}{$$A, p, r$$}
        \STATE \CALL{Quicksort}{$$A, p, q - 1$$}
        \STATE \CALL{Quicksort}{$$A, q + 1, r$$}
    \ENDIF
\ENDPROCEDURE
\PROCEDURE{Partition}{$$A, p, r$$}
    \STATE $$x = A[r]$$
    \STATE $$i = p - 1$$
    \FOR{$$j = p$$ \TO $$r - 1$$}
        \IF{$$A[j] < x$$}
            \STATE $$i = i + 1$$
            \STATE trocar
            $$A[i]$$ com $$A[j]$$
        \ENDIF
        \STATE trocar $$A[i]$$ com $$A[r]$$
    \ENDFOR
\ENDPROCEDURE
\end{algorithmic}
\end{algorithm}
```
