#import "../../src/export.typ": appendix-heading, appendixes, gost, kursovoy-title
#show: gost.with(
  title-template: kursovoy-title,
  department: "информационных технологий и цифровой экономики",
  work-type: "КУРСОВОЙ ПРОЕКТ",
  discipline: "Психология и педагогика (модуль «Обучение служением»)",
  topic: "«Архитектура offline-first как фактор психологической безопасности и цифрового доверия»",
  student: "М.В. Вераксо",
  course-group: "4/147",
  supervisor: (
    position: "к.п.н., доцент каф. философии",
    name: "М.Е. Торшинин",
  ),
  city: "Иваново,",
  year: "2026 г.",
)

#import "numbering.typ": gost-numbering, start-appendix
#show: gost-numbering
#show table: set text(size: 12pt)
#show table: set par(leading: 0.5em, justify: false, first-line-indent: 0pt)
#show figure.where(kind: table): set block(breakable: false)

#outline()

#include "chapters/01-vvedenie.typ"
#include "chapters/02-teoriya.typ"
#include "chapters/03-proektnaya-chast.typ"
#include "chapters/04-zaklyuchenie.typ"

#show bibliography: it => {
  show "Сс.": "С."
  it
}
#bibliography("refs.bib")

#show: appendixes

#appendix-heading("справочное")[Схема локального контура и пользовательский сценарий ИС «Билл-до»]
#start-appendix("А")
#include "chapters/app-a-kontur.typ"

#appendix-heading("справочное")[Карта рисков облачной и автономной моделей и меры профилактики]
#start-appendix("Б")
#include "chapters/app-b-riski.typ"

#appendix-heading("справочное")[Анкета экспресс-диагностики цифровой тревожности и субъективного контроля]
#start-appendix("В")
#include "chapters/app-v-anketa.typ"

#appendix-heading("справочное")[Памятка для студентов по безопасному ведению локального документооборота]
#start-appendix("Г")
#include "chapters/app-g-pamyatka.typ"
