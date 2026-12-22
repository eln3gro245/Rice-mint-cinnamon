#!/usr/bin/env bash

# Definimos 3 variable que no serviran luego

# La separacion entre ventanas y otros coliciones
gap=12
# Para calcular la distancia entre el panel de arriba con el de la ventana
top_offset=36
# Para calcular lo mismo pero abajo
bottom_offset=0

# Primeros lo que tenemos que hacer es obtener la resolución
# Usamos $() para guardar la información de xrandr dentro de una variable para efectos del script
reso=$(xrandr | grep '\*' | awk '{print $1}' | head -n 1)
reso=${reso%%_*} # Aqui lo que hacemos en que separamos lo que pueda contener aparte de la resolucion
# Estructura usamos el xrandr para la resolucion el grep para ver los monitores activos awk para imprimir la primera columna y el head para deja solo una fila que la guarda la variable

# Ahora lo que haremos es tomar solo el datos que nos sirve de la resolocion de ancho o alto dependiendo del caso
screen_W=${reso%*x}
screen_H=${reso#x*}
# Obtenemos solo lo que vamos a usar

# Calculamos una mitad por ahora solo de prueba para ajustar valores de las variables de arriba (left)
usable_W=$((screen_W - gap * 2))
usable_H=$((screen_H - top_offset - bottom_offset - gap * 2))
half_W=$(((usable_W - gap) / 2))
X=$gap
Y=$((top_offset + gap))

echo "X=$X Y=$Y W=$half_W H=$usable_H"
