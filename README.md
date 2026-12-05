# L1 Support Triage Kit

Praktikus, gyorsan használható segédanyagok és diagnosztikai scriptek **L1 Helpdesk / IT Support** feladatokhoz: kliensoldali hálózatellenőrzés, fiók-/jogosultság-diagnosztika és strukturált hibajegy-előkészítés.

## Tartalom
- `scripts/net-check.ps1` – Gyors hálózati állapotellenőrzés (IP, átjáró, DNS, alap elérhetőség) hibajegyhez csatolható kimenettel.
- `scripts/ad-user-check.ps1` – Felhasználói fiók ellenőrzése (aktív/letiltott/zárolt állapot, csoporttagságok) L1-es jogosultsági/belépési hibáknál.
- `docs/l1-triage-checklist.md` – Rövid hibaelhárítási és eszkalációs útmutató.

## L1-es szemlélet
- **Gyors adatgyűjtés:** a legfontosabb tények (IP/DNS, fiókstátusz, pontos hibaüzenet) egy helyen, találgatás helyett.
- **Tiszta dokumentálás:** másolható kimenet a ticketing rendszerbe.
- **Egyértelmű eszkaláció:** ami helyben nem orvosolható vagy jogosultsági/rendszerszintű beavatkozást igényel, rendszerezett adatokkal kerül tovább.
