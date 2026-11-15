#!/bin/bash
# Los 5 más pesados
# Muestra los 5 ficheros o carpetas que más ocupan dentro del HOME del usuario.

# Con du -sh calculamos el uso de disco s para mostrar el total y h para que sea legible. con "$HOME" indicamos que es el directorio home.
# el 2>/dev/null oculta los errores.
# Con srt -rh los ordenamos de mayor a menor y mostramos los primeros 5 con head.
du -sh "$HOME"/* 2>/dev/null | sort -rh | head -n 5
