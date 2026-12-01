<?xml version="1.0" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:key name="kDistinctCondActions" match="action"
use="generate-id(preceding-sibling::condition[1])"/>

<xsl:output method="xml" omit-xml-declaration="yes" encoding="utf-8"/>

<xsl:param name="UI_lang"/>

<xsl:variable name="newline">
<xsl:text>&#13;</xsl:text>
</xsl:variable>


<!--4r-->



<xsl:template name="getSname">
	<xsl:param name="sct"/>
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">VOORWOORD</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Voorzorgsmaatregelen</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Algemene informatie</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Ophanging</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Aandrijflijn/As</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Remmen</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Versnellingsbak / Transaxle</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Stuurinrichting</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Inzittendenbeveiliging</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Carrosserie, Cabine en Toebehoren</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Regelsystemen</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Frame en Frametoebehoren</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Voorzorgsmaatregelen</xsl:when>
				<xsl:otherwise>FOUT! Onbekende SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">AVANT-PROPOS</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Précautions</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informations générales</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Moteur</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Suspension</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Transmission / Essieu</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Freins</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Boîte de vitesses / Boîte-pont</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Direction</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Système de retenue</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Carrosserie, Cabine et Accessoires</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Systèmes de commande</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Châssis et Accessoires</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Précautions</xsl:when>
				<xsl:otherwise>ERREUR! SCT inconnu</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">VORWORT</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Vorsichtsmaßnahmen</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Allgemeines</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Radaufhängung</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Kraftübertragung / Achse</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Bremsen</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Getriebe / Schaltgetriebe</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Lenkung</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Rückhaltesystem</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karosserie, Innenraumelektrik und Zubehör</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Steuersysteme</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Rahmen und Rahmenzubehör</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Vorsichtsmaßnahmen</xsl:when>
				<xsl:otherwise>FEHLER! Unbekannter SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">ΠΡΟΛΟΓΟΣ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; ΠΡΟΦΥΛΑΞΕΙΣ</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Γενικές Πληροφορίες</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Κινητήρας</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Σύστημα Ανάρτησης</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Μετάδοση Κίνησης / Άξονας</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Σύστημα Πέδησης</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Κιβώτιο ταχυτήτων / Μετάδοση κίνησης</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Σύστημα Διεύθυνσης</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Σύστημα Θέρμανσης Εξαερισμού Κλιματισμού (HVAC)</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Σύστημα Συγκράτησης</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Αμάξωμα, Καμπίνα και Αξεσουάρ</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Συστήματα Ελέγχου</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Πλαίσιο και Αξεσουάρ Πλαισίου</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; ΠΡΟΦΥΛΑΞΕΙΣ</xsl:when>
				<xsl:otherwise>ΣΦΑΛΜΑ! ΑΓΝΩΣΤΟ SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREDGOVOR</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Mjere opreza</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Opće informacije</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Ovjes</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Pogonsko vratilo / osovina</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Kočnice</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Mjenjač / mjenjač smješten na stražnjoj osovini (eng. &#8220;transaxle&#8221;)</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Upravljanje</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Zaštita</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karoserija, kabina i dodaci</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Kontrolni sustavi</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Okvir i dodaci za okvir</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; MJERE OPREZA</xsl:when>
				<xsl:otherwise>GREŠKA! Nepoznat SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">ELŐSZÓ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Óvintézkedések</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Általános információk</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Felfüggesztés</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Erőátvitel / tengely</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Fékek</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Váltómű / sebességváltó</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Kormányzás</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Visszatartó rendszer</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karosszéria, utastér és kiegészítők</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Vezérlőrendszer</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Vázszerkezet és vázszerkezet-kiegészítők</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Óvintézkedések</xsl:when>
				<xsl:otherwise>HIBA! Ismeretlen SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">KATA PENGANTAR</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; PENCEGAHAN</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informasi Umum</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Mesin</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Suspensi</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Driveline / Axle</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Rem</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Transmisi / Transaxle</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Kemudi</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Pengaman</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Bodi, Kabin dan Aksesoris</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Sistim Kontrol</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Frame dan Aksesoris Frame</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; PENCEGAHAN</xsl:when>
				<xsl:otherwise>ERROR! SCT tidak dikenal</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREMESSA</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Norme di sicurezza</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informazioni generali</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motore</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Sospensioni</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Organi di trasmissione / assali</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Freni</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Cambio / transaxle</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Sterzo</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Gruppo HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Sistemi di ritenuta</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Scocca, abitacolo e accessori</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Sistemi di comando</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Telaio e relativi accessori</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Precauzioni</xsl:when>
				<xsl:otherwise>ERRORE! SCT sconosciuto</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">はじめに</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; 注意事項</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; 概要</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; エンジン</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; サスペンション</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; ドライブライン/アクスル</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; ブレーキ</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; トランスミッション/トランスアクスル</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; ステアリング</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; ヒータ＆エアコン／ベンチレーション</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; ＳＲＳエアバッグ＆シートベルト</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; ボデー＆エレクトリカル</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; コントロールシステム</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; ボデーフレーム</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; 注意</xsl:when>
				<xsl:otherwise>ERROR! Unknown SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">WPROWADZENIE</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; UWAGI I OSTRZEŻENIA</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informacje ogólne</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Silnik</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Zawieszenie</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Układ przeniesienia napędu</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Hamulce</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Skrzynia biegów</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Układ kierowniczy</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Ogrzewanie, wentylacja i klimatyzacja</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Elementy bezpieczeństwa biernego</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Nadwozie, kabina i elementy wyposażenia</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Elektroniczne układy sterujące</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Rama nośna i osprzęt</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; UWAGI I OSTRZEŻENIA</xsl:when>
				<xsl:otherwise>BŁĄD! Nieznany rodzaj kategorii serwisowej.</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">ВВЕДЕНИЕ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; МЕРЫ ПРЕДОСТОРОЖНОСТИ</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Общие сведения</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Двигатель</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Подвеска</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Трансмиссия / оси</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Тормозная система</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Трансмиссия / КПП</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Рулевое управление</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Системой отопления, вентиляции и кондиционирования воздуха (HVAC)</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Система пассивной безопасности</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Кузов, кабина и дополнительное оборудование</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Системы управления</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Рама и дополнительное оборудование рамы</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; МЕРЫ ПРЕДОСТОРОЖНОСТИ</xsl:when>
				<xsl:otherwise>ОШИБКА! Неизвестный SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREDHOVOR</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Bezpečnostné opatrenia</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Všeobecné informácie</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Zavesenie</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Hnacia sústava / Náprava</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Brzdy</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Prevodovka / Prevodovka s rozvodovkou</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Riadenie</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Kúrenie, Ventilácia, Klimatizácia</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Zábrana</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karoséria, Kabína a Príslušenstvo</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Riadiace systémy</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Rám a Príslušenstvo</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Upozornenia</xsl:when>
				<xsl:otherwise>CHYBA! Neznáme SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREFACIO</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Medidas de precaución</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Información general</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Suspensión</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Línea de conducción / Eje</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Frenos</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Transmisión / Transeje</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Dirección</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Sujeción</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Carrocería, Cabina y Accesorios</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Sistemas de control</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Bastidor y Accesorios del bastidor</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Medidas de precaución</xsl:when>
				<xsl:otherwise>ERROR! SCT desconocido</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">คำนำ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; ข้อควรระวัง</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; ข้อมูลทั่วไป</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; เครื่องยนต์</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; ระบบรองรับน้ำหนัก</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; การส่งกำลัง / เพลา</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; เบรก</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; เกียร์ / เกียร์ขับล้อหน้า</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; พวงมาลัย</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; ความปลอดภัยเสริม</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; ตัวถัง, แค๊ป และอุปกรณ์เสริม</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; ระบบควบคุม</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; เฟรมและอุปกรณ์เสริมเฟรม</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; ข้อควรระวัง</xsl:when>
				<xsl:otherwise>ความผิดพลาด! SCT ไม่รู้จัก</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:otherwise>
			<xsl:choose>
				<xsl:when test="$sct='aa'">FOREWORD</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Precautions</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; GENERAL INFORMATION</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; ENGINE</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; SUSPENSION</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; DRIVELINE / AXLE</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; BRAKES</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; TRANSMISSION / TRANSAXLE</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; STEERING</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; RESTRAINT</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; BODY, CAB AND ACCESSORIES</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; CONTROL SYSTEMS</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; FRAME AND FRAME ACCESSORIES</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; PRECAUTIONS</xsl:when>
				<xsl:otherwise>ERROR! Unknown SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getSnameTooltip">
	<xsl:param name="sct"/>
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">VOORWOORD</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Voorzorgsmaatregelen</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Algemene informatie</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Ophanging</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Aandrijflijn/As</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Remmen</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Versnellingsbak / Transaxle</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Stuurinrichting</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Inzittendenbeveiliging</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Carrosserie, Cabine en Toebehoren</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Regelsystemen</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Frame en Frametoebehoren</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Voorzorgsmaatregelen</xsl:when>
				<xsl:otherwise>FOUT! Onbekende SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">AVANT-PROPOS</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Précautions</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informations générales</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Moteur</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Suspension</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Transmission / Essieu</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Freins</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Boîte de vitesses / Boîte-pont</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Direction</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Système de retenue</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Carrosserie, Cabine et Accessoires</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Systèmes de commande</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Châssis et Accessoires</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Précautions</xsl:when>
				<xsl:otherwise>ERREUR! SCT inconnu</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">VORWORT</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Vorsichtsmaßnahmen</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Allgemeines</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Radaufhängung</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Kraftübertragung / Achse</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Bremsen</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Getriebe / Schaltgetriebe</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Lenkung</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Rückhaltesystem</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karosserie, Innenraumelektrik und Zubehör</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Steuersysteme</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Rahmen und Rahmenzubehör</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Vorsichtsmaßnahmen</xsl:when>
				<xsl:otherwise>FEHLER! Unbekannter SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">ΠΡΟΛΟΓΟΣ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; ΠΡΟΦΥΛΑΞΕΙΣ</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Γενικές Πληροφορίες</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Κινητήρας</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Σύστημα Ανάρτησης</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Μετάδοση Κίνησης / Άξονας</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Σύστημα Πέδησης</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Κιβώτιο ταχυτήτων / Μετάδοση κίνησης</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Σύστημα Διεύθυνσης</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Σύστημα Θέρμανσης Εξαερισμού Κλιματισμού (HVAC)</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Σύστημα Συγκράτησης</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Αμάξωμα, Καμπίνα και Αξεσουάρ</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Συστήματα Ελέγχου</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Πλαίσιο και Αξεσουάρ Πλαισίου</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; ΠΡΟΦΥΛΑΞΕΙΣ</xsl:when>
				<xsl:otherwise>ΣΦΑΛΜΑ! ΑΓΝΩΣΤΟ SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREDGOVOR</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Mjere opreza</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Opće informacije</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Ovjes</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Pogonsko vratilo / osovina</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Kočnice</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Mjenjač / mjenjač smješten na stražnjoj osovini (eng. &#8220;transaxle&#8221;)</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Upravljanje</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Zaštita</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karoserija, kabina i dodaci</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Kontrolni sustavi</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Okvir i dodaci za okvir</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; MJERE OPREZA</xsl:when>
				<xsl:otherwise>GREŠKA! Nepoznat SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">ELŐSZÓ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Óvintézkedések</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Általános információk</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Felfüggesztés</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Erőátvitel / tengely</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Fékek</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Váltómű / sebességváltó</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Kormányzás</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Visszatartó rendszer</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karosszéria, utastér és kiegészítők</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Vezérlőrendszer</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Vázszerkezet és vázszerkezet-kiegészítők</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Óvintézkedések</xsl:when>
				<xsl:otherwise>HIBA! Ismeretlen SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">KATA PENGANTAR</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; PENCEGAHAN</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informasi Umum</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Mesin</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Suspensi</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Driveline / Axle</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Rem</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Transmisi / Transaxle</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Kemudi</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Pengaman</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Bodi, Kabin dan Aksesoris</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Sistim Kontrol</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Frame dan Aksesoris Frame</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; PENCEGAHAN</xsl:when>
				<xsl:otherwise>ERROR! SCT tidak dikenal</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREMESSA</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Norme di sicurezza</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informazioni generali</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motore</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Sospensioni</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Organi di trasmissione / assali</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Freni</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Cambio / transaxle</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Sterzo</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Gruppo HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Sistemi di ritenuta</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Scocca, abitacolo e accessori</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Sistemi di comando</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Telaio e relativi accessori</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Precauzioni</xsl:when>
				<xsl:otherwise>ERRORE! SCT sconosciuto</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">はじめに</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; 注意事項</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; 概要</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; エンジン</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; サスペンション</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; ドライブライン/アクスル</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; ブレーキ</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; トランスミッション/トランスアクスル</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; ステアリング</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; ヒータ＆エアコン／ベンチレーション</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; ＳＲＳエアバッグ＆シートベルト</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; ボデー＆エレクトリカル</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; コントロールシステム</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; ボデーフレーム</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; 注意</xsl:when>
				<xsl:otherwise>ERROR! Unknown SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">WPROWADZENIE</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; UWAGI I OSTRZEŻENIA</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Informacje ogólne</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Silnik</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Zawieszenie</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Układ przeniesienia napędu</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Hamulce</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Skrzynia biegów</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Układ kierowniczy</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Ogrzewanie, wentylacja i klimatyzacja</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Elementy bezpieczeństwa biernego</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Nadwozie, kabina i elementy wyposażenia</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Elektroniczne układy sterujące</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Rama nośna i osprzęt</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; UWAGI I OSTRZEŻENIA</xsl:when>
				<xsl:otherwise>BŁĄD! Nieznany rodzaj kategorii serwisowej.</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">ВВЕДЕНИЕ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; МЕРЫ ПРЕДОСТОРОЖНОСТИ</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Общие сведения</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Двигатель</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Подвеска</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Трансмиссия / оси</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Тормозная система</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Трансмиссия / КПП</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Рулевое управление</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Системой отопления, вентиляции и кондиционирования воздуха (HVAC)</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Система пассивной безопасности</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Кузов, кабина и дополнительное оборудование</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Системы управления</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Рама и дополнительное оборудование рамы</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; МЕРЫ ПРЕДОСТОРОЖНОСТИ</xsl:when>
				<xsl:otherwise>ОШИБКА! Неизвестный SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREDHOVOR</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Bezpečnostné opatrenia</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Všeobecné informácie</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Zavesenie</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Hnacia sústava / Náprava</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Brzdy</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Prevodovka / Prevodovka s rozvodovkou</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Riadenie</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; Kúrenie, Ventilácia, Klimatizácia</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Zábrana</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Karoséria, Kabína a Príslušenstvo</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Riadiace systémy</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Rám a Príslušenstvo</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Upozornenia</xsl:when>
				<xsl:otherwise>CHYBA! Neznáme SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">PREFACIO</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Medidas de precaución</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; Información general</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; Motor</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; Suspensión</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; Línea de conducción / Eje</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; Frenos</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; Transmisión / Transeje</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; Dirección</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; Sujeción</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; Carrocería, Cabina y Accesorios</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; Sistemas de control</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; Bastidor y Accesorios del bastidor</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; Medidas de precaución</xsl:when>
				<xsl:otherwise>ERROR! SCT desconocido</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:choose>
				<xsl:when test="$sct='aa'">คำนำ</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; ข้อควรระวัง</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; ข้อมูลทั่วไป</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; เครื่องยนต์</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; ระบบรองรับน้ำหนัก</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; การส่งกำลัง / เพลา</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; เบรก</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; เกียร์ / เกียร์ขับล้อหน้า</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; พวงมาลัย</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; ความปลอดภัยเสริม</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; ตัวถัง, แค๊ป และอุปกรณ์เสริม</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; ระบบควบคุม</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; เฟรมและอุปกรณ์เสริมเฟรม</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; ข้อควรระวัง</xsl:when>
				<xsl:otherwise>ความผิดพลาด! SCT ไม่รู้จัก</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:otherwise>
			<xsl:choose>
				<xsl:when test="$sct='aa'">FOREWORD</xsl:when>
				<xsl:when test="$sct='z'">00 &#8211; Precautions</xsl:when>
				<xsl:when test="$sct='0'">0 &#8211; GENERAL INFORMATION</xsl:when>
				<xsl:when test="$sct='1'">1 &#8211; ENGINE</xsl:when>
				<xsl:when test="$sct='2'">2 &#8211; SUSPENSION</xsl:when>
				<xsl:when test="$sct='3'">3 &#8211; DRIVELINE / AXLE</xsl:when>
				<xsl:when test="$sct='4'">4 &#8211; BRAKES</xsl:when>
				<xsl:when test="$sct='5'">5 &#8211; TRANSMISSION / TRANSAXLE</xsl:when>
				<xsl:when test="$sct='6'">6 &#8211; STEERING</xsl:when>
				<xsl:when test="$sct='7'">7 &#8211; HVAC</xsl:when>
				<xsl:when test="$sct='8'">8 &#8211; RESTRAINT</xsl:when>
				<xsl:when test="$sct='9'">9 &#8211; BODY, CAB AND ACCESSORIES</xsl:when>
				<xsl:when test="$sct='A'">10 &#8211; CONTROL SYSTEMS</xsl:when>
				<xsl:when test="$sct='B'">11 &#8211; FRAME AND FRAME ACCESSORIES</xsl:when>
				<xsl:when test="$sct='C'">12 &#8211; </xsl:when>
				<xsl:when test="$sct='y'">99 &#8211; PRECAUTIONS</xsl:when>
				<xsl:otherwise>ERROR! Unknown SCT</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getContentsIndexTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Bladwijzers</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>SOMMAIRE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>INHALT</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Σελιδοδείκτες</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Sadržaj</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Könyvjelzők</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Penanda halaman</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>INDICE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>目次</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Zakładki</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Закладки</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>OBSAH</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>CONTENIDO</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>คั่นหน้าหนังสือ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Bookmarks</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getContentsSearchTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Zoeken in inhoud</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche de contenu</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Inhaltssuche</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση Περιεχομένων</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Pretraživanje sadržaja</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Tartalom keresése</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian Isi</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca dei contenuti</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>目次検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Wyszukiwanie frazy</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск содержимого</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadať v obsahu</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda de contenidos</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ค้นหาสารบัญ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Contents Search</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getDtcIndexTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>DTC-index</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Index des DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>DTC-Index</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ένδειξη DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Kazalo DTC-a</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>DTC-lista</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Index DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Indice DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>DTC目次</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Indeks kodów DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Перечень диагностических кодов неисправностей</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Register DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>índice de los DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ดัชนีรหัส DTC</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>DTC Index</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getDtcSearchTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>DTC zoeken</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche de DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>DTC-Suche</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Pretraživanje DTC-a</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>DTC-keresés</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>DTC検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Wyszukiwanie kodów DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск диагностических кодов неисправностей</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadať DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda de los DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>คันหารหัส DTC</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>DTC Search</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getSymIndexTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Symptomenindex</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Index des symptômes</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Symptom-Index</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ένδειξη Συμπτώματος</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Kazalo simptoma</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Hibajelenség-lista</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Index Gejala</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Indice dei sintomi</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>症状別故障診断目次</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Indeks objawów</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Перечень признаков</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Register symptómov</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Índice de síntomas</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ดัชนีอาการปัญหา</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Symptom Index</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getSymSearchTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Symptoom zoeken</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche de symptômes</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Symptom-Suche</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση Συμπτώματος</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Pretraživanje simptoma</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Hibajelenség-keresés</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian Gejala</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca dei sintomi</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>症状別故障診断検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Wyszukiwanie objawów</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск признака</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadať symptóm</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda de síntomas</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ค้นหาอาการปัญหา</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Symptom Search</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strSearch">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Zoeken naar inhoudtitel</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche des titres du sommaire</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Suche nach Inhaltstitel</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση για Τίτλο Περιεχομένου:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Traženje naslova sadržaja:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Tartalom keresése</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian Judul Isi:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca nell'indice</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>目次検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Szukaj w tytułach rozdziałów:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск названия содержимого:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadávanie titulu obsahu</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda del título del contenido</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>การค้นหาหัวข้อสำหรับสารบัญ:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Search for Content Title:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strSearchDtc">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Zoeken naar DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche du DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Suche nach DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση για DTC:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Traženje DTC-a:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>DTC (Diagnosztikai Hibakód) keresése</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca del DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>ＤＴＣ検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Szukaj kodu DTC:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск диагностического кода неисправности:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadávanie DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda del DTC</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>การค้นหารหัส DTC:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Search for DTC:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strSearchSym">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Zoeken naar titel van symptoominhoud</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche des titres du sommaire des symptômes</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Suche nach Symptominhaltstitel</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση για Τίτλο Περιεχομένου Συμπτώματος:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Traženje naslova sadržaja simptoma:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Hibaszimptóma tartalom keresése</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian Judul Isi Gejala</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca del sintomo accusato</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>症状目次検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Szukaj w tytułach opisów objawów:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск названия описания признака:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadávanie titulu obsahu symptómu</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda del título del contenido del síntoma</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>การค้นหาสำหรับหัวข้อของอาการปัญหา:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Search for Title of Symptom Content:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_btnSearch">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Zoeken</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Recherche</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Suche</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναζήτηση</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Pretraživanje</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Keresés</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencarian</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ricerca</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>検索</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Szukaj</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Поиск</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Vyhľadať</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Búsqueda</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>การค้นหา</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Search</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_btnMod">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Gewijzigd pictogram &amp; Gewijzigde SIE-lijst</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Icône modifiée &amp; liste des SIE modifiée</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Modifiziertes Symbol und modifizierte SIE-Liste</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Τροποποιημένο Εικονίδιο &amp; Τροποποιημένη Λίστα SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Izmijenjena ikona i izmijenjena SIE lista</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Módosított Icon &amp; Módosított SIE Listája</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Modifikasi Ikon &amp; Modifikasi daftar SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Icona modificata e lista SIE modificata</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>変更情報表示</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Zmienione ilustracje i moduły informacji serwisowej</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Список измененных значков и кодов SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Upravená ikona a upravený zoznam SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Icono modificado y lista de SIE modificada</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>โมดิฟายไอคอน และโมดิฟายรายการ SIE</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Modified Icon &amp; Modified SIE List</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strMod">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Gewijzigde SIE-lijst</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Ldes SIE modifiée</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Modifizierte SIE-Liste</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Τροποποιημένη Λίστα SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Izmijenjena SIE lista</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Módosított SIE Listája</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Modifikasi daftar SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Lista SIE modificata</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>変更SIEリスト</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Zmienione moduły informacji serwisowej</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Список измененных кодов SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Upravený zoznam SIE</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Lista de SIE modificada</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>โมดิฟายรายการ SIE</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Modified SIE List</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_iconMod">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Gewijzigd</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Modifié</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Modifiziert</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Τροποποιημένο</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Izmijenjeno</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Módosított</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Modifikasi</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Modificata</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>変更</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Zmienione</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Измененный</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Upravené</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Modificado</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>โมดิฟาย</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Modified</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strExpandImage_text">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Afbeelding vergroten</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Agrandir l'image</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Bild vergrößern</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Επέκταση εικόνας</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Proširi sliku</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Kép nagyítása</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Perbesar gambar</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Ingrandire l'immagine</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>拡大</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Rozwiń obraz</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Развернуть изображение</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Roztiahnuť obraz</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Ampliar imagen</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ขยายรูปภาพ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Expand image</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strExpandImage">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Afbeelding vergroten" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Agrandir l'image" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Bild vergrößern" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Επέκταση εικόνας" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Proširi sliku" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Kép nagyítása" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Perbesar gambar" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Ingrandire l'immagine" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="拡大" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Rozwiń obraz" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Развернуть изображение" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Roztiahnuť obraz" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Ampliar imagen" border="0"/>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="ขยายรูปภาพ" border="0"/>
		</xsl:when>
		<xsl:otherwise>
			<img class="expandicon" src="../../icon/zoom.gif" width="30px" title="Expand image" border="0"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strSpecialTool">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Speciaal gereedschap</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Outil spécial</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Spezialwerkzeug</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ειδικό Εργαλείο</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Specijalni alat</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Célszerszám</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Special Tool</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Attrezzo specifico</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>特殊工具</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Narzędzia specjalne</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Специальный инструмент</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Špeciálny nástroj</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Herramienta especial</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>เครื่องมือพิเศษ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Special Tool</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strTighteningTorque">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Aantrekkoppel</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Couple de serrage</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Anzugsmoment</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ροπή σύσφιξης</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Moment pritezanja</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Meghúzási nyomaték</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Momen pengencangan</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Coppia di Serraggio</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>締付トルク</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Moment dokręcenia</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Момент затяжки</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Moment dotiahnutia</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Par de apriete</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>แรงขัน</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Tightening torque</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strMaterial">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'jp'">
			<xsl:element name="div">
				<xsl:attribute name="class">title</xsl:attribute>
				<xsl:text>指定材料</xsl:text>
			</xsl:element>
		</xsl:when>
		<xsl:otherwise></xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strWarning">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>WAARSCHUWING:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>AVERTISSEMENT:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>WARNUNG:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>ΠΡΟΕΙΔΟΠΟΙΗΣΗ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>UPOZORENJE:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>VIGYÁZAT:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>PERINGATAN:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>ATTENZIONE:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>警告:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>OSTRZEŻENIE:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>ПРЕДУПРЕЖДЕНИЕ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>VÝSTRAHA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>ADVERTENCIA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>คำเตือน:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>WARNING:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strCaution">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>VOORZICHTIG:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>ATTENTION:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>VORSICHT:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>ΠΡΟΣΟΧΗ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>OPREZ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>FIGYELMEZTETÉS:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>PERHATIAN:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>AVVERTENZA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>注意:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>PRZESTROGA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>ВНИМАНИЕ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>UPOZORNENIE:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>ATENCIÓN:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ข้อควรระวัง:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>CAUTION:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strNote">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>OPMERKING:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>NOTE:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>ZUR BEACHTUNG:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>ΣΗΜΕΙΩΣΗ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>NAPOMENA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>MEGJEGYZÉS:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>CATATAN:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>NOTA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>アドバイス:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>INFORMACJA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>ПРИМЕЧАНИЕ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>POZNÁMKA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>NOTA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>หมายเหตุ:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>NOTE:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strNotice">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>LET OP:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>AVIS:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>HINWEIS:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>ΕΙΔΟΠΟΙΗΣΗ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>POZOR:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>ÉRTESÍTÉS:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>HIMBAUAN:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>AVVISO:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>注記:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>UWAGA:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>УВЕДОМЛЕНИЕ:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>VAROVANIE:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>AVISO:</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>แจ้งล่วงหน้า:</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>NOTICE:</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strCondition">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Toestand</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Symptôme</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Symptom</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Κατάσταση</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Stanje</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Állapot</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Kondisi</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Condizione</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>症状</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Objaw</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Условие</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Stav</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Condición</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>สภาวะ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Condition</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strPosCause">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Mogelijke oorzaak</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Cause Possible</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Mögliche Ursache</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Πιθανή Αιτία</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Mogući uzrok</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Lehetséges ok</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Kemungkinan Penyebab</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Possibile causa</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>推定原因</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Możliwa przyczyna</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Возможная причина</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Možná prěčina</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Causa possible</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>สาเหตุที่เป็นไปได้</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Possible Cause</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strCondAction">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Actie</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Action</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Maßnahme</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ενέργεια</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Akcija</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Művelet</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Tindakan</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Intervento</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>処置方法（参照先）</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Działanie</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Действие</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Činnost'</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Operación</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>การปฏิบัติ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Action</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strStep">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Stap</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Etape</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Schritt</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Βήμα</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Korak</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Lépés</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Langkah</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Fase</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>Step</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Krok</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Шаг</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Krok</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Paso</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ขั้นตอน</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Step</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strTestAction">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Actie</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Action</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Maßnahme</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ενέργεια</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Akcija</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Művelet</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Tindakan</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Intervento</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>Action</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Działanie</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Действие</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Činnost'</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Operación</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>การปฏิบัติ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Action</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strYes">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Ja</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Oui</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Ja</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ναι</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Da</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Igen</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Ya</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Sí</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>Yes</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Tak</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Да</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Áno</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Sì</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ใช่</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Yes</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strNo">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Nee</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Non</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Nein</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Όχι</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Ne</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Nem</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Tidak</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>No</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>No</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Nie</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Нет</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Nie</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>No</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ไม่ใช่</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>No</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strReference">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Referentie: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Référence: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Bezugswert: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Αναφορά: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Referenca: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>További tájékoztatás: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Referensi: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Riferimento: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>参照: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Odniesienia: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Ссылка: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Referencia: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Referencia: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>อ้างอิง: </xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Reference: </xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_btnTB">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Tool Board du</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Tool Board fr</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Tool Board ge</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Tool Board gk</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Ploča za alat</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Tool Board hu</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Papan Tool</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Tool Board it</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>Tool Board jp</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Wykaz narzędzi</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Инструментальная панель</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Tool Board sl</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Tool Board sp</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>บอร์ดเครื่องมือ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Tool Board</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<xsl:template name="getUI_strMaterialsTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Materials (du)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Materials (fr)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Materials (ge)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Materials (gk)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Materijali</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Materials (hu)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Material</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Materials (it)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>指定材料</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Materiały</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Компоненты</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Materials (sl)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Materials (sp)</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>วัสดุ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Materials</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strPreReqSitTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Speciaal gereedschap en speciale uitrusting</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Outils spéciaux et matériel</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Spezialwerkzeuge und Wartungsgeräte</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ειδικά Εργαλεία και Εξοπλισμός</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Specijalni alati i oprema</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Célszerszámok és segédeszközök</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Special Tool dan Perlengkapan</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Strumentazione e Attrezzatura Specifica</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>指定材料/特殊工具</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Narzędzia specjalne i przyrządy</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Специальные инструменты и оборудование</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Špeciálne nástroje a výbava</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Herramientas y equipos especiales</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>เครื่องมือพิเศษและอุปกรณ์</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Special Tools and Equipment</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strPreReqSstTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Speciaal gereedschap</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Outils spéciaux</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Spezialwerkzeug</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ειδικό Εργαλείο</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Specijalni alat</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Célszerszám</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Special Tool</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Attrezzo speciale</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>特殊工具</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Narzędzia specjalne</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Специальный инструмент</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Špeciálne nástroje</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Herramienta especial</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>เครื่องมือพิเศษ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Special Tool</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strPreReqMaterialsTitle">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Aanbevolen onderhoudsmateriaal</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Produits d'entretien recommandés</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Empfohlene Wartungsmaterialien</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Προτεινόμενα Υλικά Συντήρησηò</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Preporučeni servisni materijal</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Ajánlott segédanyagok</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Material Servis yang Dianjurkan</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Materiali di manutenzione e assistenza raccomandati</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>指定材料</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Zalecane materiały serwisowe</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Рекомендуемое руководство по техническому обслуживанию</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Odporúčaný servisný materiál</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Material de servicio recomendado</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>วัสดุบริการที่แนะนำ</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Recommended Service Material</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_btnPrecautions">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Voorzorgsmaatregelen</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Précautions</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Vorsichtsmaßnahmen</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Μέτρα Προøύλαξης</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Mjere opreza</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Óvintézkedések</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Pencegahan</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Precauzioni</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>注意事項</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Uwagi i ostrzeżenia</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Меры предосторожности</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Bezpečnostné</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Precauciones</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ข้อควรระวัง</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Precautions</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<xsl:template name="getUI_strReferTo">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>Zie </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Se reporter à </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Siehe </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Ανατρέξτε στο </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Pogledajte </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>További tájékoztatásért lásd: </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Lihat ke </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Fare riferimento a </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>参照 </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Więcej informacji znajduje się w </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>См. раздел </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Pozrite </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>Consulte </xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>โปรดดูที่ </xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>Refer to </xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template name="getUI_strReferToSec00">
	<xsl:param name="lang"/>
	<xsl:choose>
		<xsl:when test="$lang = 'du'">
			<xsl:text>De algemene veiligheidsinformatie wordt in hoofdstuk 00 [voorzorgsmaatregelen] beschreven.</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'fr'">
			<xsl:text>Les informations générales de sécurité sont décrites à la section 00 [Précautions].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ge'">
			<xsl:text>Allgemeine Sicherheitsinformationen werden in Abschnitt 00 [Vorsichtsmaßnahmen] beschrieben.</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'gk'">
			<xsl:text>Οι γενικές πληροφορίες ασφαλείας περιγράφονται στην Ενότητα 00 [Προφυλάξεις].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hr'">
			<xsl:text>Opće sigurnosne informacije naći ćete u odjeljku 00 [Mjere opreza].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'hu'">
			<xsl:text>Az általános biztonsági információk leírása a(z) 00  [Óvintézkedések] fejezetben olvasható.</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'id'">
			<xsl:text>Informasi keselamatan diterangkan di Bab 00 (Pencegahan).</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'it'">
			<xsl:text>Le informazioni generali sulla sicurezza sono riportate alla sezione 00 [Norme di sicurezza].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'jp'">
			<xsl:text>一般的な安全に関する情報は、セクション００「注意事項」に記載されています。</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'pl'">
			<xsl:text>Ogólne informacje dotyczące bezpieczeństwa podane są w rozdziale 00 [Uwagi i ostrzeżenia].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'ru'">
			<xsl:text>Общие сведения о безопасности представлены в разделе 00 [Меры предосторожности].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sl'">
			<xsl:text>Všeobecné bezpečnostné pokyny sú popísané v Časti 00 [Bezpečnostné opatrenia].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'sp'">
			<xsl:text>La información general sobre seguridad se describe en la Sección 00 [Precauciones].</xsl:text>
		</xsl:when>
		<xsl:when test="$lang = 'th'">
			<xsl:text>ข้อมูลความปลอดภัยทั่วไปอธิบายไว้ในหมวด 00 [ข้อควรระวัง]</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text>General safety information is described in Section 00 [Precautions].</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>




<xsl:template match="/">
<html>
	<xsl:value-of select="$newline"/>
<head>
<title><xsl:value-of select="//servinfo/@servinfosgmlid"/></title>
	<xsl:value-of select="$newline"/>
	<xsl:choose>
		<xsl:when test="$UI_lang = 'jp'">
			<link rel="stylesheet" href="../../config8/suzukimain_j.css" type="text/css"/>
		</xsl:when>
		<xsl:otherwise>
			<link rel="stylesheet" href="../../config8/suzukimain_e.css" type="text/css"/>
		</xsl:otherwise>
	</xsl:choose>
	<xsl:value-of select="$newline"/>
<script type="text/javascript">
var UI_lang = "<xsl:value-of select="$UI_lang"/>";
</script>
<script type="text/javascript" src="../../config8/stdio.js">
<xsl:comment>
</xsl:comment>
</script>
	<xsl:value-of select="$newline"/>
</head>
<body onload="jumpToAnchor();fixImgWidth();" onresize="dragEnd()">
	<xsl:apply-templates select="//servinfo"/>
</body>
</html>
</xsl:template>

<!-- servinfo -->

<xsl:template match="servinfo">
	<xsl:value-of select="$newline"/>
<xsl:element name="div">
	<xsl:attribute name="class">servinfo</xsl:attribute>
		<xsl:attribute name="id">
			<xsl:value-of select="@servinfosgmlid"/>
		</xsl:attribute>
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">scnbr</xsl:attribute>
		<xsl:call-template name="getSectionNbr">
			<xsl:with-param name="id" select="substring(@servinfosgmlid,9,2)"/>
		</xsl:call-template>
	</xsl:element>
	<xsl:value-of select="$newline"/>
		<xsl:apply-templates />
</xsl:element>
</xsl:template>

<xsl:template name="getSectionNbr">
	<xsl:param name="id"/>
	<xsl:variable name="c1">
			<xsl:choose>
				<xsl:when test="substring($id,1,1)='A'">10</xsl:when>
				<xsl:when test="substring($id,1,1)='B'">11</xsl:when>
				<xsl:when test="substring($id,1,1)='C'">12</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="substring($id,1,1)"/>
				</xsl:otherwise>
			</xsl:choose>
	</xsl:variable>
	<xsl:variable name="c2">
			<xsl:choose>
				<xsl:when test="$id='00'">0</xsl:when>
				<xsl:when test="substring($id,2,1)='0'"></xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="translate(substring($id,2,1), '123456789ABCDEFGHIJKLMNOPQ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
				</xsl:otherwise>
			</xsl:choose>
	</xsl:variable>
	<xsl:value-of select="concat($c1,$c2)"/>
</xsl:template>

<!-- servinfosub -->

<xsl:template match="servinfosub">
	<xsl:value-of select="$newline"/>
<xsl:element name="div">
	<xsl:attribute name="class">servinfosub</xsl:attribute>
	<xsl:attribute name="id">
		<xsl:value-of select="@id"/>
	</xsl:attribute>
		<xsl:apply-templates />
</xsl:element>
</xsl:template>

<!-- topic -->

<xsl:template match="topic">
	<xsl:value-of select="$newline"/>

	<xsl:element name="div">
		<xsl:attribute name="class">topic</xsl:attribute>
	<xsl:attribute name="id">
		<xsl:value-of select="@id"/>
	</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- subtopic -->

<xsl:template match="subtopic">
	<xsl:value-of select="$newline"/>

	<xsl:element name="div">
		<xsl:attribute name="class">topic</xsl:attribute>
	<xsl:attribute name="id">
		<xsl:value-of select="@id"/>
	</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- servinfo/title -->

<xsl:template match="servinfo/title">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">title</xsl:attribute>
		<table border="0" cellpadding="0" cellspacing="0" width="100%">
			<tr>
				<td align="left">
		<xsl:apply-templates select="text()|emph|sub|sup|intxref|intxrefpoff|intxreftitleoff|intxreftitleoff1|symbol"/>
				</td>
				<td align="right" style="padding:0px 3px 0px 6px;" valign="middle" width="3%">
		<xsl:element name="div">
			<xsl:attribute name="class">btnPrecautions</xsl:attribute>
			<xsl:attribute name="onclick">
				<xsl:text>showPrexns('</xsl:text>
				<xsl:value-of select="../@servinfosgmlid"/>
				<xsl:text>','</xsl:text>
				<xsl:value-of select="$UI_lang"/>
				<xsl:text>')</xsl:text>
			</xsl:attribute>
			<xsl:variable name="btnTitle">
				<xsl:call-template name="getUI_btnPrecautions">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</xsl:variable>
			<img src="../../icon/precaution.gif" width="30px" height="30px" border="0" title="{$btnTitle}" id="iconPrecautions" />
		</xsl:element>
				</td>
			</tr>
		</table>
	</xsl:element>
</xsl:template>

<!-- title -->

<xsl:template match="title">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">title</xsl:attribute>
		<xsl:apply-templates select="text()|emph|sub|sup|intxref|intxrefpoff|intxreftitleoff|intxreftitleoff1|symbol"/>
	</xsl:element>
</xsl:template>

<!-- subtitle -->

<xsl:template match="subtitle">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">subtitle</xsl:attribute>
		<xsl:text>(</xsl:text>
		<xsl:apply-templates select="text()|emph|sub|sup|intxref|intxrefpoff|intxreftitleoff|intxreftitleoff1|symbol"/>
		<xsl:text>)</xsl:text>
	</xsl:element>
</xsl:template>

<!-- ptxt -->

<xsl:template match="ptxt">
	<xsl:value-of select="$newline"/>
<xsl:element name="div">
	<xsl:attribute name="class">ptxt</xsl:attribute>
		<xsl:apply-templates select="text()|emph|sub|sup|intxref|intxrefpoff|intxreftitleoff|intxreftitleoff1|symbol|link"/>
</xsl:element>
</xsl:template>

<!-- servicetool -->


<xsl:template match="servicetool">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">sst</xsl:attribute>
		<xsl:element name="div">
			<xsl:attribute name="class">title</xsl:attribute>
			<xsl:call-template name="getUI_strSpecialTool">
				<xsl:with-param name="lang" select="$UI_lang"/>
			</xsl:call-template>
		</xsl:element>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- servicetoolitem -->

<xsl:template match="servicetoolitem">
<xsl:if test="@id">
	<xsl:element name="a">
		<xsl:attribute name="name">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
		<xsl:attribute name="id">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
	</xsl:element>
</xsl:if>
	<xsl:apply-templates />
	<xsl:if test="following-sibling::servicetoolitem">
		<br/>
	</xsl:if>
</xsl:template>

<!-- s-part -->

<xsl:template match="s-part">
<xsl:element name="span">
	<xsl:apply-templates />
	<xsl:text>: </xsl:text>
</xsl:element>
</xsl:template> 

<!-- s-number -->

<xsl:template match="s-number">
	<xsl:value-of select="$newline"/>
<xsl:element name="span">
	<xsl:element name="a">
		<xsl:attribute name="class">toollink</xsl:attribute>
		<xsl:attribute name="href">
			<xsl:text>javascript: showTool('</xsl:text>
			<xsl:value-of select="@num"/>
			<xsl:text>')</xsl:text>
		</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
	<xsl:text> </xsl:text>
</xsl:element>
</xsl:template>

<!-- s-name -->

<xsl:template match="s-name">
<xsl:element name="span">
	<xsl:text>(</xsl:text>
	<xsl:apply-templates />
	<xsl:text>) </xsl:text>
</xsl:element>
</xsl:template> 

<xsl:template match="servicetoolitem/ptxt">
		<xsl:apply-templates />
</xsl:template>


<!-- torque -->

<xsl:template match="torque">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">torque</xsl:attribute>
		<xsl:element name="div">
			<xsl:attribute name="class">title</xsl:attribute>
			<xsl:call-template name="getUI_strTighteningTorque">
				<xsl:with-param name="lang" select="$UI_lang"/>
			</xsl:call-template>
		</xsl:element>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- torqueitem -->

<xsl:template match="torqueitem">
<xsl:if test="@id">
	<xsl:element name="a">
		<xsl:attribute name="name">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
		<xsl:attribute name="id">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
	</xsl:element>
</xsl:if>
	<xsl:apply-templates />
	<xsl:if test="following-sibling::torqueitem">
		<br/>
	</xsl:if>
</xsl:template>

<!-- t-part -->

<xsl:template match="t-part">
		<xsl:apply-templates />
		<xsl:choose>
			<xsl:when test="name(following-sibling::*[1])='t-part1'">
				<xsl:text>  </xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>: </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
</xsl:template>

<xsl:template match="t-part1">
			<xsl:text>(</xsl:text>
			<xsl:apply-templates />
			<xsl:text>): </xsl:text>
</xsl:template>

<!-- t-value -->

<xsl:template match="t-value1">
		<xsl:apply-templates />
	<xsl:choose>
		<xsl:when test="$UI_lang = 'hu' or $UI_lang = 'it' or $UI_lang = 'hr' or $UI_lang = 'pl'">
			<xsl:text> Nm</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text> N&#183;m</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template match="t-value2">
	<xsl:choose>
		<xsl:when test="$UI_lang = 'jp'">
			<xsl:text> {</xsl:text>
			<xsl:apply-templates />
			<xsl:text> kgf&#183;cm}</xsl:text>
		</xsl:when>
		<xsl:when test="$UI_lang = 'hu'">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates />
			<xsl:choose>
				<xsl:when test="following-sibling::t-value3">
					<xsl:text> kgm, </xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text> kgm)</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$UI_lang = 'it'">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates />
			<xsl:choose>
				<xsl:when test="following-sibling::t-value3">
					<xsl:text> kgfm, </xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text> kgfm)</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:when test="$UI_lang = 'pl'">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates />
			<xsl:choose>
				<xsl:when test="following-sibling::t-value3">
					<xsl:text> kGm, </xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text> kGm)</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>
		<xsl:otherwise>
			<xsl:text> (</xsl:text>
			<xsl:apply-templates />
			<xsl:choose>
				<xsl:when test="following-sibling::t-value3">
					<xsl:text> kgf-m, </xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text> kgf-m)</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template match="t-value3">
	<xsl:choose>
		<xsl:when test="$UI_lang = 'jp'">
		</xsl:when>
		<xsl:when test="$UI_lang = 'en'">
			<xsl:apply-templates />
			<xsl:text> lbf-ft)</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:apply-templates />
			<xsl:text> lb-ft)</xsl:text>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<xsl:template match="torqueitem/ptxt">
		<xsl:text> (</xsl:text>
		<xsl:apply-templates />
		<xsl:text>)</xsl:text>
