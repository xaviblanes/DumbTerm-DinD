# xaviblanes_☁_privat

Entorn lleuger de terminal web efímera amb **Docker-in-Docker (DinD)** aïllat, basat en **DumbTerm**. Ideal per a fer proves ràpides de contenidors des del navegador sense embrutar ni comprometre el sistema amfitrió.

---

## Característiques principals

* **Interfície web minimalista:** Accés directe a una terminal interactiva des del navegador mitjançant WebSockets.
* **Motor Docker aïllat (DinD):** Utilitza un dimoni `docker:dind` independent connectat per xarxa interna, sense compartir el sòcol Docker del servidor real.
* **Sessions 100 % efímeres:** L'emmagatzematge de Docker (`/var/lib/docker`) funciona en memòria RAM (`tmpfs`), de manera que tot desapareix en reiniciar el contenidor.
* **Protecció per PIN:** Accés protegit mitjançant codi numèric configurable.

---

## Requisits previs

* **Docker** i **Docker Compose** instal·lats al servidor o equip local.
* Port `3000` lliure (o el que configures a les variables d'entorn).

---

## Instruccions de desplegament

### 1. Clona el repositori
```bash
git clone https://github.com](https://github.com/xaviblanes/DumbTerm-DinD.git
cd DumbTerm-DinD
```

### 2. Revisa el nom del `Dockerfile` *(Important)*
Si l'arxiu del repositori es diu `dockerfile` en minúscules, canvia-li el nom a majúscula inicial perquè Docker Compose el detecte automàticament (o assegura't d'indicar-ho al `docker-compose.yml`):
```bash
mv dockerfile Dockerfile
```

### 3. Construeix i arranca l'entorn
Executa la comanda següent per a compilar la imatge amb el client CLI de Docker i alçar els contenidors en segon pla:
```bash
sudo docker compose up -d --build
```

### 4. Accedeix des del navegador
Obri el navegador i entra a:
```text
http://localhost:3000
```
*(Si l'has desplegat en un servidor remot, substitueix `localhost` per la IP del servidor).*

* **PIN per defecte:** `1234`

---

## Comandes útils de manteniment

* **Netejar la sessió (esborrar tots els contenidors i imatges creats dins de la terminal):**
  ```bash
  sudo docker compose restart
  ```

* **Aturar i eliminar l'entorn complet:**
  ```bash
  sudo docker compose down
  ```

---

## Personalització (Variables d'entorn)

Pots modificar els paràmetres principals editant el fitxer `docker-compose.yml` o creant un fitxer `.env` a la mateixa carpeta:

| Variable | Valor per defecte | Descripció |
| :--- | :--- | :--- |
| `DUMBTERM_PORT` | `3000` | Port web d'accés a la terminal. |
| `DUMBTERM_PIN` | `1234` | PIN d'accés (deixa'l buit per a desactivar-lo). |
| `DUMBTERM_SITE_TITLE` | `☁ xaviblanes_NP` | Títol que es mostra a la capçalera web. |
| `DUMBTERM_TZ` | `Europe/Madrid` | Zona horària del contenidor. |
