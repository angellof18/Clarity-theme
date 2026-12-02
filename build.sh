#!/bin/sh
# Compila el tema Clarity (Enlightenment).
# Uso: ./build.sh [-d|-l|-b] [-r] [-logo NOMBRE] [-w] [-h]

# ---------------------------------------------------------------------------
# Valores por defecto (Dark y default_shelf)
# ---------------------------------------------------------------------------
BASE_NAME="Clarity-Dark"
VARIANT="dark"
SHELF_SOURCE="src/variants/shelf/default_shelf.edc"
ROUNDED_SUFFIX=""
LOGO="default"
COPY_WALLPAPERS=0

LOGOS_DIR="src/variants/logos"
LOGOS_VALIDOS="default debian fedora arch mageia freebsd ubuntu mint nixos opensuse"

# ---------------------------------------------------------------------------
# Funciones
# ---------------------------------------------------------------------------
uso() {
    cat <<USO
Uso: $0 [opciones]

Variante de color (por defecto: -d):
  -d, -dark          Clarity-Dark
  -l, -light         Clarity-Light
  -b, -black         Clarity-Black

Opciones:
  -f, -floating       Usa el shelf redondeado (agrega "-Rounded" al nombre)
  -logo NOMBRE       Logo del boton de inicio: $LOGOS_VALIDOS
                     (copia $LOGOS_DIR/NOMBRE.png a src/m_logo.png)
  -w, -wallpapers    Copia backgrounds/wallpaper-*.jpg a ~/.e/e/backgrounds
  -h, -help          Muestra esta ayuda

Ejemplo: $0 -b -r -logo debian
USO
}

error() {
    echo "Error: $1" >&2
    exit 1
}

es_logo_valido() {
    for l in $LOGOS_VALIDOS; do
        [ "$1" = "$l" ] && return 0
    done
    return 1
}

# ---------------------------------------------------------------------------
# Parsear argumentos
# ---------------------------------------------------------------------------
while [ $# -gt 0 ]; do
    case "$1" in
        -l|-light)      BASE_NAME="Clarity-Light"; VARIANT="light" ;;
        -d|-dark)       BASE_NAME="Clarity-Dark";  VARIANT="dark"  ;;
        -b|-black)      BASE_NAME="Clarity-Black"; VARIANT="black" ;;
        -f|-floating)
            SHELF_SOURCE="src/variants/shelf/rounded_shelf.edc"
            ROUNDED_SUFFIX="-Rounded"
            ;;
        -w|-wallpapers) COPY_WALLPAPERS=1 ;;
        -logo|--logo)
            [ -n "$2" ] || { uso; error "-logo necesita un nombre ($LOGOS_VALIDOS)"; }
            LOGO="$2"
            shift
            ;;
        -logo=*|--logo=*) LOGO="${1#*=}" ;;
        -h|-help|--help)  uso; exit 0 ;;
        *)                uso; error "opcion desconocida: $1" ;;
    esac
    shift
done

# ---------------------------------------------------------------------------
# Rutas derivadas
# ---------------------------------------------------------------------------
COLOR_SOURCE="src/variants/colorclasses/colorclasses_${VARIANT}.edc"
WALLPAPER="src/variants/wallpaper/wallpaper_${VARIANT}.png"
OUTPUT="${BASE_NAME}${ROUNDED_SUFFIX}.edj"

# ---------------------------------------------------------------------------
# Validaciones
# ---------------------------------------------------------------------------
[ -f "$COLOR_SOURCE" ] || error "No se encuentra el archivo de colores $COLOR_SOURCE"
[ -f "$WALLPAPER" ]    || error "No se encuentra el wallpaper $WALLPAPER"
[ -f "$SHELF_SOURCE" ] || error "No se encuentra el archivo de shelf $SHELF_SOURCE"

if [ -n "$LOGO" ]; then
    es_logo_valido "$LOGO" || error "logo desconocido '$LOGO' (opciones: $LOGOS_VALIDOS)"
    [ -f "$LOGOS_DIR/$LOGO.png" ] || error "No se encuentra $LOGOS_DIR/$LOGO.png"
fi

# ---------------------------------------------------------------------------
# Preparar archivos
# ---------------------------------------------------------------------------
cp "$COLOR_SOURCE" src/colorclasses.edc || error "no se pudo copiar $COLOR_SOURCE"
cp "$WALLPAPER" src/m_wallpaper.png     || error "no se pudo copiar $WALLPAPER"

cp "$SHELF_SOURCE" src/edc/shelf.edc    || error "no se pudo copiar $SHELF_SOURCE"
echo "Usando shelf: $SHELF_SOURCE"

if [ -n "$LOGO" ]; then
    cp "$LOGOS_DIR/$LOGO.png" src/m_logo.png || error "no se pudo copiar el logo $LOGO"
    echo "Usando logo: $LOGOS_DIR/$LOGO.png"
fi

if [ "$COPY_WALLPAPERS" -eq 1 ]; then
    mkdir -p "$HOME/.e/e/backgrounds"
    cp backgrounds/wallpaper-*.jpg "$HOME/.e/e/backgrounds" || error "no se pudieron copiar los wallpapers"
    echo "Wallpapers copiados en ~/.e/e/backgrounds"
fi

# ---------------------------------------------------------------------------
# Compilar el tema
# ---------------------------------------------------------------------------
if edje_cc -id src -fd src -sd src src/default.edc -o "$OUTPUT"; then
    echo "¡Tema compilado con éxito: $OUTPUT!"
else
    error "fallo la compilacion de $OUTPUT"
fi