</xsl:template>

<!-- materials -->

<xsl:template match="materials">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">material</xsl:attribute>
		<xsl:call-template name="getUI_strMaterial">
			<xsl:with-param name="lang" select="$UI_lang"/>
		</xsl:call-template>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- materialitem -->

<xsl:template match="materialitem">
<xsl:if test="@id">
	<xsl:element name="a">
		<xsl:attribute name="name">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
		<xsl:attribute name="id">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
	</xsl:element>
</xsl:if>
	<xsl:apply-templates />
	<xsl:if test="following-sibling::materialitem">
		<br/>
	</xsl:if>
</xsl:template>

<!-- m-part -->

<xsl:template match="m-part">
	<xsl:element name="span">
		<xsl:attribute name="class">m-part</xsl:attribute>
		<xsl:apply-templates />
		<xsl:text>: </xsl:text>
	</xsl:element>
</xsl:template>

<!-- m-type -->

<xsl:template match="m-type">
	<xsl:element name="span">
		<xsl:attribute name="class">m-type</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- m-desc -->

<xsl:template match="m-desc">
	<xsl:element name="span">
		<xsl:attribute name="class">m-desc</xsl:attribute>
		<xsl:apply-templates />
		<xsl:text> </xsl:text>
	</xsl:element>
</xsl:template>

