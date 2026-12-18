# Versionamento

- `main`: cada push gera uma GitHub Release `v1.0.<run>` com o APK release.
- `test-builds`: branch usada só para versões de teste. Cada push gera uma pré-release `test-<data>-<run>` com o APK de teste.

O workflow `.github/workflows/apk.yml` roda nas duas branches. Enquanto não houver `pubspec.yaml`, o build é ignorado sem falhar.
