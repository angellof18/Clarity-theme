#!/bin/sh
# Compila el tema Clarity (Enlightenment).
# Uso: ./build.sh [-d|-l|-b] [-f] [-logo NOMBRE] [-h]

# ---------------------------------------------------------------------------
# Valores por defecto (Dark y default_shelf)
# ---------------------------------------------------------------------------
BASE_NAME="Clarity-Dark"
VARIANT="dark"
SHELF_SOURCE="src/variants/shelf/default_shelf.edc"
FLOAT_SUFFIX=""
LOGO="default"

# Fondo animado de cada variante (background_<variante>.edc) y sus imagenes.
# Se copia a BG_TARGET, que es donde el tema espera el background.edc
# (el que define el grupo e/desktop/background). AJUSTA esa ruta si tu default.edc lo incluye desde otro sitio.
BG_TARGET="src/wallpaper.png"
BG_DIR="src/variants/wallpaper"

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
            SHELF_SOURCE="src/variants/shelf/float_shelf.edc"
            FLOAT_SUFFIX="-Float"
            ;;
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
BG_SOURCE="$BG_DIR/clarity_${VARIANT}.png"
OUTPUT="${BASE_NAME}${FLOAT_SUFFIX}.edj"

# ---------------------------------------------------------------------------
# Validaciones
# ---------------------------------------------------------------------------
[ -f "$COLOR_SOURCE" ] || error "No se encuentra el archivo de colores $COLOR_SOURCE"
[ -f "$SHELF_SOURCE" ] || error "No se encuentra el archivo de shelf $SHELF_SOURCE"
[ -f "$BG_SOURCE" ] || error "No se encuentra el fondo de pantalla $BG_SOURCE"

if [ -n "$LOGO" ]; then
    es_logo_valido "$LOGO" || error "logo desconocido '$LOGO' (opciones: $LOGOS_VALIDOS)"
    [ -f "$LOGOS_DIR/$LOGO.png" ] || error "No se encuentra $LOGOS_DIR/$LOGO.png"
fi

# ---------------------------------------------------------------------------
# Preparar archivos
# ---------------------------------------------------------------------------
cp "$COLOR_SOURCE" src/colorclasses.edc || error "no se pudo copiar $COLOR_SOURCE"

cp "$SHELF_SOURCE" src/edc/shelf.edc    || error "no se pudo copiar $SHELF_SOURCE"
echo "Usando shelf: $SHELF_SOURCE"

# Fondo de pantalla del tema: el fondo animado de la variante
cp "$BG_SOURCE" "$BG_TARGET" || error "no se pudo copiar $BG_SOURCE"
echo "Usando fondo de pantalla: $BG_SOURCE"

if [ -n "$LOGO" ]; then
    cp "$LOGOS_DIR/$LOGO.png" src/m_logo.png || error "no se pudo copiar el logo $LOGO"
    echo "Usando logo: $LOGOS_DIR/$LOGO.png"
fi

# ---------------------------------------------------------------------------
# Compilar el tema
# ---------------------------------------------------------------------------
# Las imagenes del fondo animado se buscan en su propia carpeta (edje_cc admite varios -id)
if edje_cc -id src -id src/ic/radio -id src/ic/check -id src/ic/slider -id "$BG_ANIM_DIR" -fd src -sd src src/default.edc -o "$OUTPUT"; then
    echo "¡Tema compilado con éxito: $OUTPUT!"
else
    error "fallo la compilacion de $OUTPUT"
fi