<!-- m-number -->

<xsl:template match="m-number">
	<xsl:element name="span">
		<xsl:attribute name="class">m-number</xsl:attribute>
		<xsl:text> </xsl:text>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- m-name -->

<xsl:template match="m-name">
	<xsl:element name="span">
		<xsl:attribute name="class">m-name</xsl:attribute>
		<xsl:text> (</xsl:text>
		<xsl:apply-templates />
		<xsl:text>)</xsl:text>
	</xsl:element>
</xsl:template>

<xsl:template match="materialitem/ptxt">
	<xsl:text> </xsl:text>
	<xsl:apply-templates />
</xsl:template>


<!-- paragroup -->

<xsl:template match="paragroup">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">paragroup</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- figure -->

<xsl:template match="figure|testfigure">
<xsl:variable name="indentLeft">
 	<xsl:call-template name="getIndent">
		<xsl:with-param name="current" select="0" />
	</xsl:call-template>
</xsl:variable>

	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">fig</xsl:attribute>
		<xsl:if test="$indentLeft!=0">
			<xsl:attribute name="style">
				<xsl:text>margin-left:-</xsl:text>
				<xsl:value-of select="$indentLeft"/>
				<xsl:text>px;</xsl:text>
			</xsl:attribute>
		</xsl:if>
			<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<xsl:template name="getIndent">
	<xsl:param name="current" />
	<xsl:param name="thisNode" />
	
	<xsl:variable name="offset">
		<xsl:choose>
			<xsl:when test="parent::s1|parent::s2|parent::s3">25</xsl:when>
			<xsl:when test="parent::list1|parent::list2|parent::list3">24</xsl:when>
			<xsl:when test="parent::test1|parent::test2|parent::test3">24</xsl:when>
			<xsl:otherwise>0</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	
		<xsl:choose>
			<xsl:when test="parent::servinfo|parent::servinfosub|parent::topic|parent::attention|parent::entry|parent::def|parent::condition|parent::ps|parent::action|parent::testgroup">
				<xsl:value-of select="$current+$offset"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="parent::*">
				 	<xsl:call-template name="getIndent">
						<xsl:with-param name="current" select="$current+$offset" />
					</xsl:call-template>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
