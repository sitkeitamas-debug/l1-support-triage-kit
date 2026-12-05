# L1 Triage Checklist

## 1. Adatgyűjtés a felhasználótól (első 2 perc)
- Pontos hibaüzenet vagy hibakód (szövegesen vagy képernyőképpel).
- Mikor kezdődött, és mi változott előtte (frissítés, jelszócsere, új hely/hálózat, VPN).
- Érint-e mást is ugyanazon a részlegen vagy telephelyen.

## 2. Gyors L1 ellenőrzések
- **Fiók / belépés:** aktív-e a fiók, zárolva van-e (`LockedOut`), lejárt-e a jelszó, szükséges-e csoporttagság.
- **Hálózat / elérés:** van-e érvényes IP/átjáró/DNS (`net-check.ps1`), működik-e a belső névfeloldás, elérhető-e a célpont/megosztás.
- **Kliens / alkalmazás:** újraindítás, gyorsítótár/munkamenet ellenőrzés, alapvető jogosultságok.

## 3. Dokumentálás és eszkaláció
- Jegyzőkönyvezem a hibajegyben: mi volt a tünet, mit teszteltem, mi lett az eredmény.
- Ha jogosultsági, szerver-, tűzfal-, hálózati gerinc- vagy rendszerszintű beavatkozás kell, a már összegyűjtött adatokkal eszkalálom tovább.
