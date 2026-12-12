# Курсовые и диплом ИГХТУ на Typst

Репозиторий с моими работами, набранными в Typst по ГОСТ 7.32-2017: две курсовые, отчёт по НИР и выпускная работа. Плюс шаблон кафедры, по которому всё собрано.

## Где какая работа

| Работа | Папка | Готовый PDF |
|---|---|---|
| Курсовая — «Проектная деятельность» | [`examples/kursovoy/`](examples/kursovoy/) | [`results/kursovoy.pdf`](results/kursovoy.pdf) |
| Курсовой проект — «Психология и педагогика» | [`examples/kursovoy-billdo/`](examples/kursovoy-billdo/) | собирается локально |
| Отчёт по НИР (производственная практика) | [`examples/nir/`](examples/nir/) | [`results/nir.pdf`](results/nir.pdf) |
| Выпускная работа (ВКР) | [`examples/isit-diploma/`](examples/isit-diploma/) | [`results/example.pdf`](results/example.pdf) |

Каждая работа — отдельная папка со своим `main.typ`. Внутри них всё устроено одинаково: `main.typ` (данные титула и порядок глав) → `chapters/` (главы) → `refs.bib` (источники) → `numbering.typ` (нумерация и ссылки).

---

## 1. Курсовая: Проектная деятельность

**Путь:** `examples/kursovoy/`
**Тема:** «Разработка информационной системы первичного документооборота и контроля взаиморасчетов с контрагентами»
**Руководитель:** к.т.н., доц. Е.С. Константинов (каф. ИТиЦЭ)

Система «Билл-до»: архитектура, проектирование базы, реализация, тестирование.

```text
examples/kursovoy/
├── main.typ          титул, данные работы, подключение глав
├── chapters/
│   ├── 01-vvedenie.typ
│   ├── 02-proektirovanie.typ    архитектура, IPC, схема SQLite
│   ├── 03-realizaciya.typ       модули, генерация PDF/XLSX, лицензирование
│   ├── 04-testirovanie.typ      тесты, сборка, руководство пользователя
│   └── 05-zaklyuchenie.typ
├── images/           4 рисунка
├── refs.bib
└── numbering.typ
```

PDF: [`results/kursovoy.pdf`](results/kursovoy.pdf), постранично — [`results/pages/kursovoy-*.png`](results/pages/)

---

## 2. Курсовой проект: Психология и педагогика

**Путь:** `examples/kursovoy-billdo/`
**Тема:** «Архитектура offline-first как фактор психологической безопасности и цифрового доверия»
**Модуль:** «Обучение служением»
**Руководитель:** к.п.н., доц. М.Е. Торшинин (каф. философии)

Тот же продукт «Билл-до», но с психолого-педагогической стороны: техностресс, цифровое доверие, локус контроля. Четыре главы и четыре приложения.

```text
examples/kursovoy-billdo/
├── main.typ
├── chapters/
│   ├── 01-vvedenie.typ
│   ├── 02-teoriya.typ          психолого-педагогическая теория
│   ├── 03-proektnaya-chast.typ архитектура и психолого-педагогическая модель
│   ├── 04-zaklyuchenie.typ
│   ├── app-a-kontur.typ        приложение А — схема локального контура
│   ├── app-b-riski.typ         приложение Б — карта рисков
│   ├── app-v-anketa.typ        приложение В — анкета диагностики
│   └── app-g-pamyatka.typ      приложение Г — памятка
├── diagrams/
├── refs.bib
└── README.md                   отдельная инструкция по этой работе
```

PDF собирается локально: `typst compile --root . examples/kursovoy-billdo/main.typ results/kursovoy-billdo.pdf`

---

## 3. Отчёт по НИР (производственная практика)

**Путь:** `examples/nir/`
**Статус:** 8 семестр, направление 09.03.02 «Информационные системы и технологии»
**Титул:** собственный бланк отчёта (не кафедренский курсовой) — лежит прямо в `main.typ`

Тот же проект «Билл-до», но как отчёт о проделанной работе: проектирование → реализация → испытания.

```text
examples/nir/
├── main.typ          титул отчёта по НИР + порядок глав
├── chapters/
│   ├── 01-vvedenie.typ
│   ├── 02-proektirovanie.typ
│   ├── 03-realizaciya.typ
│   ├── 04-testirovanie.typ
│   └── 05-zaklyuchenie.typ
├── images/
├── refs.bib
└── numbering.typ
```

PDF: [`results/nir.pdf`](results/nir.pdf), постранично — [`results/pages/nir-*.png`](results/pages/)

---

## 4. Выпускная работа (ВКР)

**Путь:** `examples/isit-diploma/`
**Тема:** «Разработка информационной системы первичного документооборота и контроля взаиморасчетов с контрагентами»

Это в первую очередь **учебный пример набора**, а не сам текст диплома. Титульный лист и бланк «Задание» выверены по Word-оригиналам из `reference/` (там два разных студента — как в исходных файлах Word), а главы после бланков — пошаговая инструкция, как набирать в Typst: таблицы, рисунки, формулы, сноски, схемы (Fletcher, CeTZ, Graphviz, Mermaid) и типичные ошибки.

```text
examples/isit-diploma/
├── main.typ              данные титула и задания, порядок глав
├── isit-diploma.typ      бланки ИГХТУ (титул + задание)
├── chapters/
│   ├── 01-vvedenie.typ
│   ├── 02-blanki-i-tekst.typ   заполнение полей, абзац, списки
│   ├── 03-obekty.typ           таблицы, рисунки, формулы
│   ├── 04-istochniki.typ       сноски и список источников
│   ├── 05-shemy.typ            схемы Fletcher / CeTZ / Graphviz / Mermaid
│   ├── 06-oshibki.typ          типичные ошибки
│   └── 07-zaklyuchenie.typ
├── diagrams/             sequence.mmd и готовый sequence.svg
├── endnotes.typ          концевые сноски
├── refs.bib
└── numbering.typ
```

PDF: [`results/example.pdf`](results/example.pdf), постранично — [`results/pages/page-*.png`](results/pages/)

---