</xsl:template>

<!-- graphic -->

<xsl:template match="graphic">
<xsl:variable name="gname">
	<xsl:choose>
		<xsl:when test="contains(@graphicname, '.')">
			<xsl:value-of select="substring-before(@graphicname, '.')"/>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="@graphicname"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:variable>

<xsl:variable name="gpath">
	<xsl:text>../../image/</xsl:text>
	<xsl:choose>
		<xsl:when test="starts-with($gname,'I')">
			<xsl:value-of select="substring($gname, 1, 6)"/>
		</xsl:when>
		<xsl:when test="starts-with($gname,'T')">
			<xsl:text>TOOL</xsl:text>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="substring($gname, 1, 4)"/>
		</xsl:otherwise>
	</xsl:choose>
	<xsl:text>/</xsl:text>
</xsl:variable>

<xsl:variable name="gtype">
	<xsl:choose>
		<xsl:when test="contains(@graphicname, '.')">
			<xsl:value-of select="substring-after(@graphicname, '.')"/>
		</xsl:when>
		<xsl:otherwise>jpg</xsl:otherwise>
	</xsl:choose>
</xsl:variable>

<xsl:variable name="gwidth">
<xsl:value-of select="substring-before(@width,'mm')"/>
</xsl:variable>

<xsl:variable name="gheight">
<xsl:value-of select="substring-before(@height,'mm')"/>
</xsl:variable>


