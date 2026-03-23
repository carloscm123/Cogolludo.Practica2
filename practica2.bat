@echo off
title Practica 1.2: Gestion de permisos
:MENU
cls
echo ================================
echo   Practica 1.2: Gestion de permisos
echo ================================
echo 1. Mostrar permisos de lectura, escritura, modificacion y ejecucion de cada usuario de un archivo
echo 2. Mostrar los permisos para un archivo y usuario 
echo 3. Cambiar los permisos de lectura, escritura, modificacion o ejecucion de un archivo para un usuario
echo 4. Borrar los permisos de un archivo
echo 5. Mostrar el propietario de un archivo
echo 6. Cambiar el propietario de un archivo 
echo 7. Mostrar si la herencia esta activada para una carpeta o archivo
echo 8. Activar o desactivar la herencia para una carpeta o archivo
echo 9. Salir
echo ================================
set /p option=Seleccione una opcion (1-9):
if "%option%"=="1" call :MostrarPermisosdeLecturaEscrituraModificacionEjecucion
if "%option%"=="2" call :MostrarPermisosParaArchivoYUsuario 
if "%option%"=="3" call :CambiarPermisosdeArchivoParaUsuario
if "%option%"=="4" call :BorrarPermisosdeArchivo
if "%option%"=="5" call :MostrarPropietariodeArchivo
if "%option%"=="6" call :CambiarPropietariodeArchivo
if "%option%"=="7" call :MostrarHerenciaParaCarpetaoArchivo
if "%option%"=="8" call :ActivarDesactivarHerenciaParaCarpetaoArchivo
if "%option%"=="9" exit /b

call :MENU
exit /b

:MostrarPermisosdeLecturaEscrituraModificacionEjecucion
set /p filepath=Ingrese la ruta completa del archivo:
icacls "%filepath%"
pause
exit /b

:MostrarPermisosParaArchivoYUsuario
set /p filepath=Ingrese la ruta completa del archivo:
set /p username=Ingrese el nombre del usuario (formato: DOMINIO\Usuario):
icacls "%filepath%" | findstr /C:"%username%"
pause 
exit /b 

:CambiarPermisosdeArchivoParaUsuario
set /p filepath=Ingrese la ruta completa del archivo:
set /p username=Ingrese el nombre del usuario (formato: DOMINIO\Usuario):
set /p permissions=Ingrese los permisos a asignar (r=lectura, w=escritura, m=modificacion, x=ejecucion):
icacls "%filepath%" /grant "%username%":(%permissions%)
pause
exit /b

:BorrarPermisosdeArchivo
set /p filepath=Ingrese la ruta completa del archivo:
set /p username=Ingrese el nombre del usuario (formato: DOMINIO\Usuario):
icacls "%filepath%" /remove "%username%"
pause
exit /b

:MostrarPropietariodeArchivo
set /p filepath=Ingrese la ruta completa del archivo:
echo El propietario aparece en la columna de propietario en la salida siguiente:
dir /q "%filepath%"
pause
exit /b

:CambiarPropietariodeArchivo
set /p filepath=Ingrese la ruta completa del archivo:
set /p newowner=Ingrese el nuevo propietario (formato: DOMINIO\Usuario):
icacls "%filepath%" /setowner "%newowner%"
pause
exit /b

:MostrarHerenciaParaCarpetaoArchivo
set /p filepath=Ingrese la ruta completa del archivo o carpeta:
echo Revise la salida para identificar permisos heredados; estos pueden estar indicados por la palabra "Inherited" o por marcas de herencia, dependiendo del formato de salida de icacls.
icacls "%filepath%"
pause
exit /b

:ActivarDesactivarHerenciaParaCarpetaoArchivo
set /p filepath=Ingrese la ruta completa del archivo o carpeta:
set /p choice=Desea activar (A) o desactivar (D) la herencia? (A/D):
if /I "%choice%"=="A" (
    icacls "%filepath%" /inheritance:e
) else if /I "%choice%"=="D" (
    icacls "%filepath%" /inheritance:d
) else (
    echo Opcion invalida.
)
pause
exit /b

