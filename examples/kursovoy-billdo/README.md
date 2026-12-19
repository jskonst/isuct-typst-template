# Курсовой проект в шаблоне isuct-typst-template

Папку `kursovoy-billdo` нужно положить внутрь `examples/` клонированного репозитория `isuct-typst-template`:

```text
isuct-typst-template/
└── examples/
    └── kursovoy-billdo/
        ├── main.typ
        ├── numbering.typ
        ├── refs.bib
        ├── diagrams/
        │   └── local-contour.png
        └── chapters/
            ├── 01-vvedenie.typ
            ├── 02-teoriya.typ
            ├── 03-proektnaya-chast.typ
            ├── 04-zaklyuchenie.typ
            ├── app-a-kontur.typ
            ├── app-b-riski.typ
            ├── app-v-anketa.typ
            └── app-g-pamyatka.typ
```

## Сборка PDF

Из корня репозитория `isuct-typst-template`:

```sh
typst compile --root . examples/kursovoy-billdo/main.typ results/kursovoy-billdo.pdf
```

В VS Code с расширением Tinymist откройте корневую папку `isuct-typst-template`, затем откройте файл `examples/kursovoy-billdo/main.typ` и запустите предпросмотр.