<xsl:variable name="displaywidth">
	<xsl:choose>
		<xsl:when test="$gwidth &gt;= 130.000">
			<xsl:choose>
				<xsl:when test="@gh and @gw">
					<xsl:choose>
						<xsl:when test="@gw = 0">
							<xsl:text>100%</xsl:text>
						</xsl:when>
						<xsl:when test="@gw &gt;= 460">
							<xsl:text>600px</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:choose>
								<xsl:when test="@gw &lt;= 374">
									<xsl:value-of select="round(@gw * 1.6)" />
									<xsl:text>px</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:text>599px</xsl:text>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>100%</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>

		<xsl:when test="$gwidth=85.000 or $gwidth=88.000">
			<xsl:choose>
				<xsl:when test="@gh and @gw">
					<xsl:choose>
						<xsl:when test="@gw = 0">
							<xsl:text>400px</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="round(@gw * 1.6)" />
							<xsl:text>px</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>400px</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>

		<xsl:otherwise>
			<xsl:choose>
				<xsl:when test="$gheight &lt;= 35.000">
					<xsl:value-of select="round($gwidth*3.0)" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="round($gwidth*4.0)" />
				</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:variable>

<xsl:variable name="displayheight">
	<!-- Set height proportionally for swf graphics. -->
	<!-- Setting unproportional heights causes blank space above and below graphic -->
	
	<xsl:choose>
		<xsl:when test="$gwidth &gt;= 130.000">
			<xsl:choose>
				<xsl:when test="@gh and @gw">
					<xsl:choose>
						<xsl:when test="@gw = 0">
							<xsl:value-of select="round($gheight*3.7)" />
							<xsl:text>px</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:choose>
								<xsl:when test="$displaywidth = '100%'">
									<xsl:value-of select="round($gheight*3.7)" />
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="round(@gh * substring-before($displaywidth,'px') div @gw)" />
								</xsl:otherwise>
							</xsl:choose>
							<xsl:text>px</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="round($gheight*3.7)" />
					<xsl:text>px</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>

		<xsl:when test="$gwidth=85.000 or $gwidth=88.000">
			<xsl:choose>
				<xsl:when test="@gh and @gw">
					<xsl:choose>
						<xsl:when test="@gw = 0">
							<xsl:value-of select="round($gheight*4.7)" />
							<xsl:text>px</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:choose>
								<xsl:when test="$displaywidth = '100%'">
									<xsl:value-of select="round($gheight*4.7)" />
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="round(@gh * substring-before($displaywidth,'px') div @gw)" />
								</xsl:otherwise>
							</xsl:choose>
							<xsl:text>px</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="round($gheight*4.7)" />
					<xsl:text>px</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:when>

		<xsl:otherwise>
			<xsl:choose>
				<xsl:when test="$gheight &lt;= 35.000">
					<xsl:value-of select="round($gheight*3.0)" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="round($gheight * 4.0)" />
				</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:variable>

	<!--2003.06.27 NOMURA add draw border related to att:colsep, att:rowsep-->
	<xsl:element name="div">
	
	
		<xsl:attribute name="style"><xsl:if test="../@rowsep=1 or ../@colsep=1">padding:6px; border: solid 1px #000000;</xsl:if></xsl:attribute>
	
	<!--end add-->

		<xsl:choose>
			<xsl:when test="$gtype = 'swf'">
			<xsl:element name="object">

				<xsl:attribute name="classid">clsid:D27CDB6E-AE6D-11cf-96B8-444553540000</xsl:attribute>
				<xsl:attribute name="height">
					<xsl:value-of select="$displayheight" />
				</xsl:attribute>
				
				<xsl:attribute name="width">
						<xsl:value-of select="$displaywidth" />
				</xsl:attribute>

				<param name="movie" value="{$gpath}{$gname}.swf" />
				<param name="quality" value="high" />

				<xsl:element name="embed">
					<xsl:attribute name="src">
						<xsl:value-of select="$gpath" />
						<xsl:value-of select="$gname" />
						<xsl:text>.swf</xsl:text>
					</xsl:attribute>
					<xsl:attribute name="quality">high</xsl:attribute>
					<xsl:attribute name="type">application/x-shockwave-flash</xsl:attribute>
					<xsl:attribute name="height">
						<xsl:value-of select="$displayheight" />
					</xsl:attribute>
					<xsl:attribute name="width">
							<xsl:value-of select="$displaywidth" />
					</xsl:attribute>
				</xsl:element>
				
			</xsl:element>
		
			</xsl:when>
			<xsl:when test="$gtype = 'jpg'">
				<xsl:element name="img">
					<xsl:attribute name="src">
						<xsl:value-of select="$gpath" />
						<xsl:value-of select="$gname" />
						<xsl:text>.jpg</xsl:text>
					</xsl:attribute>
					<xsl:attribute name="width">
							<xsl:value-of select="$displaywidth" />
					</xsl:attribute>
					<xsl:attribute name="alt">img</xsl:attribute>
				</xsl:element>
			</xsl:when>
			<xsl:otherwise>Error!: Graphic type unknown.</xsl:otherwise>
		</xsl:choose>

	<!--2003.06.27 NOMURA add-->
	</xsl:element>
	<!--end add-->

		<div style="text-align: center;">
		<xsl:element name="a">
			<xsl:attribute name="href">
				<xsl:choose>
					<xsl:when test="starts-with($gname,'TT') or starts-with($gname,'TJ')">
						<xsl:text>javascript: showTool('</xsl:text>
						<xsl:value-of select="substring($gname, 3)" />
						<xsl:text>','</xsl:text>
						<xsl:value-of select="substring($gname, 1, 2)" />
						<xsl:text>')</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>javascript: expandImage('</xsl:text>
						<xsl:choose>
							<xsl:when test="$gtype = 'swf'">
								<xsl:value-of select="$gpath" />
								<xsl:value-of select="$gname" />
								<xsl:text>.swf</xsl:text>
							</xsl:when>
							<xsl:when test="$gtype = 'jpg'">
								<xsl:value-of select="$gpath" />
								<xsl:value-of select="$gname" />
								<xsl:text>.jpg</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="$gpath" />
								<xsl:value-of select="$gname" />
								<xsl:text>.jpg</xsl:text>
							</xsl:otherwise>
						</xsl:choose>
						<xsl:text>','</xsl:text>
						<xsl:value-of select="$gtype" />
						<xsl:text>')</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
			<xsl:call-template name="getUI_strExpandImage">
				<xsl:with-param name="lang" select="$UI_lang"/>
			</xsl:call-template>
		</xsl:element>
		</div>
</xsl:template>

<!-- callout -->

<xsl:template match="callout">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">callout</xsl:attribute>
	<xsl:apply-templates />
	</xsl:element>
</xsl:template>


<!-- symbol -->

<xsl:template match="symbol">
<xsl:choose>
	<xsl:when test="@type='chara'">
		<xsl:element name="img">
			<xsl:attribute name="class">symbol</xsl:attribute>
			<xsl:attribute name="name"><xsl:value-of select="@name"/></xsl:attribute>
			<xsl:attribute name="src">../../icon/<xsl:value-of select="@name"/>.png</xsl:attribute>
			<xsl:attribute name="title"><xsl:value-of select="@name"/></xsl:attribute>
			<xsl:attribute name="alt">icon</xsl:attribute>
		</xsl:element>
	</xsl:when>
	<xsl:otherwise>
		<xsl:element name="img">
			<xsl:attribute name="class">symbol</xsl:attribute>
			<xsl:attribute name="name"><xsl:value-of select="@name"/></xsl:attribute>
			<xsl:attribute name="src">../../symbol/<xsl:value-of select="@name"/>.png</xsl:attribute>
			<xsl:attribute name="title"><xsl:value-of select="@name"/></xsl:attribute>
			<xsl:attribute name="alt">icon</xsl:attribute>
		</xsl:element>
	</xsl:otherwise>
</xsl:choose>
</xsl:template>

<!-- spec -->

<xsl:template match="spec">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">spec</xsl:attribute>
	<xsl:apply-templates />
	</xsl:element>
</xsl:template>


<!-- TABLE -->
<!-- table -->

<xsl:template match="table">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">table</xsl:attribute>
	<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- tgroup -->

<xsl:template match="tgroup">
	<xsl:value-of select="$newline"/>
	<xsl:element name="table">
		<xsl:choose>
			<xsl:when test="../@frame='none'">
				<xsl:attribute name="class">noframe</xsl:attribute>
			</xsl:when>
			<xsl:otherwise>
				<xsl:attribute name="class">frame</xsl:attribute>
			</xsl:otherwise>
		</xsl:choose>
		
		<xsl:attribute name="cellspacing">0</xsl:attribute>
		<xsl:attribute name="cellpadding">3</xsl:attribute>
		
		<xsl:variable name="totalwidth">
 			<xsl:call-template name="sumWidth">
				<xsl:with-param name="index" select="1" />
				<xsl:with-param name="columns" select="count(colspec)" />
				<xsl:with-param name="cols" select="colspec" />
				<xsl:with-param name="runningwidth" select="0" />
			</xsl:call-template>
		</xsl:variable>
		
		<xsl:attribute name="width">
			<xsl:choose>
				<xsl:when test="../@pgwide='1'">
					<xsl:text>99%</xsl:text>
				</xsl:when>
				<xsl:when test="round($totalwidth div 7.205 * 100 * 1.7)&gt;='100'">
					<xsl:text>99%</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="round($totalwidth div 7.205 * 100 * 1.7)" />
					<xsl:text>%</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		
		<xsl:if test="../parent::callout">
			<xsl:attribute name="align">center</xsl:attribute>
		</xsl:if>

		<xsl:for-each select="colspec">
			<xsl:element name="col">
				<xsl:variable name="colwidth">
					<xsl:value-of select="substring-before(@colwidth, 'in')" />
				</xsl:variable>
				<xsl:attribute name="width">
					<xsl:value-of select="round($colwidth div $totalwidth * 100)" />
					<xsl:text>%</xsl:text>
				</xsl:attribute>
			</xsl:element>
		</xsl:for-each>

		<xsl:apply-templates />
	</xsl:element>
</xsl:template>


<xsl:template name="sumWidth">
	<xsl:param name="index" />
	<xsl:param name="columns" />
	<xsl:param name="cols" />
	<xsl:param name="runningwidth" />
	<xsl:variable name="colwidth">
		<xsl:value-of select="substring-before($cols[$index]/@colwidth, 'in')" />
	</xsl:variable>
	<xsl:choose>
		<xsl:when test="$index &lt;= $columns">
 			<xsl:call-template name="sumWidth">
				<xsl:with-param name="index" select="$index+1" />
				<xsl:with-param name="columns" select="$columns" />
				<xsl:with-param name="cols" select="$cols" />
				<xsl:with-param name="runningwidth" 
					select="$runningwidth+$colwidth" />
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="$runningwidth" />
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<!-- thead -->

<xsl:template match="thead">
	<xsl:apply-templates />
</xsl:template>

<!-- tbody -->

<xsl:template match="tbody">
		<xsl:apply-templates />
</xsl:template>

<!-- row -->

<xsl:template match="row">
	<xsl:value-of select="$newline"/>
	<xsl:element name="tr">
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- entry -->

<xsl:template match="entry">
	<xsl:value-of select="$newline"/>

	<xsl:variable name="celltype">
		<xsl:choose>
			<xsl:when test = "ancestor::thead">th</xsl:when>
			<xsl:otherwise>td</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>

	<xsl:element name="{$celltype}">
		<xsl:choose>
		<xsl:when test = "@valign">
			<xsl:attribute name="valign">
				<xsl:value-of select="@valign"/>
			</xsl:attribute>
		</xsl:when>
		<xsl:otherwise>
			<xsl:attribute name="valign">top</xsl:attribute>
		</xsl:otherwise>
	</xsl:choose>
		
		<xsl:choose>
			<xsl:when test = "@align">
				<xsl:attribute name="align">
					<xsl:value-of select="@align"/>
				</xsl:attribute>
			</xsl:when>
			<xsl:otherwise>
				<xsl:choose>
					<xsl:when test = "ancestor::thead">
						<xsl:attribute name="align">center</xsl:attribute>
					</xsl:when>
					<xsl:otherwise>
						<xsl:attribute name="align">left</xsl:attribute>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>

		<xsl:if test="@morerows">
			<xsl:attribute name="rowspan">
				<xsl:value-of select="@morerows + 1"/>
			</xsl:attribute>
		</xsl:if>

		<xsl:if test="@nameend">
			<xsl:attribute name="colspan">
				<xsl:value-of select="@nameend - @namest + 1"/>
			</xsl:attribute>
		</xsl:if>
		
		<xsl:attribute name="class">
			<xsl:if test="ancestor::callout">
				<xsl:text>c</xsl:text>
			</xsl:if>
			<xsl:text>t_cell</xsl:text>
		</xsl:attribute>

<xsl:variable name="styles">
<xsl:choose>
	<xsl:when test="ancestor::table/@frame='all'">
		<xsl:choose>
			<xsl:when test="not(@border-top = '0')">
				<xsl:if test="count(../../preceding-sibling::thead) = 0 and count(../preceding-sibling::row) = 0">
						<xsl:text>border-top-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-top-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="not(@border-right = '0')">
				<xsl:if test="@colname = ancestor::tgroup/@cols">
						<xsl:text>border-right-width:2px;</xsl:text>
				</xsl:if>
				<xsl:if test="@nameend = ancestor::tgroup/@cols">
						<xsl:text>border-right-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-right-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="not(@border-bottom = '0')">
				<xsl:if test="ancestor::tbody and count(../following-sibling::row) = 0 or count(../following-sibling::row) = @morerows">
						<xsl:text>border-bottom-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-bottom-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="not(@border-left = '0')">
				<xsl:if test="@colname = '1' or @namest = '1'">
						<xsl:text>border-left-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-left-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:when>
<!--	<xsl:when test="ancestor::table/@frame='none'"> -->
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@border-top = '1'">
				<xsl:if test="count(../../preceding-sibling::thead) = 0 and count(../preceding-sibling::row) = 0">
						<xsl:text>border-top-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-top-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="@border-right = '1'">
				<xsl:if test="@colname = ancestor::tgroup/@cols">
						<xsl:text>border-right-width:2px;</xsl:text>
				</xsl:if>
				<xsl:if test="@nameend = ancestor::tgroup/@cols">
						<xsl:text>border-right-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-right-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="@border-bottom = '1'">
				<xsl:if test="ancestor::tbody and count(../following-sibling::row) = 0 or count(../following-sibling::row) = @morerows">
						<xsl:text>border-bottom-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-bottom-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="@border-left = '1'">
				<xsl:if test="@colname = '1' or @namest = '1'">
						<xsl:text>border-left-width:2px;</xsl:text>
				</xsl:if>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>border-left-width:0px;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	<!-- </xsl:when> -->
	</xsl:otherwise>
</xsl:choose>
	<xsl:if test="ancestor::thead and ancestor::table/@frame = 'all'">
		<xsl:if test="@border-top = '0' or @border-left = '0' or @border-right = '0'">
			<xsl:if test="normalize-space(.) = ''">
					<xsl:text>background-color:white;</xsl:text>
			</xsl:if>
		</xsl:if>
	</xsl:if>
	<!-- Add style to stop symbol and text breaking in Firefox -->
	<xsl:if test="ancestor::callout or ancestor::callout-l">
		<xsl:if test="count(.//symbol)!=0 and string-length(.//*)&lt;16">
				<xsl:text>white-space:pre;</xsl:text>
		</xsl:if>
	</xsl:if>
</xsl:variable>


		
		<xsl:if test="$styles != ''">
			<xsl:attribute name="style">
				<xsl:value-of select="$styles"/>
			</xsl:attribute>
		</xsl:if>
		
		
			<xsl:apply-templates />

	<xsl:if test="normalize-space(.) = ''">
		<xsl:text>&#160;</xsl:text>
	</xsl:if>

	</xsl:element>
</xsl:template>


<xsl:template match="entry/ptxt">
	<xsl:variable name="sst">
		<xsl:choose>
			<xsl:when test="ancestor::servinfo[@svcinfotypenbr='11' and @svcinfoqualnbr='S']">
				<xsl:choose>
					<xsl:when test="string(number(substring(text(), 1, 5)))='NaN'">0</xsl:when>
					<xsl:otherwise>1</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:otherwise>0</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:choose>
		<xsl:when test="$sst='1'">
			<xsl:element name="a">
				<xsl:attribute name="class">toollink</xsl:attribute>
				<xsl:attribute name="href">
					<xsl:text>javascript: showTool('</xsl:text>
					<xsl:value-of select="translate(text(),'&#8211;','-')"/>
					<xsl:text>')</xsl:text>
				</xsl:attribute>
				<xsl:apply-templates select="text()"/>
			</xsl:element>
		</xsl:when>
		<xsl:otherwise>
			<xsl:apply-templates />
			<xsl:choose>
				<xsl:when test="ancestor::table[@tabletype='tool']">
					<xsl:if test="name(following-sibling::*[1])='ptxt' and normalize-space(following-sibling::*[1]) = '' and count(following-sibling::*[1]/intxreftitleoff)!='0'">
						<br/>
					</xsl:if>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="normalize-space(.) = ''">
						<xsl:text>&#160;</xsl:text>
					</xsl:if>
					<xsl:if test="following-sibling::ptxt">
						<br/>
					</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<!-- PL -->
<!-- attention1 -->

<xsl:template match="attention1">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">warning</xsl:attribute>
		<img class="attenmark" src="../../icon/attenmark.gif" width="16px" border="0"/>
		<xsl:call-template name="getUI_strWarning">
			<xsl:with-param name="lang" select="$UI_lang"/>
		</xsl:call-template>
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="style">margin-left:16px;</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
	</xsl:element>
</xsl:template>

<!-- attention2 -->

<xsl:template match="attention2">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">caution</xsl:attribute>
		<img class="attenmark" src="../../icon/attenmark.gif" width="16px" border="0"/>
		<xsl:call-template name="getUI_strCaution">
			<xsl:with-param name="lang" select="$UI_lang"/>
		</xsl:call-template>
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="style">margin-left:16px;</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
	</xsl:element>
</xsl:template>

<!-- attention3 -->

<xsl:template match="attention3">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">note</xsl:attribute>
		<xsl:call-template name="getUI_strNote">
			<xsl:with-param name="lang" select="$UI_lang"/>
		</xsl:call-template>
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="style">margin-left:16px;</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
	</xsl:element>
</xsl:template>

<!-- attention4 -->

<xsl:template match="attention4">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">notice</xsl:attribute>
		<xsl:element name="div">
			<xsl:attribute name="style">font-style:italic;</xsl:attribute>
			<xsl:call-template name="getUI_strNotice">
				<xsl:with-param name="lang" select="$UI_lang"/>
			</xsl:call-template>
		</xsl:element>
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="style">margin-left:16px;</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
	</xsl:element>
</xsl:template>


<!-- steps -->
<!-- s1 -->

<xsl:template match="s1">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">s1</xsl:attribute>
			<xsl:element name="span">
				<xsl:attribute name="class">s1num</xsl:attribute>
				<xsl:call-template name="countS1">
					<xsl:with-param name="current" select="1"/>
					<xsl:with-param name="offset" select="0"/>
				</xsl:call-template>
				<xsl:text>)</xsl:text>
			</xsl:element>
			<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
			<xsl:apply-templates select="paragroup|ptxt|list1|torque|spec|spec-sdm|materials|servicetool|figure|deflist|table|attention1|attention2|attention3|attention4|s2"/>
	</xsl:element>
</xsl:template>

<xsl:template match="s1/ptxt">
	<xsl:apply-templates />
	<xsl:if test="following-sibling::ptxt">
		<br/>
	</xsl:if>
</xsl:template>

<xsl:template name="countS1">
	<xsl:param name="current"/>
	<xsl:param name="offset"/>
	<xsl:choose>
		<xsl:when test="count(preceding-sibling::*) = $offset">
			<xsl:value-of select="$current - $offset"/>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) = 'title'">
			<xsl:value-of select="$current - $offset"/>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) = 'attention1' or name(preceding-sibling::*[$current]) = 'attention2' or name(preceding-sibling::*[$current]) = 'attention3' or name(preceding-sibling::*[$current]) = 'attention4' or name(preceding-sibling::*[$current]) = 'figure' or name(preceding-sibling::*[$current]) = 'ptxt'">
			<xsl:value-of select="$current - $offset"/>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) = 's1'">
			<xsl:call-template name="countS1">
				<xsl:with-param name="current" select="$current + 1"/>
				<xsl:with-param name="offset" select="$offset"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) != 's1'">
			<xsl:call-template name="countS1">
				<xsl:with-param name="current" select="$current + 1"/>
				<xsl:with-param name="offset" select="$offset + 1"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="$current - $offset"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<!-- s2 -->

