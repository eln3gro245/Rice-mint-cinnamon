#!/usr/bin/env bash

# Definimos 3 variable que no serviran luego

# La separacion entre ventanas y otros coliciones
gap=6
# Para calcular la distancia entre el panel de arriba con el de la ventana
top_offset=14
# Para calcular lo mismo pero abajo
bottom_offset=0

# Primeros lo que tenemos que hacer es obtener la resolución
# Usamos $() para guardar la información de xrandr dentro de una variable para efectos del script
reso=$(xrandr | grep '\*' | awk '{print $1}' | head -n 1)
reso=${reso%%_*}
# Estructura usamos el xrandr para la resolucion el grep para ver los monitores activos awk para imprimir la primera columna y el head para dejar solo una fila que la guarda la variable

# Ahora lo que haremos es tomar solo el datos que nos sirve de la resolocion de ancho o alto dependiendo del caso
screen_W=${reso%x*}
screen_H=${reso#*x} # Para eliminar antes de la x
screen_H=${screen_H%%_*} # Para eliminar despues del _
# Obtenemos solo lo que vamos a usar

# Definimos el area util es decir ver si no cosas que choquen con la ventanas
usable_W=$((screen_W - gap * 2))
usable_H=$((screen_H - top_offset - bottom_offset - gap * 2)) # Ahora estamos tomando en cuenta mi caso con el panel arriba por eso casi todas las variables antes difinidas

# Ahora lo que hacemos es buscar el ID de la ventana
ID_window=$(xdotool getactivewindow)

# Definimos la variable que sirva de coinsidencia para el case
ID_hexa=$(printf '0x%08x' "$ID_window") # Esto lo hacemos para que no haya ningun problema con el siguiente paso
wmctrl -i -r "$ID_hexa" -b remove,maximized_vert,maximized_horz # Sirva para quitar el estado maximizado de una ventana si no lo tiene lo ignora

# Usamos case para definir los diferentes estados de una ventana
case "$1" in
    left) # Dependiendo de la coincidencia de los casos podemos entrar a diferentes estados
        X=$gap
        Y=$((top_offset + gap))
        H=$usable_H
        W=$(((usable_W - gap) / 2))
        ;;
    right)
        H=$usable_H
        W=$(((usable_W - gap) / 2))
        Y=$((top_offset + gap))
        X=$((gap + W + gap))
        ;;
    center)
        W=$((usable_W - 120 * 2))
        H=$((usable_H - 80 * 2))
        Y=$((top_offset + gap + (usable_H - H) / 2))
        X=$((gap + (usable_W - W) / 2))
        ;;
    full)
        X=$gap
        Y=$((top_offset + gap))
        H=$usable_H
        W=$usable_W
        ;;
    *)
        echo "Opciones: $0 {left|right|full}"
        exit 1
        ;;
    esac

echo "ID=$ID_window HEX=$ID_hexa -> X=$X Y=$Y W=$W H=$H"
sleep 0.2
xdotool windowmove "$ID_window" "$X" "$Y" windowsize "$ID_window" "$W" "$H"
