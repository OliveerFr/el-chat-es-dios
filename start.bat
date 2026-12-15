@echo off
rem EL CHAT ES DIOS: servidor de Minecraft solo (Paper 1.21.11, Java 21). Puerto 25565 (oliveerf.sbs), RCON 25591 (solo para apps/mundo).
cd /d "%~dp0"
java -Xms2G -Xmx4G -XX:+UseG1GC -jar paper.jar --nogui
pause