<xsl:template match="s2">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">s2</xsl:attribute>
			<xsl:element name="span">
				<xsl:attribute name="class">s2num</xsl:attribute>
				<xsl:call-template name="countS2">
					<xsl:with-param name="current" select="1"/>
					<xsl:with-param name="offset" select="0"/>
				</xsl:call-template>
				<xsl:text>)</xsl:text>
			</xsl:element>
			<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
			<xsl:apply-templates select="paragroup|ptxt|list1|torque|spec|spec-sdm|materials|servicetool|figure|deflist|table|attention1|attention2|attention3|attention4|s3"/>
	</xsl:element>
</xsl:template>

<xsl:template match="s2/ptxt">
	<xsl:apply-templates />
	<br/>
</xsl:template>

<xsl:template name="countS2">
	<xsl:param name="current"/>
	<xsl:param name="offset"/>
	<xsl:choose>
		<xsl:when test="name(preceding-sibling::*[$current]) = 'attention1' or name(preceding-sibling::*[$current]) = 'attention2' or name(preceding-sibling::*[$current]) = 'attention3' or name(preceding-sibling::*[$current]) = 'attention4' or name(preceding-sibling::*[$current]) = 'figure' or name(preceding-sibling::*[$current]) = 'ptxt'">
			<xsl:number value="$current - $offset" format="a"/>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) = 's2'">
			<xsl:call-template name="countS2">
				<xsl:with-param name="current" select="$current + 1"/>
				<xsl:with-param name="offset" select="$offset"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) != 's2'">
			<xsl:call-template name="countS2">
				<xsl:with-param name="current" select="$current + 1"/>
				<xsl:with-param name="offset" select="$offset + 1"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:number value="$current - $offset" format="a"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>

