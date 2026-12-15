#import "../../src/export.typ": gost
#import "numbering.typ": gost-numbering

// Титульный лист по образцу отчёта по НИР кафедры ИТ и ЦЭ
#let custom-nir-title(..args) = {
  set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
  block(width: 100%, height: 100%)[
    #align(center)[
      Министерство науки и высшего образования Российской Федерации \
      ФГБОУ ВО «Ивановский государственный химико-технологический университет»

      #v(1.4em)
      Кафедра информационных технологий и цифровой экономики
    ]

    #v(3.5em)

    #align(center)[
      *ОТЧЕТ по НИР* \
      *7 семестр*
    ]

    #v(3.5em)

    #align(left)[
      студента *Вераксо Марка Владимировича*

      #v(1em)
      Направление *09.03.02 Информационные системы и технологии*

      #v(0.8em)
      Профиль *Информационные системы и технологии*

      #v(0.8em)
      Группа *4/147*

      #v(1.8em)
      Тема научно-исследовательской работы:

      #v(0.4em)
      *Разработка информационной системы первичного документооборота и контроля взаиморасчетов с контрагентами.*

      #v(2.5em)
      #grid(
        columns: (auto, 5.2cm, 1fr),
        column-gutter: 0.6em,
        align: bottom,
        [Руководитель],
        pad(bottom: 2pt, line(length: 100%, stroke: 0.5pt)),
        [Куленцан А. Л.],
      )

      #v(1.8em)
      #grid(
        columns: (auto, 4.5cm),
        column-gutter: 0.4em,
        align: bottom,
        [Оценка работы],
        pad(bottom: 2pt, line(length: 100%, stroke: 0.5pt)),
      )
    ]

    #v(1fr)
  ]
}

#show: gost.with(
  title-template: custom-nir-title,
  city: "Иваново,",
  year: "2026 г.",
)

#show: gost-numbering

// Календарный план-график проведения НИР (по образцу кафедры)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #show table.cell: set par(first-line-indent: 0pt, justify: false, leading: 0.55em)

  #align(center)[#text(size: 14pt)[*Календарный план-график проведения НИР*]]
  #v(0.8em)

  #set text(size: 12pt)
  #table(
    columns: (1.3cm, 1fr, 4.5cm, 3.8cm),
    inset: (x: 6pt, y: 5pt),
    stroke: 0.5pt,
    align: (x, y) => {
      if y == 0 { center + horizon }
      else if x == 0 { center + horizon }
      else if x == 3 { center + horizon }
      else { left + horizon }
    },
    table.header(
      [№ \ п/п],
      [Наименование этапов],
      [Срок выполнения этапов],
      [Текущий контроль \ успеваемости],
    ),
    [1], [Анализ предметной области и нормативных требований (402-ФЗ, ГОСТ Р 56042-2014)], [20.09.2026], [],
    [2], [Проектирование локальной архитектуры Offline-First и схемы БД SQLite], [15.10.2026], [],
    [3], [Реализация клиентского интерфейса, расчетного ядра НДС и генераторов OpenXML / PDF], [15.11.2026], [],
    [4], [Разработка подсистемы офлайн-лицензирования (Ed25519, HWID) и резервного копирования], [01.12.2026], [],
    [5], [Автоматизированное и функциональное тестирование, сборка дистрибутива], [10.12.2026], [],
    [6], [Оформление отчета по научно-исследовательской работе], [25.12.2026], [],
  )

  #v(1.8em)
  #set text(size: 13pt)
  #grid(
    columns: (auto, 4.2cm, auto, 4.6cm, auto),
    column-gutter: 4pt,
    row-gutter: 2pt,
    align: (left + bottom, center + bottom, center + bottom, center + bottom, center + bottom),
    [Руководитель НИР],
    line(length: 100%, stroke: 0.5pt),
    [\/],
    box(width: 100%, stroke: (bottom: 0.5pt), inset: (bottom: 2pt))[Куленцан А. Л.],
    [\/],
    [],
    text(size: 10pt, style: "italic")[подпись],
    [],
    text(size: 10pt, style: "italic")[И. О. Фамилия],
    [],
  )

  #v(1.8em)
  #grid(
    columns: (auto, 4.2cm, auto, 5.4cm, auto),
    column-gutter: 4pt,
    row-gutter: 2pt,
    align: (left + bottom, center + bottom, center + bottom, center + bottom, center + bottom),
    [Ознакомлен],
    line(length: 100%, stroke: 0.5pt),
    [\/],
    box(width: 100%, stroke: (bottom: 0.5pt), inset: (bottom: 2pt))[Вераксо М. В.],
    [\/],
    [],
    text(size: 10pt, style: "italic")[подпись],
    [],
    text(size: 10pt, style: "italic")[И. О. Фамилия (обучающегося)],
    [],
  )

  #v(1.2em)
  #align(right)[
    «#box(width: 0.9cm, stroke: (bottom: 0.5pt))» #box(width: 1.4cm, stroke: (bottom: 0.5pt)) 2026 г.
  ]
]

#pagebreak()

#outline()

#include "chapters/01-vvedenie.typ"
#include "chapters/02-proektirovanie.typ"
#include "chapters/03-realizaciya.typ"
#include "chapters/04-testirovanie.typ"
#include "chapters/05-zaklyuchenie.typ"

#bibliography("refs.bib", title: "Список использованных источников")