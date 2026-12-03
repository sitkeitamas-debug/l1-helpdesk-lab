# L1 Helpdesk & Linux System Administration Lab

Gyakorlati rendszergazdai és L1 helpdesk labor környezet **Ubuntu 26.04.1 LTS** (`resolute`) alapokon, virtuális gépen kialakítva. A projekt célja az alapvető Linux adminisztrációs, jogosultságkezelési, naplóelemzési és Bash automatizálási feladatok bemutatása.

## Környezet

* Operációs rendszer: Ubuntu 26.04.1 LTS (`resolute`)
* Hálózati interfész / IP (`eth0`): `192.168.68.111/24`

## Elvégzett feladatok és bizonyítékok

### 1. Rendszerállapot és alap diagnosztika
Az operációs rendszer verziójának, a lemezterületnek (`df -h`), a memória- és swap-kihasználtságnak (`free -h`), valamint a hálózati címzésnek (`ip a`) az ellenőrzése.

![Rendszerállapot és alap diagnosztika](Rendszerallapot%20es%20alap%20diagnosztika.png)
![Rendszerállapot és alap diagnosztika 2](Rendszerallapot%20es%20alap%20diagnosztika%202..png)

### 2. Felhasználó-, csoport- és jogosultságkezelés
Tesztfelhasználó (`tesztuser`) létrehozása `adduser` segítségével, `helpdesk` csoport létrehozása és hozzárendelése `usermod -aG` paranccsal, valamint a `/srv/helpdesk-docs` közös könyvtár kialakítása `root:helpdesk` tulajdonjoggal és `2770` (`setgid`) jogosultsággal.

![Felhasználó hozzáadása](user%20hozzaadasa.png)
![Jogosultság és közös mappa beállítása](jogosultsag%20es%20kozos%20mappa%20beallitasa.png)

### 3. Naplózás és szolgáltatás-ellenőrzés
A `systemd-journald` szolgáltatás állapotának ellenőrzése `systemctl status` paranccsal, valamint az időrendi rendszernaplók vizsgálata `journalctl` segítségével (`sudo`, `chown`, `chmod`, `anacron` események).

![Naplózás](naplozas.png)
![Rendszernapló kronológiai sorrendben](rendszernaplo%20kronologiai%20sorrendben.png)

### 4. Bash automatizálás
Két gyakorlati Bash szkript elkészítése, futtathatóvá tétele (`chmod`) és tesztelése a `scripts/` könyvtárban:

* **`scripts/backup-check.sh`**: Ellenőrzi a célkönyvtár meglétét, és kilistázza a legfrissebb mentési fájlokat (tesztelve `/tmp/test-backups/mentes1.tar.gz` fájllal).
* **`scripts/szam-atlag.sh`**: Bekéri a szóközökkel elválasztott számokat, majd kiírja az összeget és az átlagot (tesztelve `10 20 30` bemenettel: összeg `60`, átlag `20`).

![backup-check.sh futtatása](backup-check.png)
![Számok bekérése, összeadása és átlagolása](szamok%20bekerese-osszeadasa-atlagolasa.png)

## Használat

```bash
chmod +x scripts/backup-check.sh scripts/szam-atlag.sh
./scripts/backup-check.sh /tmp/test-backups
./scripts/szam-atlag.sh
