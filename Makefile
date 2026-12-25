# Kempelen Chess (Pony Canyon, MSX2) - desensamblado
#
# El orden: trazar el flujo -> generar el listado -> comprobar que vuelve a dar la ROM byte a byte ->
# las comprobaciones que el reensamblado NO cubre.
#
# MegaROM ASCII de 16 KB, 128 KB, 8 bancos. Cada banco es un modulo (b00..b07) con el org de la ventana en la que corre
# o se lee (tools/cartucho.py), su trazado, sus notas y su listado.
#
# La ROM no se distribuye. Hace falta en la raiz como kempelen.rom, y `make comprueba` verifica el sha256.

export PYTHONUTF8 := 1
ROM      := kempelen.rom
SHA      := 581e06a111c6e9d565573074897482905a8863b454ae717cd8bbc554b56c34d1
SRC      := src
WORK     := work
TITULO   := Kempelen Chess - Pony Canyon - MSX2 - MegaROM de 128 KB (ASCII 16 KB)
BANCOS   := b00 b01 b02 b03 b04 b05 b06 b07
MODULOS  := $(BANCOS)

all: listado verify sanity test

$(ROM):
	@echo "=================================================================="
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo ""
	@echo " Es Kempelen Chess (Pony Canyon) para MSX2,"
	@echo " 131072 bytes exactos. Ponlo aqui con ese nombre. Para comprobar"
	@echo " que es el mismo:"
	@echo "     sha256sum $(ROM)"
	@echo "     $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/b00.bin: $(ROM)
	@mkdir -p $(WORK)
	python3 tools/cartucho.py parte $(ROM) $(WORK)

# El trazado de todos los modulos (y las llamadas que cruzan el mapper).
trace: $(WORK)/b00.bin
	python3 tools/bancos.py

listado: trace
	@python3 tools/anota.py --escribe > $(WORK)/anota.log
	@for m in $(MODULOS); do \
	  python3 tools/mkasm.py $(WORK)/$$m.bin `python3 tools/cartucho.py org $$m` \
	        $(WORK)/$$m.trace.json $(SRC)/$$m.notes $(WORK)/msx.sym $(SRC)/kempelen_$$m.asm \
	        "$(TITULO) - `python3 tools/cartucho.py titulo $$m`" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada banco reensambla a sus 16384 bytes, los ocho dan el
# fichero entero.
verify: $(WORK)/b00.bin
	@for m in $(MODULOS); do \
	  sh tools/verify_build.sh $(SRC)/kempelen_$$m.asm $(WORK)/$$m.bin \
	     `python3 tools/cartucho.py org $$m` $(WORK)/$$m.out.bin || exit 1; \
	done
	@cat $(foreach b,$(BANCOS),$(WORK)/$(b).out.bin) > $(WORK)/reensamblada.rom
	@echo "$(SHA)  $(WORK)/reensamblada.rom" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado se haya quedado viejo frente a lo declarado
# (src/<modulo>.entries, tools/cartucho.py), que una nota no caiga en su sitio y que quede algun byte sin explicar.
sanity: $(WORK)/b00.bin
	@python3 tools/bancos.py > $(WORK)/bancos.txt
	@cat $(WORK)/bancos.txt
	@python3 tools/mano.py
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py > $(WORK)/presupuesto.txt; r=$$?; tail -1 $(WORK)/presupuesto.txt; exit $$r

densidad:
	@for m in b00 b07; do echo "-- $$m"; python3 tools/densidad.py $(SRC)/kempelen_$$m.asm | tail -2; done

# Las pruebas rapidas (listado) y las lentas (el cartucho ejecutado; piden gcc, PIL, numpy y la BIOS de un MSX2).
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

.PHONY: all comprueba trace listado verify sanity densidad test clean

clean:
	rm -f $(WORK)/*.trace.json $(WORK)/*.blocks $(WORK)/*.out.bin $(WORK)/reensamblada.rom

# La web: docs/ con Jekyll.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
