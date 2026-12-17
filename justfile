# the first recipe is the default, so `just bybit` opens a shell
shell:
    pixi shell

test *args:
    pixi run test {{args}}

# upgrade one package in uv.lock and pixi.lock, bypassing cached PyPI metadata
# (pixi has no per-package refresh, so its whole PyPI cache is cleaned to see a new release)
lock package:
    uv lock --refresh-package {{package}} --upgrade-package {{package}}
    pixi clean cache --pypi -y
    pixi update {{package}}
