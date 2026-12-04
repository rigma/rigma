_default:
  @just --list

# Compile Typst formatted CV into a PDF document
[group('cv')]
compile name="Romain-Failla-CV" lang="fr" href="y":
  typst compile --open \
    --input lang={{ lang }} \
    --input href={{ href }} \
    cv.typ 'build/{{ name }}.pdf'

# Compile Typst formatted CV into a PDF document and watch for file change events
[group('cv')]
watch name="Romain-Failla-CV" lang="fr" href="y":
  typst watch --open \
    --input lang={{ lang }} \
    --input href={{ href }} \
    cv.typ 'build/{{ name }}.pdf'