<!-- s3 -->

<xsl:template match="s3">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">s3</xsl:attribute>
			<xsl:element name="span">
				<xsl:attribute name="class">s3num</xsl:attribute>
				<xsl:call-template name="countS3">
					<xsl:with-param name="current" select="1"/>
					<xsl:with-param name="offset" select="0"/>
				</xsl:call-template>
				<xsl:text>)</xsl:text>
			</xsl:element>
			<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
			<xsl:apply-templates select="paragroup|ptxt|list1|torque|spec|spec-sdm|materials|servicetool|figure|deflist|table|attention1|attention2|attention3|attention4"/>
	</xsl:element>
</xsl:template>

<xsl:template match="s3/ptxt">
	<xsl:apply-templates />
	<br/>
</xsl:template>

<xsl:template name="countS3">
	<xsl:param name="current"/>
	<xsl:param name="offset"/>
	<xsl:choose>
		<xsl:when test="name(preceding-sibling::*[$current]) = 'attention1' or name(preceding-sibling::*[$current]) = 'attention2' or name(preceding-sibling::*[$current]) = 'attention3' or name(preceding-sibling::*[$current]) = 'attention4' or name(preceding-sibling::*[$current]) = 'figure' or name(preceding-sibling::*[$current]) = 'ptxt'">
			<xsl:number value="$current - $offset" format="i"/>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) = 's3'">
			<xsl:call-template name="countS3">
				<xsl:with-param name="current" select="$current + 1"/>
				<xsl:with-param name="offset" select="$offset"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:when test="name(preceding-sibling::*[$current]) != 's3'">
			<xsl:call-template name="countS3">
				<xsl:with-param name="current" select="$current + 1"/>
				<xsl:with-param name="offset" select="$offset + 1"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:number value="$current - $offset" format="i"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<!-- list -->
<!-- list1 -->

<xsl:template match="list1">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">list</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<xsl:template match="list1/item">
	<xsl:element name="span">
		<xsl:attribute name="class">listnum</xsl:attribute>
		<xsl:choose>
			<xsl:when test = "../@type='unordered'">
				<xsl:text>&#8226;</xsl:text>
			</xsl:when>
			<xsl:when test = "../@type='ordered'">
				<xsl:number level="single" from="list1" count="item" format="1."/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>&#8226;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
	<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
	<xsl:apply-templates />
</xsl:template>

<!-- list2 -->

<xsl:template match="list2">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">list</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<xsl:template match="list2/item">
	<xsl:element name="span">
		<xsl:attribute name="class">listnum</xsl:attribute>
		<xsl:choose>
			<xsl:when test = "../@type='unordered'">
				<xsl:text>&#8212;</xsl:text>
			</xsl:when>
			<xsl:when test = "../@type='ordered'">
				<xsl:number level="single" from="list1" count="item" format="a."/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>&#8212;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
	<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
	<xsl:apply-templates />
</xsl:template>


<!-- list3 -->

<xsl:template match="list3">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">list</xsl:attribute>
			<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<xsl:template match="list3/item">
	<xsl:element name="span">
		<xsl:attribute name="class">listnum</xsl:attribute>
		<xsl:choose>
			<xsl:when test = "../@type='unordered'">
				<xsl:text>&#8212;</xsl:text>
			</xsl:when>
			<xsl:when test = "../@type='ordered'">
				<xsl:number level="single" from="list1" count="item" format="i."/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>&#8212;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
	<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
	<xsl:apply-templates />
</xsl:template>


<!-- item -->

<xsl:template match="item">
	<xsl:apply-templates />
</xsl:template>


<xsl:template match="item/ptxt">
	<xsl:apply-templates />
	<br/>
</xsl:template>


<!-- diag -->

<xsl:template match="diag">
	<xsl:value-of select="$newline"/>
	<xsl:choose>
		<xsl:when test = "@type='condition'">
	<table width="100%" class="diagcond">
		<xsl:attribute name="id">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
		<tr>
			<th width="30%">
				<xsl:call-template name="getUI_strCondition">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
			<th width="35%">
				<xsl:call-template name="getUI_strPosCause">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
			<th width="35%">
				<xsl:call-template name="getUI_strCondAction">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
			</tr>
			<xsl:for-each select="action">
	<xsl:value-of select="$newline"/>
				<xsl:variable name="these-conds"
	select="key('kDistinctCondActions',generate-id(preceding-sibling::condition[1]))"/>
				<tr>
					<xsl:if test="generate-id() = generate-id($these-conds)">
						<td class="cond" align="left" valign="top" rowspan="{count($these-conds)}">
							<xsl:apply-templates select="preceding-sibling::condition[1]"/>
						</td>
					</xsl:if>
					<xsl:if test="name(preceding-sibling::*[1]) = 'ps'">
						<xsl:variable name="total_actions">
							<xsl:choose>
								<xsl:when test="name(following-sibling::*[1]) = 'action'">
									<xsl:call-template name="countPsActions">
										<xsl:with-param name="current" select="1"/>
										<xsl:with-param name="offset" select="0"/>
									</xsl:call-template>
								</xsl:when>
								<xsl:otherwise>1</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<td class="ps" align="left" valign="top">
							<xsl:if test="$total_actions != 1">
								<xsl:attribute name="rowspan">
									<xsl:value-of select="$total_actions"/>
								</xsl:attribute>
							</xsl:if>
							<xsl:apply-templates select="preceding-sibling::*[1]"/>
						</td>
					</xsl:if>
					<td class="action" align="left" valign="top">
						<xsl:apply-templates />
					</td>
				</tr>
			</xsl:for-each>
		</table>
		<br/>
		</xsl:when>
		<xsl:when test = "@type='test'">
		<table width="98%" class="diagtest" cellspacing="0px">
		<xsl:attribute name="id">
			<xsl:value-of select="@id"/>
		</xsl:attribute>
	<xsl:value-of select="$newline"/>
		<tr>
			<th width="50px">
				<xsl:call-template name="getUI_strStep">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
			<th width="45%">
				<xsl:call-template name="getUI_strTestAction">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
			<th width="25%">
				<xsl:call-template name="getUI_strYes">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
			<th width="25%">
				<xsl:call-template name="getUI_strNo">
					<xsl:with-param name="lang" select="$UI_lang"/>
				</xsl:call-template>
			</th>
		</tr>
		<xsl:apply-templates select="testgroup"/>
		</table>
		</xsl:when>
		<xsl:otherwise>
		Diag type not specified.<br/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<xsl:template name="countPsActions">
	<xsl:param name="current"/>
	<xsl:choose>
		<xsl:when test="name(following-sibling::*[$current + 1]) = 'action'">
			<xsl:call-template name="countPsActions">
				<xsl:with-param name="current" select="$current + 1"/>
			</xsl:call-template>
		</xsl:when>
		<xsl:otherwise>
			<xsl:value-of select="$current + 1"/>
		</xsl:otherwise>
	</xsl:choose>
</xsl:template>


<!-- testgroup -->

<xsl:template match="testgroup">
	<xsl:value-of select="$newline"/>
	<xsl:element name="tr">
	<xsl:value-of select="$newline"/>
		<xsl:element name="td">
			<xsl:attribute name="class">teststepnum</xsl:attribute>
			<xsl:attribute name="id">
				<xsl:value-of select="@id"/>
			</xsl:attribute>
			<xsl:number level="single" from="diag" count="testgroup" format="1"/>
		</xsl:element>
	<xsl:value-of select="$newline"/>
		<xsl:element name="td">
			<xsl:attribute name="class">testaction</xsl:attribute>
			<xsl:apply-templates select="title|s1|paragroup|ptxt|list1|testfigure|deflist|torque|spec|spec-sdm|materials|servicetool|test1|question" />
		</xsl:element>
	<xsl:value-of select="$newline"/>
		<xsl:element name="td">
			<xsl:attribute name="class">testyes</xsl:attribute>
			<xsl:apply-templates select="action[1]"/>
		</xsl:element>
	<xsl:value-of select="$newline"/>
		<xsl:element name="td">
			<xsl:attribute name="class">testno</xsl:attribute>
			<xsl:apply-templates select="action[2]"/>
		</xsl:element>
	</xsl:element>
</xsl:template>

<!-- teststeps -->
<!-- test1 -->

