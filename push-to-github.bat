@echo off
chcp 65001 >nul
echo.
echo  Загрузка тренажёра ПТЭЭП на GitHub
echo  1) Создайте пустой репозиторий trainer-pm3-pteh (без README).
echo  2) Вставьте его ссылку ниже.
echo.
set /p URL=Ссылка на репозиторий: 
if "%URL%"=="" goto end
git remote remove origin 2>nul
git remote add origin %URL%
git push -u origin main
echo.
echo  Готово. Дальше: Settings -^> Pages -^> main / (root)
:end
pause
