# TeamsWeb (background keepalive + local notifications)

**Uso personal:** abre Teams web en modo escritorio, fuerza user-agent de Safari macOS y mantiene el WebView activo en segundo plano reproduciendo audio silencioso (para que lleguen notificaciones locales).

## Cómo compilar sin Mac
1) Sube este repo tal cual (archivos sueltos) a GitHub.
2) Ve a **Actions** y ejecuta **Build-IPA-unsigned**.
3) Descarga el artifact `TeamsWeb-unsigned.ipa` e instálalo con **AltStore** o **Sideloadly** (re-firma con tu Apple ID).

## Notas
- El “push” aquí son **notificaciones locales**: se disparan cuando la página intenta `new Notification(...)` o cuando cambia el `<title>` con contador. Con la app **en background** esto funciona gracias al **audio silencioso** (más consumo de batería). Con la app **cerrada** del todo, iOS la detiene.
- En *Ajustes → TeamsWeb* habilita **Notificaciones** y **Cámara/Micrófono** si vas a usar llamadas.