<xsl:template match="test1">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">test1</xsl:attribute>
			<xsl:element name="span">
				<xsl:attribute name="class">test1num</xsl:attribute>
				<xsl:number level="single" count="test1" format="1)"/>
			</xsl:element>
	<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
		<xsl:choose>
			<xsl:when test="name(*[1]) = 'paragroup'">
				<xsl:apply-templates select="paragroup[1]/ptxt[1]"/>
				<xsl:value-of select="$newline"/>
				<xsl:element name="div">
					<xsl:attribute name="class">paragroup</xsl:attribute>
					<xsl:apply-templates select="paragroup/title|paragroup/figure|paragroup/torque|paragroup/spec|paragroup/materials|paragroup/servicetool|paragroup/attention1|paragroup/attention2|paragroup/attention3|paragroup/attention4|paragroup/ptxt[count(preceding-sibling::*) &gt; 0]"/>
				</xsl:element>
				<xsl:apply-templates select="torque|spec|spec-sdm|materials|servicetool|paragroup[count(preceding-sibling::paragroup) &gt; 0]|ptxt|testfigure|list1|test2"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates select="torque|spec|spec-sdm|materials|servicetool|paragroup|ptxt|testfigure|list1|test2"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
</xsl:template>

<xsl:template match="test1/ptxt">
	<xsl:apply-templates />
	<xsl:if test="following-sibling::ptxt">
		<br/>
	</xsl:if>
</xsl:template>

<xsl:template match="test1/paragroup[count(preceding-sibling::*) = 0]/ptxt[count(preceding-sibling::*) = 0]">
	<xsl:apply-templates />
	<xsl:if test="following-sibling::ptxt">
		<br/>
	</xsl:if>
</xsl:template>

<!-- test2 -->

<xsl:template match="test2">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">test2</xsl:attribute>
			<xsl:element name="span">
				<xsl:attribute name="class">test2num</xsl:attribute>
				<xsl:number level="single" count="test2" format="a)"/>
			</xsl:element>
			<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
			<xsl:apply-templates select="torque|spec|spec-sdm|materials|servicetool|paragroup|ptxt|testfigure|list1|test3"/>
	</xsl:element>
</xsl:template>

<xsl:template match="test2/ptxt">
	<xsl:apply-templates />
	<xsl:if test="following-sibling::ptxt">
		<br/>
	</xsl:if>
</xsl:template>

<!-- test3 -->

<xsl:template match="test3">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">test2</xsl:attribute>
			<xsl:element name="span">
				<xsl:attribute name="class">s2num</xsl:attribute>
				<xsl:number level="single" count="test3" format="i)"/>
			</xsl:element>
		<xsl:if test="$UI_lang = 'jp'"><xsl:text>&#160;</xsl:text></xsl:if>
			<xsl:apply-templates select="torque|spec|spec-sdm|materials|servicetool|paragroup|ptxt|testfigure|list1"/>
	</xsl:element>
</xsl:template>

<xsl:template match="test3/ptxt">
	<xsl:apply-templates />
	<xsl:if test="following-sibling::ptxt">
		<br/>
	</xsl:if>
</xsl:template>

<!-- question -->

<xsl:template match="question">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">question</xsl:attribute>
			<xsl:apply-templates select="text()|emph|sub|sup|intxref|intxrefpoff|intxreftitleoff|intxreftitleoff1|symbol|link"/>
	</xsl:element>
</xsl:template>

<!-- action -->

<xsl:template match="action">
	<xsl:apply-templates />
</xsl:template>

<!-- deflist -->

<xsl:template match="deflist">
	<xsl:value-of select="$newline"/>
	<table class="deflist">
	<tr><td colspan="2" class="deflistborder">.</td></tr>
	<xsl:for-each select="term">
		<tr>
			<td class="term" width="15%">
				<xsl:attribute name="id">
					<xsl:value-of select="@id"/>
				</xsl:attribute>
				<xsl:apply-templates select="text()|emph|sub|sup|intxref|intxrefpoff|intxreftitleoff|intxreftitleoff1|symbol"/>
			</td>
			<td class="def">
				<xsl:apply-templates select="following-sibling::def[1]"/>
			</td>
		</tr>
		<tr><td colspan="2" class="deflistborder">.</td></tr>
	</xsl:for-each>
	</table>
</xsl:template>

<xsl:template match="def/ptxt">
	<xsl:apply-templates />
	<br/>
</xsl:template>


<!-- decoration -->
<!-- sub -->

<xsl:template match="sub">
	<xsl:element name="sub">
		<xsl:attribute name="class">sub</xsl:attribute>
		<xsl:value-of select="normalize-space(.)"/>
	</xsl:element>
</xsl:template>

<!-- sup -->

<xsl:template match="sup">
	<xsl:element name="sup">
		<xsl:attribute name="class">sup</xsl:attribute>
		<xsl:value-of select="normalize-space(.)"/>
	</xsl:element>
</xsl:template>

<!-- emph -->

<xsl:template match="emph">
	<xsl:element name="span">
		<xsl:attribute name="class">
			<xsl:choose>
				<xsl:when test="@etype">
					<xsl:value-of select="@etype"/>
				</xsl:when>
				<xsl:otherwise>bold</xsl:otherwise>
			</xsl:choose>
		</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- links -->

<xsl:template match="intxref">
	<xsl:variable name="target">
		<xsl:value-of select="@refid"/>
	</xsl:variable>
	<xsl:element name="a">
		<xsl:attribute name="href">
			<xsl:text>javascript: xref('</xsl:text>
			<xsl:value-of select="@refid"/>
			<xsl:text>')</xsl:text>
		</xsl:attribute>
		<xsl:choose>
			<xsl:when test = "text()">
				<xsl:value-of select="normalize-space(.)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="document('webdocstructure.xml', .)//servinfo[@id = $target]/@title"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
</xsl:template>

<xsl:template match="intxrefpoff">
	<xsl:variable name="target">
		<xsl:value-of select="@refid"/>
	</xsl:variable>
	<xsl:element name="a">
		<xsl:attribute name="class">poff</xsl:attribute>
		<xsl:attribute name="href">
			<xsl:text>javascript: xref('</xsl:text>
			<xsl:value-of select="@refid"/>
			<xsl:text>')</xsl:text>
		</xsl:attribute>

		<xsl:call-template name="getUI_strReference">
			<xsl:with-param name="lang" select="$UI_lang"/>
		</xsl:call-template>
		<xsl:choose>
			<xsl:when test = "text()">
				<xsl:value-of select="normalize-space(.)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="document('webdocstructure.xml', .)//servinfo[@id = $target]/@title"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
</xsl:template>

<xsl:template match="intxreftitleoff|intxreftitleoff1">
	<xsl:element name="a">
		<xsl:attribute name="class">titleoff</xsl:attribute>
		<xsl:attribute name="href">
			<xsl:text>javascript: xref('</xsl:text>
			<xsl:value-of select="@refid"/>
			<xsl:text>')</xsl:text>
		</xsl:attribute>
		<img src="../../icon/intxreftitleoff.png" alt="icon"/>
		<xsl:choose>
			<xsl:when test = "name(following-sibling::*[1])='intxreftitleoff' or name(following-sibling::*[1])='intxreftitleoff1'">
				<xsl:text> </xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>&#160;</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:element>
</xsl:template>

<xsl:template match="text()">
<!-- the method used here is to remove the return characters in the text nodes of the instance data, which are treated as whitespace in the transformation and subsequently displayed as a single space in the browser. -->
	<xsl:variable name="txtstring"><xsl:value-of select="."/></xsl:variable>
<xsl:choose>
	<xsl:when test = "system-property('xsl:vendor')='Transformiix'">
<xsl:variable name="ffCR"><xsl:text>
</xsl:text></xsl:variable>
		<xsl:value-of select="translate($txtstring, $ffCR, '')"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:if test="normalize-space($txtstring)=''"><xsl:text>&#160;</xsl:text></xsl:if>
		<xsl:variable name="CR">&#x000D;&#x000A;</xsl:variable>
		<xsl:value-of select="translate($txtstring, $CR, '')"/>
	</xsl:otherwise>
</xsl:choose>
</xsl:template>

<!-- New tags added November 2006 -->

<!-- poff --><!-- not displayed -->

<xsl:template match="poff">
</xsl:template>

<!-- scantool -->

<xsl:template match="scantool">
	<xsl:value-of select="$newline"/>
<xsl:element name="div">
	<xsl:attribute name="class">servinfosub</xsl:attribute>
		<xsl:apply-templates />
</xsl:element>
</xsl:template>

<!-- scantool-title -->

<xsl:template match="scantool-title">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">scantooltitle</xsl:attribute>
		<xsl:apply-templates select="text()"/>
	</xsl:element>
</xsl:template>

<!-- spec-sdm -->

<xsl:template match="spec-sdm">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">spec-sdm</xsl:attribute>
		<xsl:if test="@sdmid">
			<xsl:attribute name="id">
				<xsl:value-of select="@sdmid"/>
			</xsl:attribute>
		</xsl:if>
		<xsl:element name="div">
			<xsl:apply-templates select="sdm-title|sdm-part|sdm-model" />
		</xsl:element>
		<xsl:apply-templates select="sdm1" />
	</xsl:element>
</xsl:template>

<!-- sdm-title -->

<xsl:template match="sdm-title">
	<xsl:value-of select="$newline"/>
	<xsl:element name="span">
		<xsl:attribute name="class">sdm-title</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- sdm-part -->

<xsl:template match="sdm-part">
	<xsl:value-of select="$newline"/>
	<xsl:element name="span">
		<xsl:text> </xsl:text>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- sdm-model -->

<xsl:template match="sdm-model">
	<xsl:value-of select="$newline"/>
	<xsl:element name="span">
		<xsl:text> (</xsl:text>
		<xsl:apply-templates />
		<xsl:text>)</xsl:text>
	</xsl:element>
</xsl:template>

<!-- sdm1 -->

<xsl:template match="sdm1">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">sdm1</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- sdm2 -->

<xsl:template match="sdm2">
	<xsl:value-of select="$newline"/>
	<xsl:element name="div">
		<xsl:attribute name="class">sdm2</xsl:attribute>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- sdm-condition -->

<xsl:template match="sdm-condition">
	<xsl:value-of select="$newline"/>
	<xsl:if test="parent::sdm2">
		<xsl:element name="span">
			<xsl:attribute name="class">sdm2mark</xsl:attribute>
			<xsl:choose>
			<xsl:when test="./text()='&#10;'">
				<xsl:text></xsl:text>
			</xsl:when>
			<xsl:when test="./text()!=''">
				<xsl:text>&#8226;</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text></xsl:text>
			</xsl:otherwise>
			</xsl:choose>
		</xsl:element>
	</xsl:if>
	<xsl:element name="span">
		<xsl:apply-templates />
		<xsl:text>:</xsl:text>
	</xsl:element>
</xsl:template>

<!-- sdm-value -->

<xsl:template match="sdm-value">
	<xsl:value-of select="$newline"/>
	<xsl:element name="span">
		<xsl:text> </xsl:text>
		<xsl:apply-templates />
	</xsl:element>
</xsl:template>

<!-- sdm-ptxt -->

<xsl:template match="sdm-ptxt">
</xsl:template>

<!-- sdm1/ptxt|sdm2/ptxt -->

<xsl:template match="sdm1/ptxt|sdm2/ptxt">
	<xsl:value-of select="$newline"/>
	<xsl:element name="span">
		<xsl:text> (</xsl:text>
		<xsl:apply-templates />
		<xsl:text>)</xsl:text>
	</xsl:element>
</xsl:template>




</xsl:stylesheet>




