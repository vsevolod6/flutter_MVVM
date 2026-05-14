# KT9 Flutter Web

Пример приложения для задания: Flutter Web с чистой архитектурой и MVVM на Elementary.

## Что реализовано

- `domain`: сущность `TaskItem`, контракт `TaskRepository`, use case-ы.
- `data`: in-memory data source и реализация репозитория.
- `presentation`: экран задач, `WidgetModel`, `Model`, view-state и виджеты.
- `packages/elementary`: локальный минимальный пакет Elementary API для offline-сборки.

## Команды

```powershell
flutter pub get --offline
flutter test
flutter build web --no-wasm-dry-run --no-tree-shake-icons -o C:\Temp\kt9_web
python -m http.server 8080 --bind 127.0.0.1 --directory C:\Temp\kt9_web
```

Приложение хранит задачи в памяти, поэтому данные сбрасываются после перезапуска.
