#!/bin/bash
# AI Snip 3.6 – erzeugt das komplette Android-Projekt im Ordner "aisnip".
# Entwickelt von Mishka Rockheart.
set -e
rm -rf aisnip
mkdir -p aisnip
cd aisnip

mkdir -p "$(dirname "NEUES.md")"
cat > 'NEUES.md' <<'AISNIP_EOF'
## Neu in AI Snip 3.6 – Scans, Fotos & schlanke Antwortleiste

- 📷 **Neuer Reiter „Scans“:** Zeitungsartikel, Screenshots oder Briefe fotografieren – AI Snip erkennt den Text auf dem Handy (ML Kit) und fasst ihn zusammen. Auch über „Teilen → AI Snip“ (kein zusätzliches Symbol) und per App-Symbol lange drücken → „Scannen“.
- ✂ **Zuschneiden mit Auto-Erkennung:** Der Artikel wird im Foto gefunden (ohne Menüs, Werbung, Nachbarartikel). Ecken mit Lupe ziehen, schräge Fotos werden entzerrt, ☀ macht Papierfotos lesbarer. Mehrere Seiten möglich.
- 📰 **Artikel oder 📄 Dokument:** Artikel wie im Feed – mit „🔎 Im Netz suchen“ (Google News, aufklappbare Unterkarten, ⚖ Vergleich Foto ↔ online). Dokumente: das Wichtigste, Fristen direkt in den Kalender.
- 🖼 **Collage & Galerie:** Mehrere Fotos im Artikel erscheinen als Collage; Kachel antippen macht sie groß. 🔍 öffnet die Vollbild-Galerie mit Bilderleiste, Zoom und Doppeltipp für Vollbild allein. Einstellung „Artikelfotos“ (Standard: nur im WLAN).
- 📸 **Feed-Bilder:** Fehlt ein Titelbild, nimmt der Feed das erste passende Foto aus dem Artikeltext.
- 💬 **Schlanke Antwortleiste:** Nur noch Feld (✨ Vorschläge darin) und eine Knopfreihe – die Knöpfe gleiten beim Hochscrollen und bei offener Tastatur weg. Deutlich mehr Platz für den Chat.

## Neu in AI Snip 3.5

- 🔁 **Keine Wiederholungen mehr:** Neue Zusammenfassungen nennen jede Aussage nur einmal – oben die Kernaussage (bei Überblicken nur die Themen), dann nur Neues, am Ende eine Einordnung statt Wiederholung. Der Stil „Gemischt“ hängt keine doppelten Kernpunkte mehr an.
- ▶ **Vorlesen oben:** ▶/⏸ direkt neben dem Aufklapp-Pfeil bei Chat-Zusammenfassung, News-Überblick und Verlauf sowie oben im Artikel – auch zugeklappt.
- ⚙ Neuer Schalter: „Auf einen Blick“ beim Vorlesen überspringen (für ältere Zusammenfassungen).

## Neu in AI Snip 3.4.1

- ❤️ **Herz zum Umschalten:** Im Feed zeigt das Herz den echten Zustand (auch nach Neustart). Rot antippen entfernt den Artikel wieder aus Gemerkt – auch aus einem Paket.
- 💛 **Schon einmal gemerkt:** Leeres Herz mit gelbem Rand.
- Im Artikel lässt sich „Gemerkt“ ebenfalls wieder entfernen.

## Neu in AI Snip 3.4 – Überblick-Pakete

- 📚 **Pakete im Gemerkt-Reiter:** Bis zu 10 ungelesene gemerkte Artikel werden zusammengefasst, gelten dann als gelesen und klappen mit dem Überblick in eine Karte. „Weitere zusammenfassen“ macht das nächste Paket.
- 🔊 **Zwei Vorlese-Arten:** „▶ Gesamtüberblick“ (eine Zusammenfassung über alle Pakete) und „▶ Einzeln“ (jede Artikel-Zusammenfassung nacheinander, ⏩ = nächster Artikel). Dieselben Knöpfe auf jeder Paketkarte – nur für das Paket.
- ↩ Pakete lassen sich löschen (wischen) oder wieder auflösen.

## Neu in AI Snip 3.3.1

- 🎯 **Richtiger Clip:** Bei WDR, ARD-Mediathek und tagesschau liest AI Snip den Player der Seite aus – jede Karte spielt ihren eigenen Beitrag statt der ganzen Sendung. Titel und Bild kommen von der Seite.
- 🧭 **Kein falsches Video mehr:** Mehrere Videos auf einer Seite und unklar, welches gemeint ist? Dann öffnet sich die Seite im Browser.
- 🧩 **Doppel-Schutz:** Zwei Karten, die zum selben Video oder zur selben Seite führen, werden zu einer Karte (📰 2 Quellen).

## Neu in AI Snip 3.3

- 🎬 **Neuer Video-Player (ExoPlayer):** Kein Hänger und kein Rücksprung mehr beim Wechsel zu Feed, Mini-Player oder Vollbild. Besseres Puffern, auch Streams (Mediatheken).
- 📺 **Auflösung wählbar:** „HD ▾“ im Player – Auto, 1080p, 720p, 480p, 360p, Wechsel ohne Neustart. Standard getrennt für WLAN und mobil (Einstellungen → 🎬 Video-Player).
- 🌊 **Weiches Auf- und Zuklappen:** Chats, Zusammenfassungen, Originaltext, Feed-Optionen, Suche und Einstellungen gleiten flott auf statt zu springen, Pfeile drehen mit.
- ✨ **Player geht sanft:** ✕ lässt die Leiste nach unten gleiten und den Ton ausklingen; der Inhalt rückt weich nach.

## Neu in AI Snip 3.2

- 🌐 **Echte Websuche im Artikel-Chat:** Mit „Web“ sucht die KI wirklich im Netz (nicht nur im Artikel) und nennt Quellen – jetzt auch kostenlos über Groq. Klappt es nirgends, gibt es trotzdem eine Antwort mit Hinweis.
- ⏳ **Viel seltener Anfragelimits:** Nachfragen schicken nur Zusammenfassung + passende Absätze (~⅔ weniger Tokens), bei Limit wird sofort gewechselt, pausierte Anbieter werden übersprungen.
- ⚡ **Anbieter-Chip überall:** zeigt, wer gerade arbeitet – antippen zum schnellen Wechseln, mit Restzeit bei Limits. Bei Limit-Fehlern: „Zu … wechseln & nochmal“.

## Neu in AI Snip 3.1 – schöner lesen

- 🎨 **Farbstile** Rosé, Salbei, Lavendel und Mokka – hell und dunkel, mit warmen Tönen statt kaltem Blau.
- 🍃 **Automatisch nach Jahreszeit:** Frühling Salbei, Sommer Rosé, Herbst Mokka, Winter Lavendel (änderbar).
- 🌊 **Hintergründe mit Tiefe:** Wellen, Lichtpunkte, Hügel, Kreise – bewegen sich beim Scrollen leicht mit.
- 📖 **Buchschrift** für Titel und Lesetext, rundere Karten, Pastell-Chips.
- ✨ **Verzierungen:** Begrüßung mit Namen, Zweig-Ornament, Initiale, Zitat-Schmuck, Eckverzierungen, Zier-Trennlinien, Jahreszeiten-Deko (gerade: Schneeflocken und Advents-Sterne) und eine kleine Belohnung bei „Alles gelesen“.
- ↑ **Sprungpfeil im Feed** mit Zahl der neuen Artikel.
- Alles unter Einstellungen → Aussehen, mit Live-Vorschau.

## Neu in AI Snip 3.0 – der neue Video-Player

- 🎬 **Steuerung direkt auf dem Video** (antippen = ein/aus): ⏪ ▶ ⏩, Zeitleiste, Tempo, ⛶ Vollbild, ▣ Bild-im-Bild.
- 👆 **Gesten wie bei PipePipe:** Doppeltippen ±10 s (weiter tippen = 20 s, 30 s …), rechts wischen = Lautstärke, links = Helligkeit, gedrückt halten = 2×, nach unten wischen = Mini-Player.
- 📺 **Mini-Player** über den Reitern – weiter im Feed stöbern, antippen holt das Video zurück.
- ▶ **Nach ✕ weiterschauen:** großes ▶ auf dem Startbild, die Stelle bleibt gemerkt. Roter Fortschrittsbalken auf der Feed-Karte.
- ⚙ **Player-Einstellungen** direkt im Player – jede Funktion einzeln abschaltbar.

## Neu in AI Snip 2.9

- 💬 **Lange Chats:** Antwortfeld und Knöpfe liegen fest unten – immer erreichbar. ⤒/⤓ springen zu Anfang und Ende, gezeigt werden die letzten 20 Nachrichten („ältere anzeigen“ holt mehr).
- 📷 **Fotos richtig zugeordnet:** Keine alten Fotos mehr an neuen Nachrichten. Fehlt ein Foto oder Video, führt eine Kachel direkt in den Messenger.
- 🧹 **Gelesene Chats** werden standardmäßig nach 1 Stunde gelöscht (einstellbar).
- 📷 **„Mit Bild holen“** statt „Abonnieren“ – und keine Doppel mehr aus Google News und direktem Feed.
- 🏷 **Themen genauer:** Fachseiten (z. B. GaloppOnline, kicker, heise) bestimmen das Thema, die KI sieht zusätzlich die Quelle.

## Neu in AI Snip 2.8

- 🔓 **Bezahlartikel-Filter deutlich zuverlässiger:** Artikel von Verlagen mit Abo-Angebot werden vor dem Anzeigen kurz geprüft – Bezahlartikel blitzen nicht mehr auf. Kürzel wie (k+), RN+, WAZ+ werden erkannt, Seiten mit Bezahlschranke lernt die App dazu.
- ▶ **Videos:** Videoseiten werden erkannt und direkt in AI Snip abgespielt – statt „Kein Artikeltext gefunden“.
- ⟳ **Fortschritt im Aktualisieren-Knopf** („25/26“), Symbole enger – nichts verdeckt mehr die Anzeige.
- ⬆ **Updates schneller bemerkt:** Prüfung beim Zurückholen der App und alle 6 Stunden mit Benachrichtigung.

## Neu in AI Snip 2.8

- 🔓 **Bezahlartikel-Filter deutlich zuverlässiger:** Artikel von Verlagen mit Abo-Angebot werden vor dem Anzeigen kurz geprüft – Bezahlartikel blitzen nicht mehr auf. Kürzel wie (k+), RN+, WAZ+ werden erkannt, Seiten mit Bezahlschranke lernt die App dazu.
- ▶ **Videos:** Videoseiten werden erkannt und direkt in AI Snip abgespielt – statt „Kein Artikeltext gefunden“.
- ⟳ **Fortschritt im Aktualisieren-Knopf** („25/26“), Symbole enger – nichts verdeckt mehr die Anzeige.
- ⬆ **Updates schneller bemerkt:** Prüfung beim Zurückholen der App und alle 6 Stunden mit Benachrichtigung.

## Neu in AI Snip 2.7

- 🔓 **Ohne Bezahlartikel:** hervorgehobener Schalter im Feed. SPIEGEL+, Z+, BILDplus, WELTplus & Co. werden gar nicht erst aufgenommen – spart Bilder, KI und Speicher. Ausschalten holt die der letzten 24 Stunden zurück.
- 📍 **Aufklappen springt zu den neuen Nachrichten** – die Trennlinie steht oben, direkt weiterlesen.
- 🔤 **Nachrichtentext kräftiger**, Ungelesenes halbfett.
- ⟳ **Kein Ladekreis mehr** beim Aktualisieren – nur noch die schmale Anzeige unter der Uhr.

## Neu in AI Snip 2.6.2

- 🛠 **Keine zweite Gruppe „com.whatsapp“ mehr:** Android verriet den App-Namen manchmal nicht – jetzt wird er zuverlässig ermittelt. Bereits getrennte Nachrichten werden beim Start wieder in den richtigen Chat einsortiert.

## Neu in AI Snip 2.6.1

- 🛠 **Doppelte Chat-Karten behoben:** WhatsApp schreibt „(10 Nachrichten)“ mit unsichtbaren Sonderzeichen – die werden jetzt erkannt. Vorhandene Doppel werden beim Start zusammengeführt.

## Neu in AI Snip 2.6

- 🗂 **Keine doppelten Chats mehr:** WhatsApp-Gruppen mit „(9 Nachrichten)“ im Namen werden zu einer Karte zusammengeführt – auch die vorhandenen.
- 🚫 **System-Meldungen ausgefiltert** („Überprüfe auf neue Nachrichten“, „WhatsApp Web ist aktiv“ …).
- ✓ **Aufklappen = gelesen:** Chat wird blass, rutscht nach unten, die Android-Benachrichtigung verschwindet.
- 🧹 **Gelesene Chats löschen:** Sofort, nach 24 h (Standard), 3 Tagen oder Nie – Einstellungen → Speicher.
- 👁 **Optional auch im Messenger gelesen** (blaue Haken) – pro App unter Apps & Chats.
- ⌨️ **Tastatur verdeckt das Antwortfeld nicht mehr.**
- 🎨 **Kräftigere Akzente** – auch bei blassen Samsung-Farben gut erkennbar.
- 🪄 **Titelleiste gleitet ohne Ruckeln weg** – die Karten bleiben ruhig stehen.
AISNIP_EOF

mkdir -p "$(dirname "VERSION")"
cat > 'VERSION' <<'AISNIP_EOF'
3.6
AISNIP_EOF

mkdir -p "$(dirname "app/build.gradle.kts")"
cat > 'app/build.gradle.kts' <<'AISNIP_EOF'
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

val runNr = (System.getenv("GITHUB_RUN_NUMBER") ?: "1").toInt()
val appVersion = rootProject.file("VERSION").readText().trim()
val repo = System.getenv("GITHUB_REPOSITORY") ?: ""
val ks = rootProject.file("release.jks")

android {
    namespace = "com.mishkarockheart.aisnip"
    compileSdk = 35
    defaultConfig {
        applicationId = "com.mishkarockheart.aisnip"
        minSdk = 31
        targetSdk = 35
        versionCode = runNr
        versionName = appVersion
        buildConfigField("String", "REPO", "\"$repo\"")
    }
    signingConfigs {
        create("release") {
            if (ks.exists()) {
                storeFile = ks
                storePassword = "Njz6MwDCxiNr3TAXtGRO"
                keyAlias = "aisnip"
                keyPassword = "Njz6MwDCxiNr3TAXtGRO"
            }
        }
    }
    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = if (ks.exists()) signingConfigs.getByName("release") else signingConfigs.getByName("debug")
        }
    }
    buildFeatures {
        compose = true
        buildConfig = true
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }
}

dependencies {
    implementation(platform("androidx.compose:compose-bom:2024.12.01"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.material:material-icons-core")
    implementation("androidx.activity:activity-compose:1.9.3")
    implementation("androidx.core:core-ktx:1.15.0")
    implementation("androidx.fragment:fragment-ktx:1.8.5")
    implementation("androidx.biometric:biometric:1.1.0")
    implementation("androidx.work:work-runtime-ktx:2.9.1")
    implementation("io.coil-kt:coil-compose:2.7.0")
    implementation("androidx.media:media:1.7.0")
    implementation("androidx.media3:media3-exoplayer:1.4.1")
    implementation("androidx.media3:media3-exoplayer-hls:1.4.1")
    // 3.6: Texterkennung auf dem Handy (Modell kommt über die Google-Play-Dienste – App bleibt klein)
    implementation("com.google.android.gms:play-services-mlkit-text-recognition:19.0.1")
    implementation("androidx.emoji2:emoji2-emojipicker:1.5.0")
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/AndroidManifest.xml")"
cat > 'app/src/main/AndroidManifest.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.USE_BIOMETRIC" />
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK" />
    <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.VIBRATE" />
    <uses-permission android:name="android.permission.READ_CONTACTS" />

    <queries>
        <intent>
            <action android:name="android.intent.action.TTS_SERVICE" />
        </intent>
        <!-- App-Namen (WhatsApp statt com.whatsapp) zuverlässig lesen -->
        <intent>
            <action android:name="android.intent.action.MAIN" />
            <category android:name="android.intent.category.LAUNCHER" />
        </intent>
        <package android:name="com.whatsapp" />
        <package android:name="com.whatsapp.w4b" />
        <package android:name="org.telegram.messenger" />
        <package android:name="org.thoughtcrime.securesms" />
        <package android:name="ch.threema.app" />
        <package android:name="com.facebook.orca" />
        <package android:name="com.discord" />
        <package android:name="com.google.android.apps.messaging" />
        <package android:name="com.samsung.android.messaging" />
    </queries>

    <application
        android:name=".App"
        android:allowBackup="false"
        android:icon="@mipmap/ic_launcher"
        android:label="AI Snip"
        android:supportsRtl="true"
        android:theme="@style/Theme.AISnip">

        <activity
            android:name=".MainActivity"
            android:configChanges="orientation|screenSize|screenLayout|smallestScreenSize|keyboardHidden|keyboard|navigation"
            android:exported="true"
            android:launchMode="singleTop"
            android:resizeableActivity="true"
            android:supportsPictureInPicture="true"
            android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
            <meta-data
                android:name="android.app.shortcuts"
                android:resource="@xml/shortcuts" />
        </activity>

        <activity
            android:name=".ShareActivity"
            android:configChanges="orientation|screenSize|screenLayout|smallestScreenSize|keyboardHidden|keyboard|navigation"
            android:exported="true"
            android:excludeFromRecents="true"
            android:label="AI Snip"
            android:taskAffinity=""
            android:theme="@style/Theme.AISnip.Overlay"
            android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.SEND" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:mimeType="text/plain" />
                <data android:mimeType="image/*" />
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.SEND_MULTIPLE" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:mimeType="image/*" />
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.PROCESS_TEXT" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:mimeType="text/plain" />
            </intent-filter>
        </activity>

        <!-- Texterkennung: Modell gleich bei der Installation über die Play-Dienste laden -->
        <meta-data
            android:name="com.google.mlkit.vision.DEPENDENCIES"
            android:value="ocr" />

        <provider
            android:name="androidx.core.content.FileProvider"
            android:authorities="com.mishkarockheart.aisnip.dateien"
            android:exported="false"
            android:grantUriPermissions="true">
            <meta-data
                android:name="android.support.FILE_PROVIDER_PATHS"
                android:resource="@xml/dateien" />
        </provider>

        <service
            android:name=".Listener"
            android:exported="true"
            android:label="AI Snip"
            android:permission="android.permission.BIND_NOTIFICATION_LISTENER_SERVICE">
            <intent-filter>
                <action android:name="android.service.notification.NotificationListenerService" />
            </intent-filter>
        </service>

        <service
            android:name=".SendeHelfer"
            android:exported="false"
            android:label="@string/sendehelfer_name"
            android:permission="android.permission.BIND_ACCESSIBILITY_SERVICE">
            <intent-filter>
                <action android:name="android.accessibilityservice.AccessibilityService" />
            </intent-filter>
            <meta-data
                android:name="android.accessibilityservice"
                android:resource="@xml/sendehelfer" />
        </service>

        <receiver
            android:name=".AlarmAktion"
            android:exported="false" />

        <receiver
            android:name=".SnipWidget"
            android:exported="false"
            android:label="AI Snip Stichwörter">
            <intent-filter>
                <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
            </intent-filter>
            <meta-data
                android:name="android.appwidget.provider"
                android:resource="@xml/snip_widget" />
        </receiver>

        <service
            android:name=".VorleseService"
            android:exported="false"
            android:foregroundServiceType="mediaPlayback" />

        <service
            android:name=".SnipTile"
            android:exported="true"
            android:icon="@drawable/ic_tile"
            android:label="AI Snip"
            android:permission="android.permission.BIND_QUICK_SETTINGS_TILE">
            <intent-filter>
                <action android:name="android.service.quicksettings.action.QS_TILE" />
            </intent-filter>
        </service>
    </application>
</manifest>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Abos.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Abos.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Checkbox
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext

/** Ein Eintrag der Abo-Warteschlange. */
data class AboEintrag(val adresse: String, val name: String, val stand: String = "wartet", val info: String = "")

/**
 * Abo-Warteschlange: Seiten werden nacheinander im Hintergrund abonniert, man kann weiterscrollen.
 * Stand: wartet → laeuft → ok / google / frage (am Ende fragen) / skip / fehler
 */
object AboSchlange {
    val eintraege = mutableStateListOf<AboEintrag>()
    /** Seiten ohne eigenen Feed, über die am Ende gesammelt gefragt wird. */
    var frage by mutableStateOf<List<AboEintrag>>(emptyList())
    private val sperre = Mutex()
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    fun stand(adresse: String): AboEintrag? = eintraege.lastOrNull { it.adresse == adresse }

    fun inArbeit(): Int = eintraege.count { it.stand == "wartet" || it.stand == "laeuft" }

    private fun setze(adresse: String, stand: String, info: String = "") {
        val i = eintraege.indexOfLast { it.adresse == adresse }
        if (i >= 0) eintraege[i] = eintraege[i].copy(stand = stand, info = info)
    }

    fun hinzu(ctx: Context, adresse: String, name: String) {
        val alt = stand(adresse)
        if (alt != null && alt.stand in setOf("wartet", "laeuft", "ok", "google")) return
        if (alt != null) eintraege.remove(alt)
        eintraege += AboEintrag(adresse, name)
        val app = ctx.applicationContext
        bereich.launch { abarbeiten(app) }
    }

    fun entfernen(e: AboEintrag) {
        eintraege.remove(e)
    }

    private suspend fun abarbeiten(ctx: Context) = sperre.withLock {
        var erfolg = false
        while (true) {
            val e = eintraege.firstOrNull { it.stand == "wartet" } ?: break
            setze(e.adresse, "laeuft")
            try {
                val n = Feeds.hinzufuegen(ctx, e.adresse, e.name)
                setze(e.adresse, "ok", n)
                erfolg = true
            } catch (f: AiFehler) {
                if (f.code == "E462") {
                    // Kein eigener Feed – je nach Einstellung über Google folgen, überspringen oder am Ende fragen
                    when (Einst.ohneFeed) {
                        "skip" -> setze(e.adresse, "skip")
                        "sammeln" -> setze(e.adresse, "frage")
                        else -> {
                            Feeds.ueberGoogle(ctx, e.adresse, e.name)
                            setze(e.adresse, "google")
                            erfolg = true
                        }
                    }
                } else {
                    setze(e.adresse, "fehler", "${f.code}: ${f.message}")
                }
            } catch (f: Exception) {
                setze(e.adresse, "fehler", fehlerText(f))
            }
        }
        val offen = eintraege.filter { it.stand == "frage" }
        if (offen.isNotEmpty()) frage = offen
        if (erfolg) {
            try {
                withContext(Dispatchers.IO) { Feeds.aktualisieren(ctx) }
            } catch (_: Exception) {
            }
        }
    }

    /** Antwort auf die Sammelfrage. */
    fun ueberGoogleFolgen(ctx: Context, auswahl: List<AboEintrag>, alle: List<AboEintrag>) {
        alle.forEach { e ->
            if (e in auswahl) {
                Feeds.ueberGoogle(ctx, e.adresse, e.name)
                setze(e.adresse, "google")
            } else setze(e.adresse, "skip")
        }
        frage = emptyList()
        if (auswahl.isNotEmpty()) bereich.launch {
            try {
                withContext(Dispatchers.IO) { Feeds.aktualisieren(ctx) }
            } catch (_: Exception) {
            }
        }
    }

    fun knopfText(e: AboEintrag?, name: String): String = when (e?.stand) {
        "wartet" -> "⏳ Wartet (Platz ${eintraege.filter { it.stand == "wartet" }.indexOf(e) + 1})"
        "laeuft" -> "⟳ Wird eingerichtet …"
        "ok" -> "✓ Kommt jetzt direkt mit Bild"
        "google" -> "✓ Über Google"
        "frage" -> "❔ Wartet auf deine Wahl"
        "skip" -> "– Übersprungen"
        "fehler" -> "✗ Nicht möglich – nochmal"
        else -> "📷 Mit Bild holen"
    }
}

/** Kleine Leiste „Abos: 2 in Arbeit“ – Tipp zeigt die Liste. */
@Composable
fun AboLeiste(modifier: Modifier = Modifier) {
    var liste by remember { mutableStateOf(false) }
    val n = AboSchlange.inArbeit()
    val zeigen = n > 0 || AboSchlange.eintraege.any { it.stand == "fehler" }
    if (zeigen) {
        Surface(
            color = MaterialTheme.colorScheme.tertiaryContainer,
            contentColor = MaterialTheme.colorScheme.onTertiaryContainer,
            shape = RoundedCornerShape(14.dp),
            modifier = modifier.clickable { liste = true }
        ) {
            Text(
                if (n > 0) "Abos: $n in Arbeit – antippen" else "Abos: Fehler – antippen",
                style = MaterialTheme.typography.labelLarge,
                modifier = Modifier.padding(horizontal = 14.dp, vertical = 8.dp)
            )
        }
    }
    if (liste) AboListe { liste = false }
    AboFrage()
}

@Composable
fun AboListe(schliessen: () -> Unit) {
    val ctx = androidx.compose.ui.platform.LocalContext.current
    AlertDialog(
        onDismissRequest = schliessen,
        title = { Text("Abo-Warteschlange") },
        text = {
            Column(Modifier.heightIn(max = 420.dp).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                if (AboSchlange.eintraege.isEmpty()) Text("Leer.")
                AboSchlange.eintraege.toList().forEach { e ->
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Column(Modifier.weight(1f)) {
                            Text(e.name, style = MaterialTheme.typography.bodyMedium)
                            Text(
                                AboSchlange.knopfText(e, e.name) + if (e.info.isNotBlank() && e.stand == "fehler") " · ${e.info}" else "",
                                style = MaterialTheme.typography.labelSmall
                            )
                        }
                        if (e.stand == "fehler") TextButton(onClick = { AboSchlange.hinzu(ctx, e.adresse, e.name) }) { Text("↻") }
                        if (e.stand !in setOf("wartet", "laeuft")) TextButton(onClick = { AboSchlange.entfernen(e) }) { Text("✕") }
                    }
                }
            }
        },
        confirmButton = { TextButton(onClick = schliessen) { Text("OK") } }
    )
}

/** Sammelfrage am Ende (Einstellung „Sammeln und am Ende fragen“). */
@Composable
fun AboFrage() {
    val ctx = androidx.compose.ui.platform.LocalContext.current
    val offen = AboSchlange.frage
    if (offen.isEmpty()) return
    val gewaehlt = remember(offen) { mutableStateListOf<AboEintrag>().apply { addAll(offen) } }
    AlertDialog(
        onDismissRequest = { AboSchlange.ueberGoogleFolgen(ctx, emptyList(), offen) },
        title = { Text("Kein eigener Feed") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text("${offen.size} Seiten haben keinen eigenen Feed. Über Google News folgen?")
                offen.forEach { e ->
                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                        Checkbox(checked = e in gewaehlt, onCheckedChange = { if (it) gewaehlt.add(e) else gewaehlt.remove(e) })
                        Text(e.name)
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = { AboSchlange.ueberGoogleFolgen(ctx, gewaehlt.toList(), offen) }) {
                Text(if (gewaehlt.size == offen.size) "Alle folgen" else "Auswahl folgen")
            }
        },
        dismissButton = { TextButton(onClick = { AboSchlange.ueberGoogleFolgen(ctx, emptyList(), offen) }) { Text("Keine") } }
    )
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Ai.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Ai.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

/** [warte]: empfohlene Wartezeit in Sekunden (0 = unbekannt, -1 = Tageslimit, Warten lohnt nicht). */
class AiFehler(val code: String, msg: String, val warte: Int = 0) : Exception(msg)

data class Ergebnis(
    val text: String,
    val tokensIn: Int,
    val tokensOut: Int,
    val kosten: Double,
    val ausCache: Boolean,
    val anzahl: Int,
    val anbieter: String = "",
    val ausweich: Boolean = false,
    val links: List<Pair<String, String>> = emptyList()
) {
    /** Kurzinfo: welcher Anbieter geantwortet hat. */
    val herkunft: String get() = if (anbieter.isEmpty()) "" else " · via " + Anbieterliste.get(anbieter).name.substringBefore(" (") + if (ausweich) " (Ausweich)" else ""
}

object Ai {

    private fun heuteStart(): Long = Calendar.getInstance().apply {
        set(Calendar.HOUR_OF_DAY, 0); set(Calendar.MINUTE, 0); set(Calendar.SECOND, 0); set(Calendar.MILLISECOND, 0)
    }.timeInMillis

    fun auswahl(ctx: Context): List<Msg> {
        val db = Db.get(ctx)
        val liste = when (Einst.zeitfilter) {
            "heute" -> db.nachrichten(seit = heuteStart())
            "seit" -> db.nachrichten(seit = Einst.letzteZusammenfassung + 1)
            else -> db.nachrichten()
        }
        return liste.take(Einst.maxNachrichten.coerceAtLeast(1)).reversed()
    }

    /** Fasst alle (oder nur die übergebenen) Chat-Nachrichten zusammen – optional mit Bildern. */
    suspend fun zusammenfassen(
        ctx: Context, profil: Profil, nur: List<Msg>? = null, kurz: Boolean = false, gesamt: Boolean = false
    ): Ergebnis = withContext(Dispatchers.IO) {
        if (!listenerAktiv(ctx)) DevLog.log("E100", "Benachrichtigungs-Zugriff ist nicht aktiv")
        val msgs = nur?.sortedBy { it.ts }?.takeLast(Einst.maxNachrichten.coerceAtLeast(1)) ?: auswahl(ctx)
        if (msgs.isEmpty()) throw AiFehler("E400", "Keine Nachrichten im gewählten Zeitraum")

        val mitBildern = Einst.bilderAnKi
        val bildMsgs = if (mitBildern) msgs.filter { it.bild.isNotBlank() }.takeLast(4) else emptyList()
        val bilder = bildMsgs.mapNotNull { ChatBilder.fuerKi(it.bild) }
        val system = profil.anweisung + "\n\n" + stilZeile() + (if (kurz) "\n" + LAENGEN["kurz"] else "") +
            "\nAntworte ausschließlich auf ${Einst.sprache}." +
            (if (bilder.isNotEmpty()) "\nDie angehängten Bilder gehören zu den mit [Foto n] markierten Nachrichten – beziehe sie ein." else "")
        val fmt = SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY)
        val user = "Fasse diese Nachrichten zusammen:\n\n" + msgs.joinToString("\n") { m ->
            val nr = bildMsgs.indexOf(m)
            "[${fmt.format(Date(m.ts))}] ${m.app} / ${m.chat} – ${m.sender}: ${m.text}" + if (nr >= 0) " [Foto ${nr + 1}]" else ""
        }

        val cacheKey = sha("${Einst.anbieter}|${Einst.modell()}|$system|$mitBildern|" + msgs.joinToString(",") { it.id.toString() })
        val cacheId = profil.id + if (nur != null && !gesamt) "_" + sha(msgs.first().chat).take(8) else ""
        val c = Einst.cache(cacheId)
        if (c != null && c.first == cacheKey) {
            return@withContext Ergebnis(c.second, 0, 0, 0.0, true, msgs.size)
        }

        val r = anfrage(system, user, bilder)
        Einst.setCache(cacheId, cacheKey, r.text)
        if (nur == null || gesamt) Einst.letzteZusammenfassung = msgs.maxOf { it.ts }
        r.copy(anzahl = msgs.size)
    }

    /** Artikel-Chat: Fragen zum Artikel und weiterführende Recherche (optional mit Websuche). */
    suspend fun chat(
        a: ArtikelText, verlauf: List<ChatNachricht>, frage: String, web: Boolean, zusammenfassung: String = ""
    ): Ergebnis = withContext(Dispatchers.IO) {
        // Schlank: Zusammenfassung + die passendsten Artikel-Absätze statt des ganzen Artikels (spart ~2/3 der Tokens)
        val kontext = buildString {
            if (zusammenfassung.isNotBlank()) append("Zusammenfassung:\n").append(zusammenfassung.take(2_500)).append("\n\n")
            append("Passende Auszüge aus dem Artikel:\n").append(auszug(a.text, frage, if (web) 1_800 else if (zusammenfassung.isBlank()) 5_000 else 3_000))
        }
        val nachrichten = verlauf.takeLast(6).map { (if (it.rolle == "user") "user" else "assistant") to it.text.take(1_200) } + ("user" to frage)
        fun system(mitWeb: Boolean) = (
            if (mitWeb) "Du bist ein Recherche-Assistent mit Websuche. Für diese Frage MUSST du im Web suchen und die Antwort auf aktuelle " +
                "Webquellen stützen – nicht nur auf den Artikel. Der Artikel unten ist nur Hintergrund. Nenne die Quellen mit Link. "
            else "Du bist ein Recherche-Assistent. Grundlage ist der unten stehende Artikel. Beantworte Fragen dazu und ergänze mit deinem Wissen. "
            ) +
            "Beginne JEDE Antwort mit genau einem Marker: [Artikel], wenn die Antwort aus dem Artikel stammt, [Wissen], wenn sie aus " +
            "deinem Allgemeinwissen stammt, oder [Web], wenn sie aus der Websuche stammt. " +
            "Bei umstrittenen Themen stelle die unterschiedlichen Sichtweisen fair und mit Quellen dar. " +
            "Antworte in kurzen Absätzen, Wichtiges **fett**." + sprachZeile() +
            "\n\nArtikel „${a.titel}“ (${a.quelle}):\n$kontext"
        if (!web) return@withContext mitAusweich(false) { id -> rufe(id, system(false), nachrichten, emptyList(), false) }
        try {
            mitAusweich(true) { id -> rufe(id, system(true), nachrichten, emptyList(), true) }
        } catch (e: AiFehler) {
            if (e.code !in setOf("E202", "E203", "E230", "E300", "E204")) throw e
            // Websuche nirgends möglich → trotzdem antworten, mit klarem Hinweis
            val r = mitAusweich(false) { id -> rufe(id, system(false), nachrichten, emptyList(), false) }
            r.copy(text = "⚠ *Ohne Websuche (${e.message?.substringBefore(" (")}) – Antwort aus Artikel und KI-Wissen.*\n\n" + r.text)
        }
    }

    /** Die zur Frage passendsten Absätze des Artikels (Anfang immer dabei), in Originalreihenfolge. */
    private fun auszug(text: String, frage: String, max: Int): String {
        if (text.length <= max) return text
        val absaetze = text.split(Regex("\n\\s*\n|\n")).map { it.trim() }.filter { it.length > 30 }
        if (absaetze.isEmpty()) return text.take(max)
        val woerter = frage.lowercase().split(Regex("[^\\p{L}\\p{N}]+")).filter { it.length >= 4 }.map { it.take(6) }.toSet()
        val wertung = absaetze.mapIndexed { i, p ->
            val l = p.lowercase()
            i to (woerter.count { l.contains(it) } * 10 + (if (i == 0) 5 else 0))
        }.sortedByDescending { it.second }
        val wahl = mutableSetOf<Int>()
        var laenge = 0
        for ((i, _) in wertung) {
            if (laenge + absaetze[i].length > max && wahl.isNotEmpty()) continue
            wahl += i
            laenge += absaetze[i].length
            if (laenge >= max) break
        }
        return wahl.sorted().joinToString("\n\n") { absaetze[it] }.take(max)
    }

    /** Groq sucht über „browser_search“ – nur mit den GPT-OSS-Modellen. */
    private val WEB_FAEHIG = setOf("gemini", "claude", "groq")

    /**
     * Führt einen Aufruf beim gewählten Anbieter aus – bei Limit/Überlastung/Verbindungsfehler automatisch beim nächsten
     * Anbieter der Ausweich-Reihenfolge. Mit [nurWeb] nur Anbieter mit Websuche (Gemini, Claude).
     */
    private val ausweichBereit = ThreadLocal<Boolean>()

    /** Fehler für HTTP 429 – mit Wartezeit aus Retry-After oder der Fehlermeldung. */
    fun limitFehler(retryAfter: String?, body: String): AiFehler {
        val tag = Regex("per ?day|PerDay|daily", RegexOption.IGNORE_CASE).containsMatchIn(body)
        if (tag) return AiFehler("E202", "Tageslimit des Anbieters erreicht (HTTP 429) – morgen wieder frei, oder einen Ausweich-Anbieter einrichten", -1)
        val sek = retryAfter?.trim()?.toDoubleOrNull()
            ?: Regex("\"retryDelay\"\\s*:\\s*\"(\\d+(?:\\.\\d+)?)s\"").find(body)?.groupValues?.get(1)?.toDoubleOrNull()
            ?: Regex("try again in (\\d+(?:\\.\\d+)?)\\s*s", RegexOption.IGNORE_CASE).find(body)?.groupValues?.get(1)?.toDoubleOrNull()
            ?: 0.0
        return AiFehler("E202", "Anfragelimit erreicht oder kein Guthaben (HTTP 429)", kotlin.math.ceil(sek).toInt())
    }

    /** Wartet sichtbar (Countdown in [Live.warteSek]). */
    private fun warten(sek: Int) {
        try {
            for (s in sek downTo 1) {
                Live.warteSek = s
                Thread.sleep(1000)
            }
        } finally {
            Live.warteSek = 0
        }
    }

    private fun mitAusweich(nurWeb: Boolean = false, aufruf: (String) -> Ergebnis): Ergebnis {
        val erster = Einst.anbieter
        val kandidaten = if (Einst.ausweichAn || nurWeb) (listOf(erster) + Einst.reihenfolge()).distinct() else listOf(erster)
        val alle = kandidaten.filter { Einst.bereit(it) && (!nurWeb || it in WEB_FAEHIG) }
        if (alle.isEmpty()) {
            throw if (nurWeb) AiFehler("E230", "Die Websuche braucht einen Key für Groq, Google Gemini oder Claude (Einstellungen)")
            else AiFehler("E200", "Kein API-Key für ${Anbieterliste.get(erster).name} hinterlegt (Einstellungen)")
        }
        // Anbieter in der Limit-Pause überspringen – außer es bleibt sonst keiner
        val frei = alle.filter { AiStatus.restSek(it) <= 0 }
        if (frei.isEmpty()) {
            val n = alle.minBy { AiStatus.restSek(it) }
            throw AiFehler("E202", "${Anbieterliste.get(n).name.substringBefore(" (")} am Limit – wieder frei in ${AiStatus.restText(n)}", AiStatus.restSek(n).toInt())
        }
        val nutzbar = frei
        var letzter: AiFehler? = null
        for ((nr, id) in nutzbar.withIndex()) {
            // Gibt es noch einen Ausweich-Anbieter, wird bei Anfragelimit nicht gewartet, sondern sofort gewechselt
            ausweichBereit.set((Einst.ausweichAn || nurWeb) && nr < nutzbar.lastIndex)
            val bezahlt = Einst.preisIn(id) > 0f || Einst.preisOut(id) > 0f
            if (bezahlt && Einst.limitAn && Einst.ausgabenAktuell() >= Einst.limitBetrag) {
                letzter = AiFehler("E204", "Monatliches Kostenlimit von ${Einst.limitBetrag} $ erreicht")
                continue
            }
            try {
                AiStatus.aktiv = id
                val r = aufruf(id)
                val kosten = r.tokensIn / 1_000_000.0 * Einst.preisIn(id) + r.tokensOut / 1_000_000.0 * Einst.preisOut(id)
                if (kosten > 0) Einst.addAusgaben(kosten)
                return r.copy(kosten = kosten, anbieter = id, ausweich = id != erster)
            } catch (e: AiFehler) {
                if (e.code == "E202") AiStatus.pause(id, e.warte)
                // Fehlermeldung nennt den Anbieter („Groq: Anfragelimit …“)
                val name = Anbieterliste.get(id).name.substringBefore(" (")
                letzter = if (e.message?.startsWith(name) == true) e else AiFehler(e.code, "$name: ${e.message}", e.warte)
                val weiter = e.code in setOf("E202", "E203", "E300", "E204")
                if (!weiter || (!Einst.ausweichAn && !nurWeb)) throw letzter
                DevLog.log("E220", "Anbieter $name fällt aus (${e.code}) – versuche nächsten")
            } finally {
                AiStatus.aktiv = ""
            }
        }
        throw letzter ?: AiFehler("E203", "Kein Anbieter erreichbar")
    }

    /** Drei kurze Antwortvorschläge für einen Chat (je eine Zeile). */
    fun antwortVorschlaege(verlauf: String): List<String> {
        val r = anfrage(
            "Du hilfst beim Antworten in einem privaten Chat. Schlage genau 3 kurze, natürliche Antworten vor, " +
                "die zum Ton und Inhalt passen – aus Sicht von „Ich“. Gib NUR die 3 Antworten aus, jede in einer eigenen Zeile, " +
                "ohne Nummerierung, ohne Anführungszeichen. Emojis nur, wenn sie zum Chat passen." + sprachZeile(),
            "Chatverlauf:\n$verlauf"
        )
        return r.text.lines().map { it.trim().trim('-', '•', '*', '"', '„', '“').replace(Regex("^\\d+[.)]\\s*"), "").trim() }
            .filter { it.isNotBlank() }.take(3)
    }

    /** Ordnet nummerierte Schlagzeilen je einem Thema zu. Rückgabe: Index → Thema. */
    fun themenEinordnen(titel: List<String>, themen: List<String>): Map<Int, String> {
        val r = anfrage(
            "Ordne jede nummerierte Schlagzeile genau einem dieser Themen zu: ${themen.joinToString(", ")}. " +
                "Passt keines, nimm „${Themen.SONST}“. Antworte NUR mit Zeilen im Format „Nummer: Thema“, ohne weiteren Text.",
            titel.mapIndexed { i, t -> "${i + 1}. $t" }.joinToString("\n")
        )
        val out = mutableMapOf<Int, String>()
        val muster = Regex("^\\D*?(\\d+)\\s*[.):\\]]*\\s*[:\\-–]?\\s*(.+)$")
        for (z in r.text.lines()) {
            val m = muster.find(z.trim()) ?: continue
            val i = (m.groupValues[1].toIntOrNull() ?: continue) - 1
            val t = m.groupValues[2].trim().trim('*', '"', '„', '“', '.', ' ')
            val treffer = themen.firstOrNull { it.equals(t, true) }
                ?: themen.firstOrNull { t.contains(it, true) || (t.length >= 4 && it.contains(t, true)) }
                ?: Themen.SONST
            if (i in titel.indices) out[i] = treffer
        }
        return out
    }

    /** Vergleicht mehrere Berichte zur selben Meldung. */
    suspend fun vergleichen(berichte: List<Pair<String, String>>): Ergebnis = withContext(Dispatchers.IO) {
        anfrage(
            "Mehrere Medien berichten über dieselbe Meldung. Vergleiche die Berichte knapp: " +
                "'## Worüber alle berichten' (2–3 Sätze), '## Unterschiede' (je Quelle: was betont, weggelassen oder anders bewertet wird), " +
                "'## Einordnung' (Tonfall/Wertung je Quelle in einem Satz). Nenne die Quellen fett. Keine Erfindungen." + sprachZeile(),
            berichte.joinToString("\n\n") { (q, t) -> "### $q\n${t.take(5000)}" }
        )
    }

    /** Morgen-Briefing aus Schlagzeilen, Regionen und ungelesenen Chats. */
    suspend fun briefing(schlagzeilen: String, chats: String): Ergebnis = withContext(Dispatchers.IO) {
        anfrage(
            "Erstelle ein kurzes Morgen-Briefing zum Vorlesen. Beginne mit '## Top 5' – die 5 wichtigsten Themen aus den Schlagzeilen, " +
                "je ein Satz mit Quelle in Klammern (gleiche Themen zusammenfassen, Regionales mit 📍 kennzeichnen). " +
                "Dann '## Deine Chats' – in 1–3 Sätzen, wer was geschrieben hat (nur wenn Chats vorhanden, sonst weglassen). " +
                "Keine Einleitung, kein Fazit." + sprachZeile(),
            "Schlagzeilen:\n$schlagzeilen\n\nUngelesene Chats:\n${chats.ifBlank { "(keine)" }}"
        )
    }

    /** Beantwortet eine Frage zur App anhand des Hilfetexts. */
    suspend fun hilfeFrage(frage: String, hilfe: String): Ergebnis = withContext(Dispatchers.IO) {
        anfrage(
            "Du bist der Hilfe-Assistent der Android-App „AI Snip“. Antworte auf Deutsch, kurz und konkret, " +
                "in einfachen Schritten für Einsteiger. Nutze nur den folgenden Hilfetext. Steht die Antwort nicht darin, " +
                "sag das ehrlich und nenne den nächstbesten Weg (z. B. Entwickler-Bereich → Bericht kopieren).\n\n=== Hilfetext ===\n$hilfe",
            frage
        )
    }

    private fun anfrage(system: String, user: String, bilder: List<ByteArray> = emptyList()): Ergebnis =
        mitAusweich { id -> rufe(id, system, listOf("user" to user), bilder, false) }

    private fun basisUrl(id: String): String =
        (if (id == "eigen") Einst.eigenUrl else Anbieterliste.get(id).basis).trim().trimEnd('/')

    private fun rufe(id: String, system: String, nachrichten: List<Pair<String, String>>, bilder: List<ByteArray>, web: Boolean): Ergebnis {
        val a = Anbieterliste.get(id)
        val key = Einst.key(id)
        val modell = Einst.modellVon(id)
        if (modell.isBlank()) throw AiFehler("E206", "Kein Modell für ${a.name} eingetragen")
        return when (a.typ) {
            "gemini" -> gemini(key, modell, system, nachrichten, bilder, web)
            "claude" -> claude(key, modell, system, nachrichten, bilder, web)
            else -> openaiKompatibel(
                basisUrl(id), key,
                // Websuche bei Groq nur mit GPT-OSS
                if (web && id == "groq" && !modell.contains("gpt-oss")) "openai/gpt-oss-120b" else modell,
                system, nachrichten, if (id == "openai") bilder else emptyList(), a.name, web && id == "groq"
            )
        }
    }

    private fun b64(b: ByteArray): String = android.util.Base64.encodeToString(b, android.util.Base64.NO_WRAP)

    /** Gegen Wiederholungen – beim Vorlesen fällt jede Doppelung sofort auf. */
    const val KEINE_WDH = " WICHTIG – keine Wiederholungen: Jede Information, Zahl und Aussage kommt im ganzen Text genau einmal vor. " +
        "Der Hauptteil bringt nur, was in 'Auf einen Blick' noch nicht steht. Das Fazit fasst nichts zusammen, sondern ordnet ein " +
        "(was bedeutet das, wie geht es weiter). Keine Sätze wie 'Wie bereits erwähnt' oder 'Zusammenfassend'."

    /** Für Überblicke über mehrere Artikel: oben nur die Themen, Details nur einmal im Hauptteil. */
    const val BLICK_THEMEN = "Unter '## Auf einen Blick' nur die Themen als kurze Stichwortliste (je ein '- ' mit 2–5 Wörtern, ohne Details, ohne Zahlen)."

    val LAENGEN = mapOf(
        "kurz" to "Halte dich sehr kurz: insgesamt höchstens 90 Wörter – 'Auf einen Blick' mit einem Satz, höchstens 3 weitere Punkte mit neuen Fakten und das Fazit.",
        "mittel" to "Umfang: insgesamt etwa 150 bis 250 Wörter.",
        "lang" to "Umfang: ausführlich, etwa 400 bis 600 Wörter, mit allen wichtigen Fakten, Zahlen und Zitaten."
    )

    fun stilZeile(stil: String = Einst.stil): String {
        val anfang = "Formatiere mit Markdown. Beginne mit der Überschrift '## Auf einen Blick' und genau einem Satz Kernaussage. "
        val ende = "Hebe wichtige Zahlen, Namen und Begriffe mit **fett** hervor. Schließe mit '## Fazit' und einem einzigen Satz Einordnung." + KEINE_WDH
        return "\n" + anfang + when (stil) {
            "fliess" -> "Danach 2–4 Abschnitte, jeweils mit '## Zwischenüberschrift' und kurzen Absätzen Fließtext – keine Aufzählungen. "
            "punkte" -> "Danach 2–4 Abschnitte, jeweils mit '## Zwischenüberschrift' und 2–4 Stichpunkten ('- '). "
            else -> "Danach 1–3 Abschnitte mit '## Zwischenüberschrift' und kurzen Absätzen Fließtext; einzelne Zahlen und Fakten dürfen als Stichpunkte ('- ') im Abschnitt stehen, aber nicht noch einmal gesammelt am Ende. "
        } + ende
    }

    private fun sprachZeile() = "\nAntworte ausschließlich auf ${Einst.sprache}."

    suspend fun artikel(ctx: Context, a: ArtikelText, profil: Profil, laenge: String): Ergebnis = withContext(Dispatchers.IO) {
        val quelle = a.url.ifEmpty { sha(a.text) }
        val schluessel = sha("art|$quelle|$laenge|${Einst.stil}|${profil.anweisung}|${Einst.anbieter}|${Einst.modell()}|${Einst.sprache}")
        val db = Db.get(ctx)
        val alt = db.verlaufHole(schluessel)
        if (alt != null) return@withContext Ergebnis(alt.text, 0, 0, 0.0, true, 1)
        val system = profil.anweisung + "\n\n" + stilZeile() + "\n" + (LAENGEN[laenge] ?: "") + sprachZeile() +
            (if (a.paywall) "\nEs liegt vermutlich nur der Anfang des Artikels vor (Bezahlschranke). Weise kurz darauf hin." else "")
        val user = "Titel: ${a.titel}\nQuelle: ${a.quelle}\n\n${a.text}"
        val r = anfrage(system, user)
        db.verlaufSpeichere(schluessel, a.url, a.titel, a.quelle.ifEmpty { "Markierter Text" }, r.text)
        r.copy(anzahl = 1)
    }

    suspend fun frage(a: ArtikelText, frage: String): Ergebnis = withContext(Dispatchers.IO) {
        val system = "Beantworte die Frage ausschließlich anhand des Artikels. " +
            "Steht die Antwort nicht im Artikel, sage das ehrlich. Antworte knapp in kurzen Absätzen, wichtige Begriffe **fett**." + sprachZeile()
        anfrage(system, "Artikel „${a.titel}“:\n${a.text}\n\nFrage: $frage")
    }

    /**
     * Überblick-Paket aus bis zu 10 ungelesenen gemerkten Artikeln: jeder Artikel bekommt eine Kurz-Zusammenfassung,
     * daraus entsteht der gemeinsame Überblick. Die Artikel gelten danach als gelesen.
     */
    suspend fun paketErstellen(ctx: Context, stand: (String) -> Unit): Ergebnis = withContext(Dispatchers.IO) {
        val db = Db.get(ctx)
        val liste = db.merkliste().take(10)
        if (liste.isEmpty()) throw AiFehler("E400", "Keine ungelesenen gemerkten Artikel")
        val artikel = mutableListOf<PaketArtikel>()
        val texte = mutableListOf<String>()
        var fehlgeschlagen = 0
        var letzter: Ergebnis? = null
        liste.forEachIndexed { i, m ->
            stand("Artikel ${i + 1} von ${liste.size} …")
            var zf = ""
            var titel = m.titel
            var quelle = m.quelle
            try {
                val a = ArtikelLeser.lade(m.url)
                if (a.titel.isNotBlank()) titel = a.titel
                if (a.quelle.isNotBlank()) quelle = a.quelle
                zf = try {
                    artikel(ctx, a, Einst.artikelProfil(), "kurz").also { letzter = it }.text
                } catch (e: Exception) {
                    DevLog.log("E450", "Kurz-Zusammenfassung fehlgeschlagen: ${m.url}", e)
                    ""
                }
                texte += "### $titel ($quelle)\n" + zf.ifBlank { a.text.take(2500) }
            } catch (e: Exception) {
                fehlgeschlagen++
                texte += "### $titel ($quelle)\n[Text nicht ladbar – nur Titel bekannt]"
            }
            artikel += PaketArtikel(m.url, titel, quelle, m.bild, zf)
            db.gelesen(m.url)
        }
        stand("Überblick wird geschrieben …")
        val system = Einst.artikelProfil().anweisung + "\n\nErstelle einen Überblick über die folgenden Artikel. " +
            "Nutze für jedes Thema eine '## Überschrift' mit kurzen Absätzen, nenne die Quelle in Klammern. " +
            "Beginne mit '## Auf einen Blick'. " + BLICK_THEMEN + " Schließe mit '## Fazit' (ein Satz Einordnung). " +
            "Wichtige Zahlen und Namen **fett**." + KEINE_WDH + sprachZeile()
        val r = anfrage(system, texte.joinToString("\n\n"))
        if (fehlgeschlagen > 0) DevLog.log("E450", "$fehlgeschlagen gemerkte Artikel nicht ladbar")
        db.paketSpeichern(r.text, artikel)
        val titel = "Überblick " + SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY).format(Date())
        db.verlaufSpeichere(sha("tg|" + System.currentTimeMillis()), "", titel, "${liste.size} gemerkte Artikel", r.text)
        r.copy(anzahl = liste.size, anbieter = r.anbieter.ifBlank { letzter?.anbieter ?: "" })
    }

    /** Ergebnis einer Scan-Auswertung. */
    data class ScanAuswertung(val typ: String, val titel: String, val quelle: String, val datum: String, val fristen: List<String>, val zf: String)

    /**
     * Wertet per Texterkennung gelesenen Text aus: erkennt Artikel oder Dokument, Titel, Quelle, Datum (und Fristen)
     * und schreibt die Zusammenfassung. [typ]: artikel | dokument (vom Nutzer gewählt bzw. vorgeschlagen).
     */
    suspend fun scanAuswerten(text: String, typ: String): ScanAuswertung = withContext(Dispatchers.IO) {
        val art = if (typ == "dokument")
            "Es handelt sich vermutlich um ein Dokument (Brief, Rechnung, Bescheid o. Ä.). Zusammenfassung: '## Auf einen Blick' " +
                "(ein Satz: wer will was), '## Was zu tun ist' (Stichpunkte – Fristen, Beträge und Aktenzeichen **fett**), " +
                "'## Details' (nur Wichtiges, kurz). Kein Fazit."
        else
            "Es handelt sich vermutlich um einen Artikel (Zeitung, Magazin, Website). " + Einst.artikelProfil().anweisung +
                " Formatiere mit Markdown: '## Auf einen Blick' mit genau einem Satz Kernaussage, danach 1–3 Abschnitte mit " +
                "'## Zwischenüberschrift' und kurzen Absätzen, zum Schluss '## Fazit' mit einem Satz Einordnung. Wichtiges **fett**." + KEINE_WDH
        val system = "Du bekommst Text, der per Texterkennung von Fotos gelesen wurde – er kann Lesefehler, getrennte Wörter " +
            "oder Reste von Nachbarspalten enthalten; ignoriere offensichtliche Fremdteile (Werbung, Menüs). " +
            "Antworte GENAU in diesem Format, ohne Einleitung:\n" +
            "TYP: artikel oder dokument oder text\nTITEL: Überschrift (oder ein kurzer passender Titel)\n" +
            "QUELLE: Zeitung/Website/Absender, wenn erkennbar, sonst leer\nDATUM: Datum, wenn erkennbar, sonst leer\n" +
            "FRIST: JJJJ-MM-TT | was bis dahin zu tun ist (nur bei Dokumenten, je Frist eine Zeile, sonst weglassen)\n---\n" +
            "danach die Zusammenfassung. " + art + sprachZeile()
        val r = anfrage(system, text.take(14_000))
        val roh = r.text.trim()
        val teil = roh.indexOf("\n---")
        val kopf = if (teil > 0) roh.substring(0, teil) else ""
        val zf = (if (teil > 0) roh.substring(teil + 4) else roh).trim().removePrefix("-").trim()
        fun feld(n: String) = Regex("^\\s*\\**$n\\**\\s*:\\s*(.*)$", setOf(RegexOption.IGNORE_CASE, RegexOption.MULTILINE))
            .find(kopf)?.groupValues?.get(1)?.trim()?.trim('*')?.trim() ?: ""
        val erkannt = feld("TYP").lowercase()
        val fristen = Regex("^\\s*FRIST\\s*:\\s*(.+)$", setOf(RegexOption.IGNORE_CASE, RegexOption.MULTILINE)).findAll(kopf)
            .map { it.groupValues[1].trim() }.filter { Regex("\\d{4}-\\d{2}-\\d{2}").containsMatchIn(it) }.toList()
        ScanAuswertung(
            typ = when {
                erkannt.startsWith("dok") -> "dokument"
                erkannt.startsWith("art") -> "artikel"
                erkannt.isNotBlank() -> "text"
                else -> typ
            },
            titel = feld("TITEL").ifBlank { text.lineSequence().firstOrNull { it.trim().length > 8 }?.trim()?.take(90) ?: "Scan" },
            quelle = feld("QUELLE").takeIf { !it.equals("leer", true) && it != "-" } ?: "",
            datum = feld("DATUM").takeIf { !it.equals("leer", true) && it != "-" } ?: "",
            fristen = fristen,
            zf = zf
        )
    }

    /** Eine Zusammenfassung über alle Pakete – aus deren Überblicken gebaut (schnell und günstig). */
    suspend fun gesamtUeberblick(ctx: Context, pakete: List<Paket>): Ergebnis = withContext(Dispatchers.IO) {
        if (pakete.isEmpty()) throw AiFehler("E400", "Noch keine Pakete")
        val n = pakete.sumOf { it.artikel.size }
        val system = "Fasse die folgenden Teil-Überblicke (zusammen $n Artikel) zu einem einzigen Gesamtüberblick zusammen. " +
            "Fasse gleiche Themen zusammen, sortiere nach Wichtigkeit, nutze '## Überschrift' je Thema mit kurzen Absätzen " +
            "und nenne die Quellen in Klammern. Beginne mit '## Auf einen Blick'. " + BLICK_THEMEN + " Schließe mit '## Fazit' (ein Satz Einordnung). Wichtiges **fett**." + KEINE_WDH + sprachZeile()
        val user = pakete.reversed().mapIndexed { i, p -> "# Teil ${i + 1}\n${p.text}" }.joinToString("\n\n")
        anfrage(system, user).copy(anzahl = n)
    }

    /** Überblick über Schlagzeilen aus dem Feed (nur Titel + Kurztext, daher günstig). Wird dauerhaft gespeichert. */
    suspend fun ueberblickFeed(ctx: Context, artikel: List<FeedArtikel>): Ergebnis = withContext(Dispatchers.IO) {
        val auswahl = artikel.take(60)
        if (auswahl.isEmpty()) throw AiFehler("E400", "Keine Artikel für den Überblick")
        val system = "Erstelle aus diesen nummerierten Schlagzeilen einen kompakten Nachrichtenüberblick. " +
            "Fasse gleiche Themen zusammen, sortiere nach Wichtigkeit, nutze '## Überschrift' je Themenbereich mit kurzen Absätzen " +
            "und nenne die Quellen in Klammern. Hänge an jede Themen-Überschrift die Nummern der zugehörigen Schlagzeilen " +
            "in eckigen Klammern an, z. B. '## Energiepreise [3, 12]'. Beginne mit '## Auf einen Blick' (ohne Nummern). " + BLICK_THEMEN +
            " Schließe mit '## Fazit' (ohne Nummern, ein Satz Einordnung). Wichtiges **fett**." + KEINE_WDH + sprachZeile()
        val user = auswahl.mapIndexed { i, a -> "[${i + 1}] ${a.titel} (${a.anzeige}): ${a.beschreibung.take(200)}" }.joinToString("\n")
        val r = anfrage(system, user)
        val titel = "News-Überblick " + SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY).format(Date())
        Db.get(ctx).verlaufSpeichere(sha("nf|" + System.currentTimeMillis()), "", titel, "${auswahl.size} Schlagzeilen", Md.ohneVerweise(r.text))
        Ueberblick.speichern(r.text, auswahl)
        r.copy(anzahl = auswahl.size)
    }

    private fun openaiKompatibel(
        basis: String, key: String, modell: String, system: String,
        nachrichten: List<Pair<String, String>>, bilder: List<ByteArray>, name: String, groqWeb: Boolean = false
    ): Ergebnis {
        val msgs = JSONArray().put(JSONObject().put("role", "system").put("content", system))
        nachrichten.forEachIndexed { i, (rolle, text) ->
            val letzte = i == nachrichten.lastIndex
            if (letzte && rolle == "user" && bilder.isNotEmpty()) {
                val teile = JSONArray().put(JSONObject().put("type", "text").put("text", text))
                bilder.forEach {
                    teile.put(JSONObject().put("type", "image_url").put("image_url", JSONObject().put("url", "data:image/jpeg;base64," + b64(it))))
                }
                msgs.put(JSONObject().put("role", "user").put("content", teile))
            } else {
                msgs.put(JSONObject().put("role", rolle).put("content", text))
            }
        }
        val body = JSONObject().put("model", modell).put("messages", msgs)
        if (groqWeb) {
            body.put("tools", JSONArray().put(JSONObject().put("type", "browser_search")))
            body.put("tool_choice", "required")
        }
        val j = post("$basis/chat/completions", mapOf("Authorization" to "Bearer $key"), body.toString())
        return try {
            val text = j.getJSONArray("choices").getJSONObject(0).getJSONObject("message").getString("content")
            val u = j.optJSONObject("usage")
            // Quellen-Links aus der Antwort (Groq-Websuche nennt sie im Text)
            val links = if (groqWeb) Regex("https?://[^\\s)\\]>\"']+").findAll(text).map { m ->
                val url = m.value.trimEnd('.', ',', ';')
                (try { java.net.URL(url).host.removePrefix("www.") } catch (_: Exception) { url }) to url
            }.distinctBy { it.second }.take(8).toList() else emptyList()
            Ergebnis(text.trim(), u?.optInt("prompt_tokens") ?: 0, u?.optInt("completion_tokens") ?: 0, 0.0, false, 0, links = links)
        } catch (e: JSONException) {
            throw AiFehler("E207", "Unerwartete Antwort von $name (Felder: ${j.keys().asSequence().joinToString()})")
        }
    }

    private fun claude(
        key: String, modell: String, system: String,
        nachrichten: List<Pair<String, String>>, bilder: List<ByteArray>, web: Boolean
    ): Ergebnis {
        val msgs = JSONArray()
        nachrichten.forEachIndexed { i, (rolle, text) ->
            val inhalt = JSONArray()
            if (i == nachrichten.lastIndex && rolle == "user") {
                bilder.forEach {
                    inhalt.put(
                        JSONObject().put("type", "image").put(
                            "source", JSONObject().put("type", "base64").put("media_type", "image/jpeg").put("data", b64(it))
                        )
                    )
                }
            }
            inhalt.put(JSONObject().put("type", "text").put("text", text))
            msgs.put(JSONObject().put("role", rolle).put("content", inhalt))
        }
        val body = JSONObject()
            .put("model", modell)
            .put("max_tokens", 4096)
            .put("system", system)
            .put("messages", msgs)
        if (web) {
            body.put("tools", JSONArray().put(JSONObject().put("type", "web_search_20250305").put("name", "web_search").put("max_uses", 3)))
        }
        val j = post(
            "https://api.anthropic.com/v1/messages",
            mapOf("x-api-key" to key, "anthropic-version" to "2023-06-01"), body.toString()
        )
        return try {
            val teile = j.getJSONArray("content")
            val texte = (0 until teile.length()).map { teile.getJSONObject(it) }.filter { it.optString("type") == "text" }
            val text = texte.joinToString("") { it.optString("text") }
            val links = mutableListOf<Pair<String, String>>()
            texte.forEach { t ->
                val c = t.optJSONArray("citations") ?: return@forEach
                for (k in 0 until c.length()) {
                    val o = c.getJSONObject(k)
                    val url = o.optString("url")
                    if (url.startsWith("http")) links += o.optString("title").ifBlank { ArtikelLeser.host(url) } to url
                }
            }
            val u = j.optJSONObject("usage")
            Ergebnis(
                text.trim(), u?.optInt("input_tokens") ?: 0, u?.optInt("output_tokens") ?: 0, 0.0, false, 0,
                links = links.distinctBy { it.second }.take(8)
            )
        } catch (e: JSONException) {
            throw AiFehler("E207", "Unerwartete Antwort von Claude (Felder: ${j.keys().asSequence().joinToString()})")
        }
    }

    private fun gemini(
        key: String, modell: String, system: String,
        nachrichten: List<Pair<String, String>>, bilder: List<ByteArray>, web: Boolean
    ): Ergebnis {
        val inhalte = JSONArray()
        nachrichten.forEachIndexed { i, (rolle, text) ->
            val teile = JSONArray().put(JSONObject().put("text", text))
            if (i == nachrichten.lastIndex && rolle == "user") {
                bilder.forEach {
                    teile.put(JSONObject().put("inline_data", JSONObject().put("mime_type", "image/jpeg").put("data", b64(it))))
                }
            }
            inhalte.put(JSONObject().put("role", if (rolle == "user") "user" else "model").put("parts", teile))
        }
        val body = JSONObject()
            .put("systemInstruction", JSONObject().put("parts", JSONArray().put(JSONObject().put("text", system))))
            .put("contents", inhalte)
        if (web) body.put("tools", JSONArray().put(JSONObject().put("google_search", JSONObject())))
        val j = post(
            "https://generativelanguage.googleapis.com/v1beta/models/$modell:generateContent",
            mapOf("x-goog-api-key" to key), body.toString()
        )
        return try {
            val kandidat = j.getJSONArray("candidates").getJSONObject(0)
            val parts = kandidat.getJSONObject("content").getJSONArray("parts")
            val text = (0 until parts.length()).joinToString("") { parts.getJSONObject(it).optString("text") }
            val links = mutableListOf<Pair<String, String>>()
            kandidat.optJSONObject("groundingMetadata")?.optJSONArray("groundingChunks")?.let { ch ->
                for (k in 0 until ch.length()) {
                    val w = ch.getJSONObject(k).optJSONObject("web") ?: continue
                    val url = w.optString("uri")
                    if (url.startsWith("http")) links += w.optString("title").ifBlank { "Quelle" } to url
                }
            }
            val u = j.optJSONObject("usageMetadata")
            Ergebnis(
                text.trim(), u?.optInt("promptTokenCount") ?: 0, u?.optInt("candidatesTokenCount") ?: 0, 0.0, false, 0,
                links = links.distinctBy { it.second }.take(8)
            )
        } catch (e: JSONException) {
            throw AiFehler("E207", "Unerwartete Antwort von Gemini, evtl. blockiert (Felder: ${j.keys().asSequence().joinToString()})")
        }
    }

    /** Bei Überlastung (429/5xx) bis zu 3 Versuche mit Pause. */
    private fun post(url: String, headers: Map<String, String>, body: String): JSONObject {
        var letzter: AiFehler? = null
        for (versuch in 0..2) {
            try {
                return postEinmal(url, headers, body)
            } catch (e: AiFehler) {
                if (e.code != "E202" && e.code != "E203") throw e
                letzter = e
                DevLog.log(e.code, "Versuch ${versuch + 1}/3: ${e.message}")
                // Limit: sofort zum nächsten Anbieter; ohne Ausweich nur kurze Wartezeiten (≤ 15 s) einmal abwarten
                if (e.code == "E202" && (e.warte < 0 || e.warte > 15 || ausweichBereit.get() == true || versuch >= 1)) throw e
                if (versuch < 2) {
                    if (e.code == "E202") warten((if (e.warte > 0) e.warte + 1 else 8).coerceIn(3, 16))
                    else Thread.sleep(if (versuch == 0) 2_000L else 5_000L)
                }
            }
        }
        throw letzter ?: AiFehler("E203", "Server-Fehler beim Anbieter")
    }

    /** Verfügbare Modelle für den eingetragenen Key des gewählten (oder angegebenen) Anbieters. */
    suspend fun modelle(id: String = Einst.anbieter): List<String> = withContext(Dispatchers.IO) {
        val a = Anbieterliste.get(id)
        val key = Einst.key(id)
        if (key.isBlank()) throw AiFehler("E200", "Bitte zuerst den API-Key eintragen")
        val url = when (a.typ) {
            "gemini" -> "https://generativelanguage.googleapis.com/v1beta/models?pageSize=200"
            "claude" -> "https://api.anthropic.com/v1/models?limit=100"
            else -> basisUrl(id) + "/models"
        }
        if (url.startsWith("/")) throw AiFehler("E215", "Bitte zuerst die Adresse des Anbieters eintragen")
        val c = URL(url).openConnection() as HttpURLConnection
        try {
            c.connectTimeout = 15_000
            c.readTimeout = 30_000
            when (a.typ) {
                "gemini" -> c.setRequestProperty("x-goog-api-key", key)
                "claude" -> {
                    c.setRequestProperty("x-api-key", key)
                    c.setRequestProperty("anthropic-version", "2023-06-01")
                }
                else -> c.setRequestProperty("Authorization", "Bearer $key")
            }
            val code = c.responseCode
            if (code == 401 || code == 403 || code == 400) throw AiFehler("E201", "API-Key ungültig (HTTP $code)")
            if (code !in 200..299) throw AiFehler("E215", "Modellliste nicht abrufbar (HTTP $code)")
            val j = JSONObject(c.inputStream.bufferedReader().use { it.readText() })
            val raus = Regex("audio|realtime|tts|transcribe|image|embed|search|moderation|whisper|dall|davinci|babbage|live|veo|imagen|lyria|aqa|robotics|computer|guard|vision-only")
            val liste = mutableListOf<String>()
            if (a.typ == "gemini") {
                val arr = j.getJSONArray("models")
                for (i in 0 until arr.length()) {
                    val m = arr.getJSONObject(i)
                    val mid = m.getString("name").removePrefix("models/")
                    val methoden = m.optJSONArray("supportedGenerationMethods")?.toString() ?: ""
                    if (mid.startsWith("gemini") && methoden.contains("generateContent") && !raus.containsMatchIn(mid)) liste += mid
                }
            } else {
                val arr = j.getJSONArray("data")
                for (i in 0 until arr.length()) {
                    val mid = arr.getJSONObject(i).getString("id")
                    val passt = when (id) {
                        "openai" -> mid.startsWith("gpt") || mid.startsWith("o")
                        else -> true
                    }
                    if (passt && !raus.containsMatchIn(mid)) liste += mid
                }
            }
            liste.sorted()
        } catch (e: AiFehler) {
            throw e
        } catch (e: IOException) {
            throw AiFehler("E300", "Keine Verbindung (${e.javaClass.simpleName})")
        } catch (e: JSONException) {
            throw AiFehler("E215", "Modellliste nicht lesbar")
        } finally {
            c.disconnect()
        }
    }

    private fun postEinmal(url: String, headers: Map<String, String>, body: String): JSONObject {
        var con: HttpURLConnection? = null
        try {
            val c = URL(url).openConnection() as HttpURLConnection
            con = c
            c.requestMethod = "POST"
            c.connectTimeout = 20_000
            c.readTimeout = 120_000
            c.doOutput = true
            c.setRequestProperty("Content-Type", "application/json; charset=utf-8")
            for ((k, v) in headers) c.setRequestProperty(k, v)
            c.outputStream.use { it.write(body.toByteArray()) }
            val code = c.responseCode
            val stream = if (code in 200..299) c.inputStream else c.errorStream
            val txt = stream?.bufferedReader()?.use { it.readText() } ?: ""
            if (code !in 200..299) {
                val detail = txt.replace("\n", " ").take(300)
                throw when (code) {
                    401, 403 -> AiFehler("E201", "API-Key ungültig oder ohne Berechtigung (HTTP $code)")
                    404 -> AiFehler("E206", "Modell nicht gefunden – Modellname in den Einstellungen prüfen (HTTP 404)")
                    429 -> limitFehler(c.getHeaderField("Retry-After"), txt)
                    in 500..599 -> AiFehler("E203", "Server-Fehler beim Anbieter (HTTP $code)")
                    else -> AiFehler("E205", "Anfrage abgelehnt (HTTP $code): $detail")
                }
            }
            return JSONObject(txt)
        } catch (e: AiFehler) {
            throw e
        } catch (e: IOException) {
            throw AiFehler("E300", "Keine Verbindung zum Anbieter (${e.javaClass.simpleName})")
        } catch (e: JSONException) {
            throw AiFehler("E207", "Antwort nicht lesbar")
        } finally {
            con?.disconnect()
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Alarm.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Alarm.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.Manifest
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.NetworkType
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import java.util.concurrent.TimeUnit

object Alarm {
    private const val ARBEIT = "aisnip_alarm"
    private const val KANAL = "alarm"

    fun planen(ctx: Context) {
        try {
            val wm = WorkManager.getInstance(ctx)
            if (Einst.alarmAn || Einst.eilAlarm) {
                val req = PeriodicWorkRequestBuilder<AlarmWorker>(1, TimeUnit.HOURS)
                    .setConstraints(Constraints.Builder().setRequiredNetworkType(NetworkType.CONNECTED).build())
                    .build()
                wm.enqueueUniquePeriodicWork(ARBEIT, ExistingPeriodicWorkPolicy.KEEP, req)
            } else {
                wm.cancelUniqueWork(ARBEIT)
            }
        } catch (e: Exception) {
            DevLog.log("E811", "Stichwort-Alarm konnte nicht geplant werden", e)
        }
    }

    private const val GRUPPE = "aisnip_treffer"

    /** Öffnet AI Snip direkt beim Artikel – die Zusammenfassung startet sofort. */
    private fun artikelIntent(ctx: Context, a: FeedArtikel, nr: Int): PendingIntent {
        val i = Intent(ctx, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
            .putExtra("artikel", a.link)
        return PendingIntent.getActivity(ctx, nr, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
    }

    private fun merkIntent(ctx: Context, a: FeedArtikel, id: Int, nr: Int): PendingIntent {
        val i = Intent(ctx, AlarmAktion::class.java)
            .setAction("merken")
            .putExtra("link", a.link).putExtra("titel", a.titel).putExtra("quelle", a.anzeige)
            .putExtra("bild", if (a.bild.startsWith("http")) a.bild else "").putExtra("id", id)
        return PendingIntent.getBroadcast(ctx, nr, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
    }

    /**
     * Eine aufklappbare Benachrichtigung pro Treffer (Foto, Überschrift, Anfang des Artikels),
     * mit „Zusammenfassen“ und „Merken“. Mehrere Treffer werden gebündelt.
     */
    suspend fun melden(ctx: Context, treffer: List<FeedArtikel>) {
        if (treffer.isEmpty()) return
        if (Build.VERSION.SDK_INT >= 33 &&
            ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            DevLog.log("E810", "Benachrichtigungen für AI Snip sind nicht erlaubt")
            return
        }
        val nm = NotificationManagerCompat.from(ctx)
        nm.createNotificationChannel(
            NotificationChannelCompat.Builder(KANAL, NotificationManagerCompat.IMPORTANCE_DEFAULT)
                .setName("Stichwort-Alarm & Eilmeldungen")
                .build()
        )
        val woerter = Feeds.woerter(Einst.alarmWoerter)
        val liste = treffer.take(8)
        try {
            liste.forEachIndexed { nr, a ->
                val id = 2000 + (a.link.hashCode() and 0xFFFF)
                val eil = Feeds.istEil(a)
                val wort = woerter.firstOrNull { (a.titel + " " + a.beschreibung).contains(it, ignoreCase = true) }
                val kopf = if (eil) "🔴 Eilmeldung · ${a.anzeige}" else "🔔 ${wort ?: "Treffer"} · ${a.anzeige}"
                val anfang = ArtikelLeser.ohneHtml(a.beschreibung).take(300)
                val bild = if (a.bild.startsWith("http")) ladeBitmap(ctx, a.bild) else null
                val b = NotificationCompat.Builder(ctx, KANAL)
                    .setSmallIcon(R.drawable.ic_tile)
                    .setSubText(kopf)
                    .setContentTitle(a.titel)
                    .setContentText(anfang.ifBlank { "Antippen für die Zusammenfassung" })
                    .setWhen(a.ts)
                    .setShowWhen(true)
                    .setContentIntent(artikelIntent(ctx, a, 3000 + nr))
                    .addAction(0, "✂ Zusammenfassen", artikelIntent(ctx, a, 3100 + nr))
                    .addAction(0, "♡ Merken", merkIntent(ctx, a, id, 3200 + nr))
                    .setAutoCancel(true)
                    .setGroup(GRUPPE)
                if (eil) b.setPriority(NotificationCompat.PRIORITY_HIGH)
                if (bild != null) {
                    // Aufgeklappt: großes Foto, Überschrift und Anfang des Artikels
                    b.setLargeIcon(bild)
                    b.setStyle(
                        NotificationCompat.BigPictureStyle()
                            .bigPicture(bild)
                            .bigLargeIcon(null as android.graphics.Bitmap?)
                            .setBigContentTitle(a.titel)
                            .setSummaryText(anfang.ifBlank { a.anzeige })
                    )
                } else {
                    b.setStyle(NotificationCompat.BigTextStyle().setBigContentTitle(a.titel).bigText(anfang.ifBlank { a.anzeige }))
                }
                nm.notify(id, b.build())
            }
            // Zusammenfassende Gruppe, wenn mehrere Treffer gleichzeitig kommen
            if (liste.size > 1) {
                val stil = NotificationCompat.InboxStyle()
                liste.forEach { stil.addLine("${it.anzeige}: ${it.titel}") }
                val eil = liste.any { Feeds.istEil(it) }
                val i = Intent(ctx, MainActivity::class.java)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                    .putExtra("tab", "news")
                val pi = PendingIntent.getActivity(ctx, 2, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
                val titel = (if (eil) "🔴 " else "🔔 ") + "AI Snip: ${liste.size} neue Treffer"
                nm.notify(
                    1001,
                    NotificationCompat.Builder(ctx, KANAL)
                        .setSmallIcon(R.drawable.ic_tile)
                        .setContentTitle(titel)
                        .setContentText(liste.first().titel)
                        .setStyle(stil.setBigContentTitle(titel))
                        .setContentIntent(pi)
                        .setAutoCancel(true)
                        .setGroup(GRUPPE)
                        .setGroupSummary(true)
                        .build()
                )
            }
        } catch (e: SecurityException) {
            DevLog.log("E810", "Benachrichtigung nicht erlaubt", e)
        }
    }
}

/** Knopf „Merken“ in der Benachrichtigung: speichert den Artikel, ohne die App zu öffnen. */
class AlarmAktion : android.content.BroadcastReceiver() {
    override fun onReceive(ctx: Context, i: Intent) {
        if (i.action != "merken") return
        val link = i.getStringExtra("link") ?: return
        Db.get(ctx).merke(link, i.getStringExtra("titel") ?: link, i.getStringExtra("quelle") ?: "", i.getStringExtra("bild") ?: "")
        NotificationManagerCompat.from(ctx).cancel(i.getIntExtra("id", 0))
        android.widget.Toast.makeText(ctx, "Gemerkt ✓", android.widget.Toast.LENGTH_SHORT).show()
    }
}

class AlarmWorker(ctx: Context, params: WorkerParameters) : CoroutineWorker(ctx, params) {
    override suspend fun doWork(): Result {
        if (!Einst.alarmAn && !Einst.eilAlarm) return Result.success()
        return try {
            val neu = Feeds.aktualisieren(applicationContext)
            val treffer = neu.filter { !(it.bezahl && Einst.ohneBezahl) }.filter { (Einst.alarmAn && Feeds.istAlarm(it)) || (Einst.eilAlarm && Feeds.istEil(it)) }
            Alarm.melden(applicationContext, treffer)
            Result.success()
        } catch (e: Exception) {
            DevLog.log("E812", "Stichwort-Prüfung fehlgeschlagen", e)
            Result.retry()
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Anbieter.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Anbieter.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

/** Beschreibung eines KI-Anbieters. typ: "openai" (OpenAI-kompatibel), "gemini", "claude". */
data class Anbieter(
    val id: String,
    val name: String,
    val typ: String,
    val basis: String,
    val keySeite: String,
    val standardModell: String,
    val preisIn: Float,
    val preisOut: Float,
    val kostenlos: Boolean,
    val anleitung: String
)

object Anbieterliste {
    val ALLE = listOf(
        Anbieter(
            "openai", "OpenAI (ChatGPT)", "openai", "https://api.openai.com/v1",
            "https://platform.openai.com/api-keys", "gpt-4o-mini", 0.15f, 0.60f, false,
            "„Create new secret key“ antippen. OpenAI braucht Guthaben (getrennt vom ChatGPT-Abo)."
        ),
        Anbieter(
            "gemini", "Google Gemini", "gemini", "https://generativelanguage.googleapis.com/v1beta",
            "https://aistudio.google.com/apikey", "gemini-3.5-flash-lite", 0.30f, 2.50f, true,
            "„API-Schlüssel erstellen“ / „Create API key“ antippen. Kostenloses Kontingent verfügbar."
        ),
        Anbieter(
            "claude", "Anthropic (Claude)", "claude", "https://api.anthropic.com/v1",
            "https://console.anthropic.com/settings/keys", "claude-haiku-5-5", 1.0f, 5.0f, false,
            "„Create Key“ antippen. Claude braucht Guthaben bei Anthropic (getrennt vom Claude-Abo). Preise bitte prüfen."
        ),
        Anbieter(
            "groq", "Groq", "openai", "https://api.groq.com/openai/v1",
            "https://console.groq.com/keys", "openai/gpt-oss-120b", 0f, 0f, true,
            "„Create API Key“ antippen. Kostenlos mit Tageslimit, keine Kreditkarte nötig."
        ),
        Anbieter(
            "cerebras", "Cerebras", "openai", "https://api.cerebras.ai/v1",
            "https://cloud.cerebras.ai", "gpt-oss-120b", 0f, 0f, true,
            "Anmelden → „API Keys“ → neuen Schlüssel erstellen. Kostenlos mit großzügigem Tageslimit."
        ),
        Anbieter(
            "eigen", "Eigener Anbieter", "openai", "",
            "", "", 0f, 0f, false,
            "Adresse (z. B. https://…/v1) und Key eines OpenAI-kompatiblen Dienstes eintragen."
        )
    )

    fun get(id: String): Anbieter = ALLE.firstOrNull { it.id == id } ?: ALLE[1]
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/AnbieterChip.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/AnbieterChip.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.delay
import java.util.Calendar

/** Laufzeit-Zustand der KI-Anbieter: wer gerade arbeitet und wer in der Limit-Pause ist. */
object AiStatus {
    /** Anbieter → Zeitpunkt, ab dem er wieder gefragt wird. */
    val pauseBis = mutableStateMapOf<String, Long>()
    /** Anbieter, der gerade eine Anfrage bearbeitet ("" = keiner). */
    var aktiv by mutableStateOf("")

    /** Nach HTTP 429: gemeldete Wartezeit merken (Tageslimit → bis Mitternacht, unbekannt → 60 s). */
    fun pause(id: String, warte: Int) {
        val jetzt = System.currentTimeMillis()
        val bis = when {
            warte < 0 -> Calendar.getInstance().apply {
                add(Calendar.DAY_OF_MONTH, 1)
                set(Calendar.HOUR_OF_DAY, 0); set(Calendar.MINUTE, 5); set(Calendar.SECOND, 0)
            }.timeInMillis
            warte == 0 -> jetzt + 60_000L
            else -> jetzt + warte * 1000L + 1000L
        }
        pauseBis[id] = bis
    }

    fun restSek(id: String): Long = ((pauseBis[id] ?: 0L) - System.currentTimeMillis()).coerceAtLeast(0L) / 1000L

    fun restText(id: String): String {
        val s = restSek(id)
        return when {
            s >= 3600 -> "${s / 3600} h"
            s >= 60 -> "${s / 60} min"
            else -> "$s s"
        }
    }

    /** Erster anderer Anbieter mit Key, der gerade nicht pausiert. */
    fun alternative(ausser: String = Einst.anbieter): String? =
        (Einst.reihenfolge() + Anbieterliste.ALLE.map { it.id }).distinct()
            .firstOrNull { it != ausser && Einst.bereit(it) && restSek(it) <= 0 }

    fun kurz(id: String): String = Anbieterliste.get(id).name.substringBefore(" (")
}

private val MIT_WEB = setOf("gemini", "claude", "groq")

/**
 * Kleiner Chip „⚡ Groq ▾“: zeigt den aktiven KI-Anbieter, antippen = schnell wechseln.
 * ⏳ = Anbieter macht gerade Limit-Pause, 🌐 = kann im Web suchen.
 */
@Composable
fun AnbieterChip(modifier: Modifier = Modifier, farbe: Color = textFarbe()) {
    var offen by remember { mutableStateOf(false) }
    var takt by remember { mutableLongStateOf(0L) }
    // Restzeiten sekündlich auffrischen, solange eine Pause läuft
    LaunchedEffect(AiStatus.pauseBis.size, offen) {
        while (AiStatus.pauseBis.values.any { it > System.currentTimeMillis() }) {
            delay(1000)
            takt++
        }
    }
    val id = Einst.anbieter
    val pausiert = AiStatus.restSek(id) > 0 && takt >= 0
    Box(modifier) {
        TextButton(
            onClick = { offen = true },
            contentPadding = PaddingValues(horizontal = 6.dp),
            modifier = Modifier.height(36.dp)
        ) {
            Text(
                (if (AiStatus.aktiv.isNotEmpty()) "⟳ " else if (pausiert) "⏳ " else "⚡ ") +
                    AiStatus.kurz(if (AiStatus.aktiv.isNotEmpty()) AiStatus.aktiv else id) + " ▾",
                style = MaterialTheme.typography.labelMedium, color = farbe, maxLines = 1
            )
        }
        DropdownMenu(expanded = offen, onDismissRequest = { offen = false }) {
            Text(
                "KI-Anbieter", style = MaterialTheme.typography.labelSmall,
                modifier = Modifier.padding(horizontal = 14.dp, vertical = 4.dp), color = MaterialTheme.colorScheme.primary
            )
            Anbieterliste.ALLE.filter { Einst.bereit(it.id) }.forEach { a ->
                val rest = AiStatus.restSek(a.id)
                DropdownMenuItem(
                    text = {
                        Text(
                            (if (a.id == id) "✓ " else "    ") + a.name.substringBefore(" (") +
                                (if (a.id in MIT_WEB) "  🌐" else "") +
                                (if (rest > 0) "  ⏳ ${AiStatus.restText(a.id)}" else "")
                        )
                    },
                    onClick = {
                        Einst.anbieter = a.id
                        offen = false
                    }
                )
            }
            HorizontalDivider()
            DropdownMenuItem(
                text = { Text((if (Einst.ausweichAn) "✓ " else "    ") + "Automatisch wechseln bei Limit") },
                onClick = { Einst.ausweichAn = !Einst.ausweichAn }
            )
            if (Anbieterliste.ALLE.count { Einst.bereit(it.id) } < 2) {
                Text(
                    "Tipp: Einen zweiten kostenlosen Anbieter (z. B. Groq oder Cerebras) unter Einstellungen eintragen – dann wird bei Limits gewechselt.",
                    style = MaterialTheme.typography.labelSmall,
                    modifier = Modifier.padding(horizontal = 14.dp, vertical = 6.dp).width(240.dp)
                )
            }
        }
    }
}

/** Bei Anfragelimit: Knopf „Zu Cerebras wechseln & nochmal“. */
@Composable
fun LimitWechsel(fehler: String, nochmal: () -> Unit) {
    if (!fehler.contains("E202")) return
    val alt = AiStatus.alternative() ?: return
    TextButton(onClick = {
        Einst.anbieter = alt
        nochmal()
    }) { Text("⚡ Zu ${AiStatus.kurz(alt)} wechseln & nochmal") }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Antworten.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Antworten.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Notification
import android.app.PendingIntent
import android.app.RemoteInput
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import androidx.compose.runtime.mutableStateMapOf
import androidx.core.app.NotificationCompat
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/** Antwortweg aus einer Benachrichtigung (Antwortfeld des Messengers). */
class AntwortWeg(val aktion: PendingIntent, val eingaben: Array<RemoteInput>)

/**
 * Antworten aus AI Snip: direkt über das Antwortfeld der Benachrichtigung (solange sie frisch ist),
 * sonst über den Messenger (Sprung in den Chat, WhatsApp/SMS mit vorbereitetem Text, Text in der Zwischenablage).
 * Schlüssel = "App · Chat" wie die Chat-Karten.
 */
object Antworten {
    /** Direkt senden möglich (↩). Snapshot-Map, damit die Karten sich neu zeichnen. */
    val direkt = mutableStateMapOf<String, AntwortWeg>()
    /** Sprung in den Chat (Tipp auf die ursprüngliche Benachrichtigung). */
    val sprung = mutableStateMapOf<String, PendingIntent>()
    /** „Als gelesen markieren“ des Messengers. */
    val gelesen = mutableStateMapOf<String, PendingIntent>()
    /** Paket je Chat (für den Ersatzweg). */
    private val pakete = mutableMapOf<String, String>()

    private fun sp(ctx: Context) = ctx.applicationContext.getSharedPreferences("antworten", Context.MODE_PRIVATE)

    /** Telefonnummer eines Einzelchats (dauerhaft gemerkt) – für WhatsApp/SMS auch später. */
    fun nummer(ctx: Context, key: String): String? = sp(ctx).getString("nr|$key", null)

    /** Discord-Nutzer-ID eines Absenders (für echte @-Erwähnungen). */
    fun discordId(ctx: Context, key: String, sender: String): String? = sp(ctx).getString("dc|$key|$sender", null)

    fun paket(ctx: Context, key: String): String? = pakete[key] ?: sp(ctx).getString("pkg|$key", null)

    /** Vom Listener: Antwortfeld, Sprung, „gelesen“, Nummer und Discord-IDs der Benachrichtigung merken. */
    fun merken(ctx: Context, pkg: String, app: String, chat: String, n: Notification, style: NotificationCompat.MessagingStyle?) {
        val key = "$app · $chat"
        pakete[key] = pkg
        val e = sp(ctx).edit().putString("pkg|$key", pkg)
        n.contentIntent?.let { sprung[key] = it }
        n.actions?.forEach { a ->
            val ri = a.remoteInputs?.filter { it.allowFreeFormInput }.orEmpty()
            if (ri.isNotEmpty() && a.actionIntent != null) direkt[key] = AntwortWeg(a.actionIntent, ri.toTypedArray())
            val titel = a.title?.toString()?.lowercase() ?: ""
            if (a.actionIntent != null && ri.isEmpty() &&
                (a.semanticAction == Notification.Action.SEMANTIC_ACTION_MARK_AS_READ || "gelesen" in titel || "read" in titel)
            ) gelesen[key] = a.actionIntent
        }
        if (style != null) {
            val gruppe = style.isGroupConversation
            style.messages.forEach { m ->
                val p = m.person ?: return@forEach
                val name = p.name?.toString() ?: return@forEach
                val uri = p.uri ?: ""
                if (!gruppe && uri.startsWith("tel:")) e.putString("nr|$key", uri.removePrefix("tel:").filter { it.isDigit() || it == '+' })
                val id = p.key ?: ""
                if (pkg == "com.discord" && Regex("\\d{15,20}").matches(id)) e.putString("dc|$key|$name", id)
            }
        }
        e.apply()
    }

    /** Benachrichtigung verschwunden → direkte Antwort nicht mehr sicher möglich. */
    fun vergessen(key: String) {
        direkt.remove(key)
        gelesen.remove(key)
    }

    /** Sendet über das Antwortfeld. true = gesendet. */
    fun senden(ctx: Context, key: String, text: String): Boolean {
        val w = direkt[key] ?: return false
        return try {
            val intent = Intent()
            val daten = Bundle()
            w.eingaben.forEach { daten.putCharSequence(it.resultKey, text) }
            RemoteInput.addResultsToIntent(w.eingaben, intent, daten)
            w.aktion.send(ctx, 0, intent)
            true
        } catch (e: Exception) {
            DevLog.log("E120", "Direkte Antwort nicht möglich – Ersatzweg", e)
            direkt.remove(key)
            false
        }
    }

    fun alsGelesen(ctx: Context, key: String): Boolean {
        val pi = gelesen[key] ?: return false
        return try {
            pi.send()
            gelesen.remove(key)
            true
        } catch (e: Exception) {
            gelesen.remove(key)
            false
        }
    }

    private fun zwischenablage(ctx: Context, text: String) {
        (ctx.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager).setPrimaryClip(ClipData.newPlainText("Antwort", text))
    }

    /**
     * Fremden Sprung-Befehl (z. B. von WhatsApp) auslösen. Ab Android 14 muss AI Snip ausdrücklich erlauben,
     * dass dabei eine andere App geöffnet wird – sonst blockt Android das Öffnen still.
     */
    fun ausloesen(ctx: Context, pi: PendingIntent) {
        val opt = android.app.ActivityOptions.makeBasic()
        if (android.os.Build.VERSION.SDK_INT >= 34) {
            @Suppress("DEPRECATION")
            opt.setPendingIntentBackgroundActivityStartMode(android.app.ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED)
        }
        pi.send(ctx, 0, null, null, null, null, opt.toBundle())
    }

    fun kontakteErlaubt(ctx: Context) = androidx.core.content.ContextCompat.checkSelfPermission(
        ctx, android.Manifest.permission.READ_CONTACTS
    ) == android.content.pm.PackageManager.PERMISSION_GRANTED

    /**
     * Ersatzweg, wenn direkt senden nicht geht:
     * WhatsApp/SMS mit Nummer → Text schon im Eingabefeld; sonst Sprung in den Chat bzw. die App öffnen (Text in der Zwischenablage).
     * Mit eingeschaltetem Sende-Helfer (pro App) wird der Text automatisch eingesetzt bzw. gesendet.
     * [pkgHinweis]: Paket aus der Datenbank (falls der Chat von vor dem Update stammt), [einzelName]: Name bei Einzelchats.
     */
    fun ueberMessenger(ctx: Context, key: String, text: String, pkgHinweis: String? = null, einzelName: String? = null): String {
        val pkg = paket(ctx, key) ?: pkgHinweis ?: ""
        var nr = nummer(ctx, key)?.filter { it.isDigit() }
        val whatsapp = pkg == "com.whatsapp" || pkg == "com.whatsapp.w4b"
        if (nr.isNullOrEmpty() && whatsapp && einzelName != null && kontakteErlaubt(ctx)) {
            nummerAusKontakten(ctx, einzelName)?.let { n ->
                sp(ctx).edit().putString("nr|$key", n).apply()
                nr = n.filter { it.isDigit() }.let { d -> if (n.trim().startsWith("0") && !n.trim().startsWith("00")) "49" + d.drop(1) else d }
            }
        }
        val stufe = SendeHelfer.stufe(pkg)
        val helfer = stufe != "aus" && text.isNotBlank() && SendeHelfer.aktiv(ctx)
        val senden = stufe == "senden"
        fun auftrag(schonImFeld: Boolean) {
            if (helfer) SendeHelfer.auftrag = SendeAuftrag(pkg, text, senden, System.currentTimeMillis() + 15_000, schonImFeld)
        }
        fun hinweis(normal: String) = when {
            helfer && senden -> "Wird automatisch gesendet …"
            helfer -> "Text steht im Eingabefeld – nur noch Senden tippen"
            else -> normal
        }
        if (text.isNotBlank()) zwischenablage(ctx, text)
        val n = nr
        try {
            if (n != null && n.length >= 6 && whatsapp) {
                auftrag(schonImFeld = true)
                ctx.startActivity(
                    Intent(Intent.ACTION_VIEW, Uri.parse("https://wa.me/$n?text=" + Uri.encode(text)))
                        .setPackage(pkg).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                )
                return hinweis("WhatsApp geöffnet – Text steht im Feld, nur noch Senden tippen")
            }
            if (n != null && n.length >= 6 && pkg.contains("messaging", ignoreCase = true)) {
                auftrag(schonImFeld = true)
                ctx.startActivity(
                    Intent(Intent.ACTION_SENDTO, Uri.parse("smsto:$n")).putExtra("sms_body", text).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                )
                return hinweis("SMS vorbereitet – nur noch Senden tippen")
            }
            sprung[key]?.let {
                try {
                    auftrag(schonImFeld = false)
                    ausloesen(ctx, it)
                    return hinweis(if (text.isNotBlank()) "Chat geöffnet – Text einfügen (lange drücken → Einfügen)" else "Chat geöffnet")
                } catch (_: Exception) {
                    SendeHelfer.auftrag = null
                    sprung.remove(key)
                }
            }
            // Nur die App – hier setzt der Helfer nichts ein, weil der richtige Chat nicht sicher ist
            val start = if (pkg.isNotBlank()) ctx.packageManager.getLaunchIntentForPackage(pkg) else null
            if (start != null) {
                ctx.startActivity(start.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                return if (text.isNotBlank()) "App geöffnet – Chat wählen und Text einfügen (lange drücken → Einfügen)" else "App geöffnet"
            }
        } catch (e: Exception) {
            SendeHelfer.auftrag = null
            DevLog.log("E121", "Messenger nicht zu öffnen", e)
        }
        return "Text kopiert – Messenger bitte selbst öffnen"
    }

    /** Discord: echte Antwort mit Zitat geht nur in Discord – zum Chat springen, Text liegt in der Zwischenablage. */
    fun discordProfil(ctx: Context, key: String, sender: String, text: String): String {
        if (text.isNotBlank()) zwischenablage(ctx, text)
        val id = discordId(ctx, key, sender)
        if (id != null) {
            try {
                ctx.startActivity(
                    Intent(Intent.ACTION_VIEW, Uri.parse("https://discord.com/users/$id")).setPackage("com.discord")
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                )
                return "Profil von $sender geöffnet – „Nachricht“ tippen und einfügen"
            } catch (_: Exception) {
            }
        }
        return ueberMessenger(ctx, key, "")
            .let { if (text.isNotBlank()) "$it – dein Text liegt in der Zwischenablage" else it }
    }

    /** KI: drei kurze, passende Antwortvorschläge. */
    suspend fun vorschlaege(liste: List<Msg>): List<String> = withContext(Dispatchers.IO) {
        val verlauf = liste.sortedBy { it.ts }.takeLast(20).joinToString("\n") { "${it.sender}: ${it.text}" }
        Ai.antwortVorschlaege(verlauf)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/App.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/App.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Application
import android.content.Context

class App : Application() {
    companion object {
        /** App-Kontext für Hilfsfunktionen ohne eigenen Kontext (z. B. den unsichtbaren Browser). */
        lateinit var ctx: Context
    }

    override fun onCreate() {
        super.onCreate()
        ctx = applicationContext
        DevLog.init(this)
        Einst.init(this)
        if (Einst.alarmAn || Einst.eilAlarm) Alarm.planen(this)
        val standard = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { t, e ->
            DevLog.log("E900", "Absturz in Thread ${t.name}", e)
            Absturz.speichern(this, t, e)
            standard?.uncaughtException(t, e)
        }
        Offline.nachholen()
        // 2.6: doppelte „(9 Nachrichten)“-Chats zusammenführen, gelesene Chats aufräumen
        Thread {
            ChatPflege.bereinigen(this)
            ChatPflege.reparieren(this)
            ChatPflege.aufraeumen(this)
        }.start()
        Sicherung.planen(this)
        Briefing.planen(this)
        UpdateWorker.planen(this)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Artikel.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Artikel.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.net.Uri
import android.text.Html
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

data class ArtikelText(
    val titel: String,
    val quelle: String,
    val url: String,
    val text: String,
    val paywall: Boolean,
    val bild: String = "",
    /** Aus der Offline-Kopie (gemerkter Artikel), weil die Seite gerade nicht lädt. */
    val offline: Boolean = false,
    /** Weitere Fotos aus dem Artikeltext (für Collage und Galerie). */
    val fotos: List<Foto> = emptyList()
)

/** Foto aus einem Artikel mit optionaler Bildunterschrift. */
data class Foto(val url: String, val text: String = "")

object ArtikelLeser {

    private val OPT = setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL)

    private val PAYWALL = listOf(
        "\"isAccessibleForFree\":false", "\"isAccessibleForFree\": false", "\"isAccessibleForFree\":\"False\"",
        "paywall", "WELTplus", "Jetzt weiterlesen", "Abo abschließen", "Exklusiv für Abonnenten",
        "Plus-Artikel", "jetzt abonnieren"
    )

    /** Vorschaubild (og:image / twitter:image) aus dem HTML-Kopf. */
    fun ogBild(html: String, basis: String): String? {
        val tag = Regex("<meta[^>]+(?:property|name)=[\"'](?:og:image|og:image:url|twitter:image)[\"'][^>]*>", OPT).find(html)?.value
            ?: return null
        val inhalt = Regex("content=[\"']([^\"']+)[\"']", OPT).find(tag)?.groupValues?.get(1) ?: return null
        return try {
            java.net.URL(java.net.URL(basis), inhalt.replace("&amp;", "&")).toString()
        } catch (_: Exception) {
            null
        }
    }

    private val FOTO_WEG = Regex(
        "logo|icon|favicon|avatar|sprite|pixel|tracking|spacer|blank|placeholder|platzhalter|emoji|badge|button|banner|" +
            "/ads?/|[-_]ads?[-_.]|advert|werbung|newsletter|gravatar|author|autor|profil|social|share|facebook|twitter|whatsapp|" +
            "instagram|youtube|loading|lazy\\.|1x1|transparent|\\.svg|\\.gif",
        RegexOption.IGNORE_CASE
    )

    /** Aus „srcset“ die Variante nehmen, die am nächsten an ~1000 px Breite liegt (scharf, aber nicht riesig). */
    private fun ausSrcset(srcset: String): String? {
        val teile = srcset.split(",").mapNotNull { t ->
            val p = t.trim().split(Regex("\\s+"))
            val u = p.getOrNull(0)?.takeIf { it.isNotBlank() } ?: return@mapNotNull null
            val w = p.getOrNull(1)?.let { Regex("(\\d+)w").find(it)?.groupValues?.get(1)?.toIntOrNull() } ?: 800
            u to w
        }
        return teile.minByOrNull { kotlin.math.abs(it.second - 1000) }?.first
    }

    /**
     * Alle Fotos aus dem Artikeltext – auch nachgeladene (data-src, srcset). Logos, Icons, Werbung,
     * Zählpixel und Mini-Bilder werden übersprungen. Bildunterschriften aus figcaption oder alt.
     */
    fun fotos(html: String, basis: String, max: Int = 12): List<Foto> {
        var rumpf = html
        // <header> bleibt: dort steht oft das Aufmacherfoto des Artikels (Logos fallen über FOTO_WEG raus)
        for (tag in listOf("script", "style", "noscript", "footer", "nav", "aside", "form")) {
            rumpf = rumpf.replace(Regex("<$tag[\\s>].*?</$tag>", OPT), " ")
        }
        val bereich = Regex("<article[\\s>].*?</article>", OPT).findAll(rumpf).maxByOrNull { it.value.length }?.value
            ?: Regex("<main[\\s>].*?</main>", OPT).find(rumpf)?.value ?: rumpf
        val out = LinkedHashMap<String, Foto>()
        // Figuren zuerst (mit Bildunterschrift), dann lose Bilder
        val figuren = Regex("<figure[\\s>].*?</figure>", OPT).findAll(bereich).map { it.value }.toList()
        val stuecke = figuren + Regex("<img\\b[^>]*>", OPT).findAll(bereich.replace(Regex("<figure[\\s>].*?</figure>", OPT), " ")).map { it.value }
        for (st in stuecke) {
            val img = Regex("<img\\b[^>]*>", OPT).find(st)?.value ?: continue
            fun attr(n: String) = Regex("\\s$n\\s*=\\s*[\"']([^\"']+)[\"']", OPT).find(img)?.groupValues?.get(1)?.replace("&amp;", "&")
            val breite = attr("width")?.toIntOrNull()
            val hoehe = attr("height")?.toIntOrNull()
            if ((breite != null && breite < 200) || (hoehe != null && hoehe < 120)) continue
            val quelleSrcset = Regex("<source\\b[^>]*srcset=[\"']([^\"']+)[\"']", OPT).find(st)?.groupValues?.get(1)
            val roh = attr("data-src") ?: attr("data-lazy-src") ?: attr("data-original") ?: attr("data-srcset")?.let { ausSrcset(it) }
                ?: attr("srcset")?.let { ausSrcset(it) } ?: quelleSrcset?.let { ausSrcset(it) } ?: attr("src") ?: continue
            if (roh.startsWith("data:")) continue
            val url = try {
                java.net.URL(java.net.URL(basis), roh.trim()).toString()
            } catch (_: Exception) {
                continue
            }
            if (!url.startsWith("http") || FOTO_WEG.containsMatchIn(url)) continue
            val unterschrift = Regex("<figcaption[^>]*>(.*?)</figcaption>", OPT).find(st)?.groupValues?.get(1)?.let { ohneHtml(it) }
                ?: attr("alt") ?: ""
            val schluessel = url.substringBefore('?').substringAfterLast('/').replace(Regex("[-_]?\\d{2,4}x\\d{2,4}"), "").lowercase()
            if (!out.containsKey(schluessel)) out[schluessel] = Foto(url, unterschrift.take(300))
            if (out.size >= max) break
        }
        return out.values.toList()
    }

    fun host(url: String): String = try {
        (Uri.parse(url).host ?: url).removePrefix("www.")
    } catch (_: Exception) {
        url
    }

    fun ohneHtml(s: String): String {
        var t = s
        // Manche Feeds (z. B. Tagesschau) sind doppelt kodiert: bei Bedarf zweimal dekodieren
        repeat(2) {
            if (Regex("<[a-zA-Z/!]|&[a-zA-Z#0-9]+;").containsMatchIn(t)) {
                t = Html.fromHtml(t, Html.FROM_HTML_MODE_LEGACY).toString()
            }
        }
        return t.replace("\uFFFC", "")
            .replace(Regex("[ \\t\\u00A0]+"), " ")
            .trim()
    }

    /** Wandelt kodierte HTML-Zeichen zurück (&lt;img … → <img …). */
    fun entkodieren(s: String): String = s
        .replace("&lt;", "<").replace("&gt;", ">").replace("&quot;", "\"").replace("&#34;", "\"")
        .replace("&#39;", "'").replace("&apos;", "'").replace("&amp;", "&")

    /** Lädt den Artikel – klappt das nicht, wird die Offline-Kopie eines gemerkten Artikels genutzt. */
    suspend fun lade(url: String): ArtikelText = try {
        ladeOnline(url).also { if (it.paywall) Bezahl.gefunden(url, ausblenden = true) }
    } catch (e: Exception) {
        if (e is AiFehler && e.code == "E451") Bezahl.gefunden(url, ausblenden = true)
        Offline.kopie(url) ?: throw e
    }

    suspend fun ladeOnline(url: String): ArtikelText = withContext(Dispatchers.IO) {
        if (host(url).contains("news.google.")) {
            throw AiFehler(
                "E453",
                "Google-News-Links lassen sich nicht direkt laden. Öffne den Artikel im Browser und teile ihn von dort an AI Snip."
            )
        }
        var ueberBrowser = false
        val (endUrl, html) = try {
            Net.get(url, "E450")
        } catch (e: AiFehler) {
            // Manche Seiten (z. B. zeit.de) blocken Programme, aber keine echten Browser → unsichtbarer Browser
            val gesperrt = e.code == "E450" && Regex("HTTP (401|403|429|503)").containsMatchIn(e.message ?: "")
            // Auch bei Zeitüberschreitung (z. B. anti-spiegel.ru) hilft oft der echte Browser-Kern
            if (gesperrt || e.code == "E301") {
                ueberBrowser = true
                WebLeser.html(url, if (e.code == "E301") 45_000 else 25_000) ?: throw blockiert(e.message ?: "")
            } else throw e
        }
        try {
            ausHtml(endUrl, html)
        } catch (e: AiFehler) {
            if (ueberBrowser && e.code == "E452") throw blockiert("kein Artikeltext gefunden") else throw e
        }
    }

    private fun blockiert(grund: String) = AiFehler(
        "E454",
        "Die Seite blockiert den direkten Abruf ($grund). Tipp: „🌐 Im App-Browser öffnen“, dort ggf. Cookies bestätigen und „✂ Zusammenfassen“ tippen."
    )

    /** Liest Titel, Text und Bild aus dem HTML einer Artikelseite. */
    fun ausHtml(endUrl: String, html: String): ArtikelText {
        val titel = Regex("<meta[^>]+property=[\"']og:title[\"'][^>]+content=[\"']([^\"']+)", OPT).find(html)?.groupValues?.get(1)
            ?: Regex("<title[^>]*>(.*?)</title>", OPT).find(html)?.groupValues?.get(1)
            ?: host(endUrl)

        var rumpf = html
        for (tag in listOf("script", "style", "noscript", "header", "footer", "nav", "aside", "form", "figure")) {
            rumpf = rumpf.replace(Regex("<$tag[\\s>].*?</$tag>", OPT), " ")
        }
        val bereich = Regex("<article[\\s>].*?</article>", OPT).findAll(rumpf).maxByOrNull { it.value.length }?.value ?: rumpf
        var text = Regex("<p[\\s>].*?</p>", OPT).findAll(bereich)
            .map { ohneHtml(it.value) }
            .filter { it.length >= 40 }
            .distinct()
            .joinToString("\n\n")

        if (text.length < 400) {
            val jsonText = Regex("\"articleBody\"\\s*:\\s*\"(.*?)(?<!\\\\)\"", OPT).find(html)?.groupValues?.get(1)
            if (jsonText != null && jsonText.length > text.length) {
                text = jsonText.replace("\\n", "\n").replace("\\\"", "\"").replace("\\/", "/")
            }
        }

        val markiert = PAYWALL.any { html.contains(it, ignoreCase = true) }
        val paywall = markiert && text.length < 3000
        if (paywall) DevLog.log("E451", "Bezahlschranke vermutet bei ${host(endUrl)} (${text.length} Zeichen)")
        if (text.length < 150) {
            throw AiFehler(
                if (paywall) "E451" else "E452",
                if (paywall) "Artikel hinter Bezahlschranke – markiere den Text im Browser und wähle „AI Snip“."
                else "Kein Artikeltext gefunden. Tipp: Text im Browser markieren und „AI Snip“ wählen."
            )
        }
        val fotos = try {
            fotos(html, endUrl)
        } catch (_: Exception) {
            emptyList()
        }
        val titelbild = ogBild(html, endUrl) ?: fotos.firstOrNull()?.url ?: ""
        return ArtikelText(ohneHtml(titel), host(endUrl), endUrl, text.take(20_000), paywall, titelbild, fotos = fotos)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Assistent.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Assistent.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.Manifest
import android.app.StatusBarManager
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.drawable.Icon
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.FilterChip
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.core.content.ContextCompat
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch

/** Merkt sich Ergebnisse des Assistenten über dessen Ende hinaus. */
object AssistentErgebnis {
    var zielTab: String? = null
    val hintergrund = CoroutineScope(SupervisorJob() + Dispatchers.IO)
}

private const val SCHRITTE = 7

/** Einrichtungs-Assistent für den ersten Start. */
@Composable
fun Assistent(fertig: () -> Unit) {
    var schritt by rememberSaveable { mutableIntStateOf(0) }
    val auswahl = remember { mutableStateListOf<String>() }
    val ctx = LocalContext.current

    fun weiter() {
        when (schritt) {
            1 -> Einst.zugestimmt = true
            4 -> if (auswahl.isNotEmpty()) {
                val liste = auswahl.toList()
                val app = ctx.applicationContext
                AssistentErgebnis.zielTab = "news"
                AssistentErgebnis.hintergrund.launch {
                    for (name in liste) {
                        val adr = Feeds.VORSCHLAEGE.firstOrNull { it.first == name }?.second ?: continue
                        try {
                            Feeds.hinzufuegen(app, adr, name)
                        } catch (e: Exception) {
                            DevLog.log("E461", "Assistent: $name nicht hinzugefügt (${e.message})")
                        }
                    }
                    try {
                        Feeds.aktualisieren(app)
                    } catch (_: Exception) {
                    }
                }
            }
        }
        if (schritt < SCHRITTE - 1) {
            schritt++
        } else {
            Einst.zugestimmt = true
            Einst.einrichtungFertig = true
            fertig()
        }
    }

    Surface(color = MaterialTheme.colorScheme.background, contentColor = MaterialTheme.colorScheme.onBackground) {
        Column(
            Modifier
                .fillMaxSize()
                .systemBarsPadding()
                .imePadding()
                .padding(horizontal = 20.dp, vertical = 12.dp)
        ) {
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.Center) {
                repeat(SCHRITTE) { i ->
                    Box(
                        Modifier
                            .padding(3.dp)
                            .size(if (i == schritt) 10.dp else 8.dp)
                            .clip(CircleShape)
                            .background(if (i <= schritt) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.outlineVariant)
                    )
                }
            }
            Column(
                Modifier
                    .weight(1f)
                    .fillMaxWidth()
                    .verticalScroll(rememberScrollState())
                    .padding(vertical = 16.dp),
                verticalArrangement = Arrangement.spacedBy(14.dp)
            ) {
                when (schritt) {
                    0 -> SchrittWillkommen()
                    1 -> SchrittDatenschutz()
                    2 -> SchrittKi()
                    3 -> SchrittChats()
                    4 -> SchrittNews(auswahl)
                    5 -> SchrittExtras()
                    else -> SchrittFertig()
                }
            }
            Row(verticalAlignment = Alignment.CenterVertically) {
                if (schritt > 0) TextButton(onClick = { schritt-- }) { Text("Zurück") }
                Spacer(Modifier.weight(1f))
                if (schritt in 2..5) TextButton(onClick = { schritt++ }) { Text("Überspringen") }
                Spacer(Modifier.width(6.dp))
                Button(onClick = { weiter() }) {
                    Text(
                        when (schritt) {
                            0 -> "Los geht's"
                            1 -> "Verstanden"
                            SCHRITTE - 1 -> "App starten"
                            else -> "Weiter"
                        }
                    )
                }
            }
        }
    }
}

@Composable
private fun Ueberschrift(symbol: String, titel: String, text: String) {
    Text(symbol, fontSize = 52.sp, modifier = Modifier.fillMaxWidth(), textAlign = TextAlign.Center)
    Text(
        titel, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold,
        modifier = Modifier.fillMaxWidth(), textAlign = TextAlign.Center
    )
    Text(text, style = MaterialTheme.typography.bodyLarge, modifier = Modifier.fillMaxWidth(), textAlign = TextAlign.Center)
}

@Composable
private fun Punkt(symbol: String, titel: String, text: String) {
    Row(verticalAlignment = Alignment.CenterVertically) {
        Text(symbol, fontSize = 30.sp)
        Spacer(Modifier.width(14.dp))
        Column {
            Text(titel, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
            Text(text, style = MaterialTheme.typography.bodyMedium)
        }
    }
}

@Composable
private fun SchrittWillkommen() {
    Ueberschrift("✂️", "Willkommen bei AI Snip", "Lies in Sekunden, wofür du sonst Minuten brauchst – KI fasst für dich zusammen.")
    Karte {
        Punkt("💬", "Chats", "WhatsApp, SMS, Telegram, Discord … in einer Zusammenfassung.")
        Punkt("📰", "News", "Deine Nachrichtenseiten in einem Feed – mit Überblick auf einen Tipp.")
        Punkt("🔗", "Artikel aus jeder App", "Im Browser teilen → AI Snip fasst den Artikel zusammen.")
        Punkt("🔊", "Vorlesen", "Jede Zusammenfassung lässt sich vorlesen – auch im Hintergrund.")
    }
    Text("Die Einrichtung dauert etwa 2 Minuten.", style = MaterialTheme.typography.bodySmall, modifier = Modifier.fillMaxWidth(), textAlign = TextAlign.Center)
}

@Composable
private fun SchrittDatenschutz() {
    Ueberschrift("🔒", "Deine Daten", "Kurz und ehrlich:")
    Karte {
        Text("• Nachrichten und Artikel werden nur auf diesem Handy gespeichert und nach einer Frist gelöscht.")
        Text("• Erst beim Zusammenfassen gehen die Texte an den KI-Anbieter, den du gleich auswählst.")
        Text("• In Chats stehen auch Nachrichten anderer Personen – bitte verantwortungsvoll nutzen.")
        Text("• API-Keys werden verschlüsselt gespeichert. Die Kosten trägt der Inhaber des Keys.")
    }
}

@Composable
private fun SchrittKi() {
    val clip = LocalClipboardManager.current
    var id by rememberSaveable { mutableStateOf(if (Einst.anbieter in listOf("gemini", "groq", "cerebras", "openai", "claude")) Einst.anbieter else "gemini") }
    var vorschlag by remember { mutableStateOf<String?>(null) }
    val rev = Live.rev
    LaunchedEffect(rev, id) {
        val t = try {
            clip.getText()?.text?.trim().orEmpty()
        } catch (_: Exception) {
            ""
        }
        vorschlag = if (t.length in 20..300 && !t.contains(' ') && t != Einst.key(id)) t else null
    }
    Ueberschrift("🔑", "KI verbinden", "AI Snip braucht einen Schlüssel („API-Key“) eines KI-Anbieters. Tipp: Kostenlos starten mit Google Gemini.")
    Umbruch {
        listOf(
            "gemini" to "Gemini (kostenlos)", "groq" to "Groq (kostenlos)", "cerebras" to "Cerebras (kostenlos)",
            "openai" to "OpenAI", "claude" to "Claude"
        ).forEach { (k, n) ->
            FilterChip(selected = id == k, onClick = {
                id = k
                Einst.anbieter = k
            }, label = { Text(n) })
        }
    }
    val v = vorschlag
    if (v != null) {
        Button(onClick = {
            Einst.setKey(id, v)
            vorschlag = null
        }, modifier = Modifier.fillMaxWidth()) { Text("📋 Kopierten Key übernehmen") }
    }
    androidx.compose.runtime.key(id, Einst.key(id).isNotBlank()) {
        KeyBereich(id)
    }
    if (Einst.bereit(id)) Text("✅ Schlüssel eingetragen – mit „Key prüfen“ kannst du ihn testen.", color = MaterialTheme.colorScheme.primary)
}

@Composable
private fun SchrittChats() {
    val ctx = LocalContext.current
    val aktiv = remember(Live.rev) { listenerAktiv(ctx) }
    Ueberschrift("💬", "Chats sammeln", "Damit AI Snip deine Nachrichten zusammenfassen kann, braucht es Zugriff auf Benachrichtigungen. Optional.")
    if (aktiv) {
        Karte { Text("✅ Zugriff ist aktiv – neue Nachrichten werden ab jetzt gesammelt.", color = MaterialTheme.colorScheme.primary) }
    } else {
        Button(onClick = { ctx.startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS)) }, modifier = Modifier.fillMaxWidth()) {
            Text("Zugriff freigeben")
        }
        Karte("Schalter grau?") {
            Text("1. Unten „App-Info öffnen“ antippen")
            Text("2. Oben rechts auf ⋮ tippen")
            Text("3. „Eingeschränkte Einstellungen zulassen“ wählen")
            Text("4. Zurück und erneut „Zugriff freigeben“")
            OutlinedButton(onClick = {
                ctx.startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${ctx.packageName}")))
            }) { Text("App-Info öffnen") }
        }
    }
}

@Composable
private fun SchrittNews(auswahl: MutableList<String>) {
    Ueberschrift("📰", "Deine News", "Tippe die Seiten an, die du lesen möchtest. Weitere kannst du später jederzeit hinzufügen.")
    Umbruch {
        Feeds.VORSCHLAEGE.forEach { (name, _) ->
            FilterChip(
                selected = name in auswahl,
                onClick = { if (name in auswahl) auswahl.remove(name) else auswahl.add(name) },
                label = { Text(name) }
            )
        }
    }
    if (auswahl.isNotEmpty()) Text("${auswahl.size} ausgewählt – werden im Hintergrund eingerichtet.", style = MaterialTheme.typography.bodySmall)
    RegionAssistent()
}

@Composable
private fun SchrittExtras() {
    val ctx = LocalContext.current
    var kachel by remember { mutableStateOf(false) }
    var erlaubt by remember {
        mutableStateOf(
            Build.VERSION.SDK_INT < 33 ||
                ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED
        )
    }
    val erlaubnis = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { erlaubt = it }
    Ueberschrift("✨", "Praktische Extras", "Alles optional – mit einem Tipp erledigt.")
    Karte("Schnellkachel") {
        Text("Ein Knopf in der Statusleiste fasst deine Chats sofort zusammen.", style = MaterialTheme.typography.bodySmall)
        if (kachel) {
            Text("✅ Hinzugefügt", color = MaterialTheme.colorScheme.primary)
        } else if (Build.VERSION.SDK_INT >= 33) {
            OutlinedButton(onClick = {
                try {
                    val sbm = ctx.getSystemService(StatusBarManager::class.java)
                    sbm.requestAddTileService(
                        ComponentName(ctx, SnipTile::class.java), "AI Snip",
                        Icon.createWithResource(ctx, R.drawable.ic_tile), ctx.mainExecutor
                    ) { ergebnis -> kachel = ergebnis != StatusBarManager.TILE_ADD_REQUEST_RESULT_TILE_NOT_ADDED }
                } catch (e: Exception) {
                    DevLog.log("E800", "Schnellkachel konnte nicht angeboten werden", e)
                }
            }) { Text("Schnellkachel hinzufügen") }
        } else {
            Text("Statusleiste 2× herunterziehen → Stift → „AI Snip“ hineinziehen.", style = MaterialTheme.typography.bodySmall)
        }
    }
    Karte("Benachrichtigungen") {
        Text("Für den Vorlese-Player und Eilmeldungen.", style = MaterialTheme.typography.bodySmall)
        if (erlaubt) {
            Text("✅ Erlaubt", color = MaterialTheme.colorScheme.primary)
        } else {
            OutlinedButton(onClick = { erlaubnis.launch(Manifest.permission.POST_NOTIFICATIONS) }) { Text("Erlauben") }
        }
    }
    Karte("App-Sperre") {
        Schalter("Mit Fingerabdruck / PIN schützen", Einst.sperreAn) { Einst.sperreAn = it }
    }
}

@Composable
private fun SchrittFertig() {
    Ueberschrift("🎉", "Fertig!", "Drei Tipps zum Start:")
    Karte {
        Punkt("🔗", "Artikel teilen", "Im Browser ⋮ → Teilen → AI Snip – die Zusammenfassung erscheint sofort.")
        Punkt("🔊", "Vorlesen", "Unter jeder Zusammenfassung – mit Player unten und in den Benachrichtigungen.")
        Punkt("❓", "Hilfe", "Einstellungen → Hilfe erklärt alle Funktionen. Dort kannst du diese Einrichtung auch neu starten.")
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Backup.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Backup.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject

/** Sichern & Wiederherstellen – ohne API-Keys, Nachrichten und Kosten. */
object Backup {
    private val OHNE = setOf(
        "k_oa", "k_ge", "ausg", "ausg_monat", "letzte", "letzte_akt", "foto_rev", "zugestimmt", "artikel_init", "sperre", "letzte_sicherung"
    )

    fun export(ctx: Context): String {
        val einst = JSONObject()
        for ((k, v) in Einst.p.all) {
            if (k in OHNE || k.startsWith("cache_") || k.startsWith("k_") || k.startsWith("ub_") || v == null) continue
            val typ = when (v) {
                is Boolean -> "b"
                is Int -> "i"
                is Long -> "l"
                is Float -> "f"
                is String -> "s"
                else -> continue
            }
            einst.put(k, JSONObject().put("t", typ).put("v", v))
        }
        val db = Db.get(ctx)
        val quellen = JSONArray()
        db.quellen().forEach { quellen.put(JSONObject().put("url", it.url).put("name", it.name).put("aktiv", it.aktiv).put("fav", it.fav)) }
        val apps = JSONArray()
        db.apps().forEach { apps.put(JSONObject().put("pkg", it.pkg).put("label", it.label).put("an", it.enabled)) }
        return JSONObject()
            .put("aisnip_backup", 1)
            .put("version", BuildConfig.VERSION_NAME)
            .put("einstellungen", einst)
            .put("quellen", quellen)
            .put("apps", apps)
            .toString(2)
    }

    fun import(ctx: Context, text: String): String {
        val o = JSONObject(text)
        if (!o.has("aisnip_backup")) throw AiFehler("E495", "Das ist keine AI-Snip-Sicherung")
        val einst = o.optJSONObject("einstellungen") ?: JSONObject()
        var n = 0
        Einst.put {
            for (k in einst.keys()) {
                if (k in OHNE || k.startsWith("k_")) continue
                val e = einst.getJSONObject(k)
                when (e.getString("t")) {
                    "b" -> putBoolean(k, e.getBoolean("v"))
                    "i" -> putInt(k, e.getInt("v"))
                    "l" -> putLong(k, e.getLong("v"))
                    "f" -> putFloat(k, e.getDouble("v").toFloat())
                    "s" -> putString(k, e.getString("v"))
                }
                n++
            }
        }
        val db = Db.get(ctx)
        val quellen = o.optJSONArray("quellen") ?: JSONArray()
        for (i in 0 until quellen.length()) {
            val q = quellen.getJSONObject(i)
            db.quelleSpeichere(q.getString("url"), q.getString("name"))
            if (!q.optBoolean("aktiv", true)) db.quelleAktiv(q.getString("url"), false)
            if (q.optBoolean("fav", false)) db.quelleFav(q.getString("url"), true)
        }
        val apps = o.optJSONArray("apps") ?: JSONArray()
        for (i in 0 until apps.length()) {
            val a = apps.getJSONObject(i)
            db.appGesehen(a.getString("pkg"), a.optString("label", a.getString("pkg")), a.optBoolean("an"))
            db.setAppEnabled(a.getString("pkg"), a.optBoolean("an"))
        }
        if (Einst.hgTyp == "foto" && !java.io.File(ctx.filesDir, "hintergrund.jpg").exists()) Einst.hgTyp = "standard"
        Alarm.planen(ctx)
        Live.rev++
        return "$n Einstellungen, ${quellen.length()} Quellen und ${apps.length()} Apps übernommen"
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Bezahl.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Bezahl.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.ContentValues
import android.content.Context
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Semaphore
import kotlinx.coroutines.sync.withPermit
import java.util.concurrent.atomic.AtomicBoolean

/**
 * Bezahlartikel erkennen (SPIEGEL+, Z+, BILDplus, WELTplus, F+, SZ Plus …).
 * 1. Beim Einlesen: Markierung in Adresse, Titel oder Rubrik – ohne die Seite zu laden.
 * 2. Beim Vorschaubild: Seitenkopf meldet „isAccessibleForFree: false“ (Standard, den fast alle Verlage nutzen).
 * 3. Beim Öffnen: Bezahlschranke erkannt → gemerkt.
 * Bei eingeschaltetem Schalter werden sie nicht angezeigt (weg = 2). Beim Ausschalten kommen nur die der letzten 24 h zurück.
 */
object Bezahl {
    private val I = RegexOption.IGNORE_CASE
    private val ADRESSE = listOf(
        Regex("/bild-plus/", I), Regex("/plus\\d{4,}", I), Regex("[/_.-]z-?plus\\b", I), Regex("/zplus/", I),
        Regex("/(faz|sz|hb|tsp|spiegel|welt|rp|ksta|haz|mopo|abendblatt|noz|nw|waz)[-_]?plus\\b", I),
        Regex("/plus/", I), Regex("/premium/", I), Regex("[?&]reduced=true", I), Regex("/abo-?artikel", I)
    )
    private val TITEL = listOf(
        Regex("^\\s*(SZ\\s*Plus|SPIEGEL\\s*\\+|WELT\\s*plus|BILD\\s*plus|Handelsblatt\\s*\\+|FAZ\\s*\\+)\\s*[:\\-–|]?\\s", I),
        // Kürzel mit Plus am Anfang: „Z+“, „RN+“, „WAZ+“, „k+“ – nur Großbuchstaben (sonst wäre „Disney+“ betroffen)
        Regex("^\\s*\\(?([A-ZÄÖÜ]{1,7}|k)\\+\\)?\\s*[:\\-–|]?\\s"),
        // „(k+)“, „(S+)“, „(RN+)“ irgendwo im Titel
        Regex("\\(([A-ZÄÖÜ]{1,7}|k)\\+\\)"),
        Regex("\\[(Plus|Premium|Abo|Paywall)\\]", I), Regex("^\\s*(Plus|Premium|Abo)\\s*[:|]", I)
    )
    private val RUBRIK = Regex("(^|\\s)(\\w*plus|\\w+\\+|premium|abo-?inhalt|paid|paywall)(\\s|$)", I)
    private val KOPF = listOf(
        Regex("[\"']isAccessibleForFree[\"']\\s*:\\s*[\"']?(false|0)\\b", I),
        Regex("<meta[^>]+(article:content_tier|content_tier)[\"'][^>]*content=[\"']locked", I),
        Regex("<meta[^>]+content=[\"']locked[\"'][^>]*(article:content_tier|content_tier)", I)
    )

    /** Verlage mit Bezahlangebot – deren neue Artikel werden im Hintergrund geprüft. Kostenlose Seiten nicht (spart Daten). */
    private val VERLAGE = setOf(
        "spiegel.de", "zeit.de", "faz.net", "sueddeutsche.de", "sz.de", "welt.de", "bild.de", "handelsblatt.com",
        "tagesspiegel.de", "stern.de", "kicker.de", "ruhrnachrichten.de", "waz.de", "wr.de", "nrz.de", "wp.de", "ikz-online.de",
        "rp-online.de", "ksta.de", "rundschau-online.de", "haz.de", "neuepresse.de", "mopo.de", "abendblatt.de",
        "nordsee-zeitung.de", "noz.de", "nwzonline.de", "weser-kurier.de", "shz.de", "ln-online.de", "kn-online.de",
        "lvz.de", "saechsische.de", "mz.de", "volksstimme.de", "freiepresse.de", "augsburger-allgemeine.de",
        "stuttgarter-zeitung.de", "stuttgarter-nachrichten.de", "badische-zeitung.de", "morgenpost.de", "wa.de",
        "westfalen-blatt.de", "nw.de", "mt.de", "wn.de", "heise.de", "manager-magazin.de", "capital.de", "wiwo.de",
        "businessinsider.de", "nzz.ch", "derstandard.at", "diepresse.com", "kurier.at", "tagesanzeiger.ch", "focus.de",
        "berliner-zeitung.de", "rheinpfalz.de", "allgemeine-zeitung.de", "hna.de", "mainpost.de", "nordbayern.de", "pnp.de"
    )

    private fun host(link: String): String = try {
        (android.net.Uri.parse(link).host ?: "").removePrefix("www.").lowercase()
    } catch (_: Exception) {
        ""
    }

    private fun gelernt(): Set<String> = Einst.bezahlSeiten.split("|").filter { it.isNotBlank() }.toSet()

    /** Gehört der Artikel zu einer Seite mit Bezahlangebot (bekannt oder gelernt)? */
    fun pruefSeite(link: String): Boolean {
        val h = host(link)
        if (h.isEmpty() || h.contains("news.google.")) return false
        return (VERLAGE + gelernt()).any { h == it || h.endsWith(".$it") }
    }

    /** Hier wurde eine Bezahlschranke gefunden → Seite kommt auf die Prüfliste. */
    private fun lerneSeite(link: String) {
        val h = host(link)
        if (h.isEmpty() || h.contains("news.google.") || pruefSeite(link)) return
        Einst.bezahlSeiten = (gelernt() + h).joinToString("|")
    }

    /** Videoseite? (Seitentyp „video“ oder ein Video als Hauptinhalt) */
    fun istVideoSeite(html: String): Boolean =
        Regex("<meta[^>]+property=[\"']og:type[\"'][^>]*content=[\"']video", I).containsMatchIn(html) ||
            Regex("<meta[^>]+content=[\"']video[^\"']*[\"'][^>]*property=[\"']og:type", I).containsMatchIn(html) ||
            Regex("<meta[^>]+property=[\"']og:video(:url|:secure_url)?[\"']", I).containsMatchIn(html)

    fun beimEinlesen(titel: String, link: String, rubrik: String): Boolean =
        ADRESSE.any { it.containsMatchIn(link) } || TITEL.any { it.containsMatchIn(titel) } ||
            (rubrik.isNotBlank() && RUBRIK.containsMatchIn(rubrik.trim()))

    fun imSeitenkopf(html: String): Boolean = KOPF.any { it.containsMatchIn(html) }

    /** Nachträglich erkannt (Seitenkopf oder beim Öffnen). */
    fun gefunden(link: String, ausblenden: Boolean) {
        lerneSeite(link)
        try {
            val db = Db.get(App.ctx).writableDatabase
            val cv = ContentValues().apply {
                put("bezahl", 1)
                if (ausblenden && Einst.ohneBezahl) put("weg", 2)
            }
            val n = db.update("feed", cv, "(link = ? OR original = ?) AND weg != 1", arrayOf(link, link))
            if (n > 0 && ausblenden && Einst.ohneBezahl) Live.rev++
        } catch (e: Exception) {
            DevLog.log("E465", "Bezahlartikel nicht gemerkt", e)
        }
    }

    /** Schalter umgelegt. An: erkannte Bezahlartikel verstecken. Aus: nur die der letzten 24 h zurückholen. */
    fun umschalten(ctx: Context, an: Boolean) {
        Einst.ohneBezahl = an
        val db = Db.get(ctx).writableDatabase
        if (an) {
            db.execSQL("UPDATE feed SET weg = 2 WHERE weg = 0 AND bezahl = 1")
        } else {
            val grenze = System.currentTimeMillis() - 24 * 3_600_000L
            db.execSQL("UPDATE feed SET weg = 0 WHERE weg = 3")
            db.execSQL("UPDATE feed SET weg = 0 WHERE weg = 2 AND ts >= $grenze")
            // Ältere bleiben dauerhaft weg (kommen auch beim Aktualisieren nicht wieder)
            db.execSQL("UPDATE feed SET weg = 1 WHERE weg = 2")
        }
        Live.rev++
    }

    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val laeuft = AtomicBoolean(false)

    /**
     * Neue Artikel von Seiten mit Bezahlangebot warten kurz (weg = 3), bis ihr Seitenanfang geprüft ist –
     * so blitzen Bezahlartikel gar nicht erst im Feed auf. Kostenlose kommen nach wenigen Sekunden dazu.
     */
    fun imHintergrund(ctx: Context) {
        if (!laeuft.compareAndSet(false, true)) return
        val app = ctx.applicationContext
        bereich.launch {
            try {
                pruefen(app)
            } catch (e: Exception) {
                DevLog.log("E465", "Bezahl-Prüfung fehlgeschlagen", e)
            } finally {
                // Was nicht geprüft werden konnte, trotzdem zeigen
                try {
                    Db.get(app).writableDatabase.execSQL("UPDATE feed SET weg = 0 WHERE weg = 3")
                } catch (_: Exception) {
                }
                laeuft.set(false)
                Live.rev++
            }
        }
    }

    private suspend fun pruefen(ctx: Context) {
        val db = Db.get(ctx)
        val offen = mutableListOf<String>()
        db.readableDatabase.rawQuery("SELECT link FROM feed WHERE weg = 3 ORDER BY ts DESC LIMIT 120", null).use { c ->
            while (c.moveToNext()) offen += c.getString(0)
        }
        if (offen.isEmpty()) return
        val wlan = imWlan(ctx)
        val sperre = Semaphore(4)
        coroutineScope {
            offen.map { link ->
                async(Dispatchers.IO) {
                    sperre.withPermit {
                        val html = try {
                            Net.kopf(link, if (wlan) 200_000 else 120_000)
                        } catch (_: Exception) {
                            null
                        }
                        val w = db.writableDatabase
                        when {
                            html != null && imSeitenkopf(html) -> {
                                w.execSQL("UPDATE feed SET bezahl = 1, weg = ${if (Einst.ohneBezahl) 2 else 0} WHERE link = ?", arrayOf(link))
                            }
                            else -> {
                                if (html != null && istVideoSeite(html)) w.execSQL("UPDATE feed SET video = 1 WHERE link = ?", arrayOf(link))
                                w.execSQL("UPDATE feed SET weg = 0 WHERE link = ? AND weg = 3", arrayOf(link))
                            }
                        }
                    }
                }
            }.awaitAll()
        }
    }

    /** Übersprungene älter als 24 h endgültig ausblenden – sie sollen beim Ausschalten nicht mehr auftauchen. */
    fun aufraeumen(ctx: Context) {
        try {
            val grenze = System.currentTimeMillis() - 24 * 3_600_000L
            Db.get(ctx).writableDatabase.execSQL("UPDATE feed SET weg = 1 WHERE weg = 2 AND ts < $grenze")
            // Hängengebliebene Prüfungen (App beendet) freigeben
            if (!laeuft.get()) Db.get(ctx).writableDatabase.execSQL("UPDATE feed SET weg = 0 WHERE weg = 3")
        } catch (_: Exception) {
        }
    }

    /** Zahl der übersprungenen Bezahlartikel der letzten 24 Stunden. */
    fun uebersprungen(ctx: Context): Int = try {
        val grenze = System.currentTimeMillis() - 24 * 3_600_000L
        Db.get(ctx).readableDatabase.rawQuery("SELECT COUNT(*) FROM feed WHERE weg = 2 AND ts >= ?", arrayOf(grenze.toString()))
            .use { if (it.moveToFirst()) it.getInt(0) else 0 }
    } catch (_: Exception) {
        0
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Bilder.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Bilder.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.drawable.BitmapDrawable
import android.net.ConnectivityManager
import android.provider.MediaStore
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.rememberTransformableState
import androidx.compose.foundation.gestures.transformable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.core.content.FileProvider
import coil.compose.AsyncImage
import coil.imageLoader
import coil.request.ImageRequest
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

/** Dürfen gerade Bilder geladen werden? (Einstellung Immer / Nur WLAN / Aus) */
fun bilderErlaubt(ctx: Context): Boolean = when (Einst.bilder) {
    "aus" -> false
    "wlan" -> {
        val cm = ctx.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        cm.isActiveNetworkMetered.not()
    }
    else -> true
}

private val QUELLFARBEN = listOf(
    0xFF1565C0, 0xFF2E7D32, 0xFFAD1457, 0xFF6A1B9A, 0xFFEF6C00, 0xFF00838F, 0xFF4E342E, 0xFF37474F
).map { Color(it) }

fun quellFarbe(quelle: String): Color = QUELLFARBEN[Math.floorMod(quelle.hashCode(), QUELLFARBEN.size)]

private val THEMEN = listOf(
    "⚽" to listOf("fußball", "bundesliga", "sport", "tor ", "olymp", "tennis", "formel"),
    "💶" to listOf("wirtschaft", "euro", "preis", "inflation", "börse", "aktie", "steuer", "rente", "zins", "bank", "unternehm"),
    "🏛️" to listOf("regierung", "bundestag", "partei", "minister", "kanzler", "wahl", "politik", "gesetz", "spd", "cdu", "afd", "grüne", "fdp"),
    "🌍" to listOf("ukraine", "russland", "china", "usa", "krieg", "israel", "nato", "eu-", "präsident"),
    "🩺" to listOf("gesundheit", "krank", "klinik", "arzt", "virus", "medizin", "pflege"),
    "💻" to listOf("ki ", "künstliche intelligenz", "digital", "internet", "apple", "google", "handy", "software", "cyber"),
    "🔬" to listOf("studie", "forscher", "wissenschaft", "weltall", "klima"),
    "🌦️" to listOf("wetter", "unwetter", "sturm", "hitze", "schnee", "regen"),
    "🚗" to listOf("auto", "bahn", "verkehr", "flug", "stau"),
    "🎭" to listOf("film", "musik", "kultur", "konzert", "star", "promi")
)

fun themenSymbol(titel: String): String {
    val t = " ${titel.lowercase()} "
    return THEMEN.firstOrNull { (_, woerter) -> woerter.any { t.contains(it) } }?.first ?: "📰"
}

/** Gestaltete Ersatzkarte, wenn kein Foto vorhanden ist. */
@Composable
fun Themenkarte(titel: String, quelle: String, modifier: Modifier = Modifier) {
    val f = quellFarbe(quelle)
    Box(
        modifier.background(Brush.linearGradient(listOf(f, f.copy(red = f.red * 0.4f, green = f.green * 0.4f, blue = f.blue * 0.4f)))),
        contentAlignment = Alignment.Center
    ) {
        Column(horizontalAlignment = Alignment.CenterHorizontally) {
            Text(themenSymbol(titel), fontSize = 44.sp)
            Text(quelle, color = Color.White.copy(alpha = 0.85f), style = MaterialTheme.typography.labelLarge)
        }
    }
}

/** Artikelbild mit Lupe. Fehlt das Bild, wird es (falls erlaubt) von der Seite nachgeladen, sonst Themenkarte. */
@Composable
fun ArtikelBild(
    bildUrl: String,
    link: String,
    titel: String,
    quelle: String,
    hoehe: Dp = 190.dp,
    nachladen: Boolean = true,
    onKlick: (() -> Unit)? = null,
    modifier: Modifier = Modifier,
    ecken: Dp = 12.dp
) {
    val ctx = LocalContext.current
    val erlaubt = remember(Einst.rev) { bilderErlaubt(ctx) }
    var bild by remember(link, bildUrl) { mutableStateOf(bildUrl) }
    var gross by remember { mutableStateOf(false) }

    LaunchedEffect(link, erlaubt) {
        if (erlaubt && nachladen && bild.isEmpty() && link.startsWith("http")) {
            val neu = try {
                Feeds.ogBild(link)
            } catch (_: Exception) {
                null
            }
            bild = neu ?: "-"
            Db.get(ctx).setBild(link, bild)
        }
    }

    val zeigen = erlaubt && bild.startsWith("http")
    Box(
        modifier
            .fillMaxWidth()
            .then(if (hoehe != Dp.Unspecified) Modifier.height(hoehe) else Modifier)
            .clip(RoundedCornerShape(ecken))
            .then(if (onKlick != null) Modifier.clickable { onKlick() } else Modifier)
    ) {
        Themenkarte(titel, quelle, Modifier.fillMaxSize())
        if (zeigen) {
            AsyncImage(
                model = ImageRequest.Builder(ctx).data(bild).crossfade(true).build(),
                contentDescription = titel,
                contentScale = ContentScale.Crop,
                modifier = Modifier.fillMaxSize()
            )
            IconButton(
                onClick = { gross = true },
                modifier = Modifier
                    .align(Alignment.TopEnd)
                    .padding(6.dp)
                    .size(36.dp)
                    .background(Color.Black.copy(alpha = 0.45f), CircleShape)
            ) {
                Icon(Icons.Default.Search, contentDescription = "Bild vergrößern", tint = Color.White)
            }
        }
    }
    if (gross) BildVollbild(bild, titel) { gross = false }
}

/** Kleines Logo der Quelle. */
@Composable
fun QuellenLogo(link: String) {
    val ctx = LocalContext.current
    if (Einst.bilder == "aus") return
    val host = ArtikelLeser.host(link)
    AsyncImage(
        model = ImageRequest.Builder(ctx).data("https://www.google.com/s2/favicons?domain=$host&sz=64").build(),
        contentDescription = null,
        modifier = Modifier
            .size(16.dp)
            .clip(RoundedCornerShape(3.dp))
    )
}

/** Vollbild mit Zoom (zwei Finger oder Doppeltippen), Teilen und Speichern. */
@Composable
fun BildVollbild(url: String, titel: String, onClose: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var zoom by remember { mutableFloatStateOf(1f) }
    var versatz by remember { mutableStateOf(Offset.Zero) }
    var meldung by remember { mutableStateOf<String?>(null) }
    // Knöpfe oben: nach 2 Sekunden ausblenden, bei jeder Berührung wieder zeigen
    var beruehrt by remember { mutableIntStateOf(0) }
    var knoepfe by remember { mutableStateOf(true) }
    LaunchedEffect(beruehrt) {
        knoepfe = true
        kotlinx.coroutines.delay(2_000)
        knoepfe = false
    }
    val zustand = rememberTransformableState { z, pan, _ ->
        zoom = (zoom * z).coerceIn(1f, 6f)
        versatz = if (zoom == 1f) Offset.Zero else versatz + pan
    }
    Dialog(
        onDismissRequest = onClose,
        properties = DialogProperties(usePlatformDefaultWidth = false, decorFitsSystemWindows = false)
    ) {
        Box(
            Modifier
                .fillMaxSize()
                .background(Color.Black)
                .pointerInput(Unit) {
                    awaitPointerEventScope {
                        while (true) {
                            val e = awaitPointerEvent(androidx.compose.ui.input.pointer.PointerEventPass.Initial)
                            if (e.type == androidx.compose.ui.input.pointer.PointerEventType.Press ||
                                e.type == androidx.compose.ui.input.pointer.PointerEventType.Move
                            ) beruehrt++
                        }
                    }
                }
        ) {
            AsyncImage(
                model = url,
                contentDescription = titel,
                contentScale = ContentScale.Fit,
                modifier = Modifier
                    .fillMaxSize()
                    .pointerInput(Unit) {
                        detectTapGestures(onDoubleTap = {
                            if (zoom > 1f) {
                                zoom = 1f
                                versatz = Offset.Zero
                            } else {
                                zoom = 2.5f
                            }
                        })
                    }
                    .transformable(zustand)
                    .graphicsLayer(scaleX = zoom, scaleY = zoom, translationX = versatz.x, translationY = versatz.y)
            )
            androidx.compose.animation.AnimatedVisibility(
                visible = knoepfe,
                enter = androidx.compose.animation.fadeIn(),
                exit = androidx.compose.animation.fadeOut()
            ) {
            Column(
                Modifier
                    .fillMaxWidth()
                    .background(Brush.verticalGradient(listOf(Color.Black.copy(alpha = 0.75f), Color.Transparent)))
                    .statusBarsPadding()
                    .padding(start = 12.dp, end = 4.dp, top = 8.dp, bottom = 16.dp)
            ) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(
                        titel, color = Color.White, maxLines = 2, overflow = TextOverflow.Ellipsis,
                        modifier = Modifier.weight(1f), style = MaterialTheme.typography.bodyMedium
                    )
                    IconButton(onClick = onClose) { Icon(Icons.Default.Close, contentDescription = "Schließen", tint = Color.White) }
                }
                Row(horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                    OutlinedButton(onClick = {
                        scope.launch {
                            val b = ladeBitmap(ctx, url)
                            if (b != null) teileBild(ctx, b, titel) else meldung = "E480: Bild nicht verfügbar"
                        }
                    }) { Text("Teilen", color = Color.White) }
                    OutlinedButton(onClick = {
                        scope.launch {
                            val b = ladeBitmap(ctx, url)
                            meldung = if (b != null && speichereBild(ctx, b)) "Gespeichert (Bilder/AI Snip)" else "E480: Speichern fehlgeschlagen"
                        }
                    }) { Text("Speichern", color = Color.White) }
                }
                val m = meldung
                if (m != null) Text(m, color = Color.White, style = MaterialTheme.typography.bodySmall)
            }
            }
        }
    }
}

suspend fun ladeBitmap(ctx: Context, url: String): Bitmap? = try {
    val req = ImageRequest.Builder(ctx).data(url).allowHardware(false).build()
    (ctx.imageLoader.execute(req).drawable as? BitmapDrawable)?.bitmap
} catch (e: Exception) {
    DevLog.log("E480", "Bild nicht ladbar", e)
    null
}

suspend fun speichereBild(ctx: Context, b: Bitmap): Boolean = withContext(Dispatchers.IO) {
    try {
        val werte = ContentValues().apply {
            put(MediaStore.Images.Media.DISPLAY_NAME, "AISnip_${System.currentTimeMillis()}.jpg")
            put(MediaStore.Images.Media.MIME_TYPE, "image/jpeg")
            put(MediaStore.Images.Media.RELATIVE_PATH, "Pictures/AI Snip")
        }
        val uri = ctx.contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, werte) ?: return@withContext false
        ctx.contentResolver.openOutputStream(uri)?.use { b.compress(Bitmap.CompressFormat.JPEG, 92, it) }
        true
    } catch (e: Exception) {
        DevLog.log("E480", "Bild konnte nicht gespeichert werden", e)
        false
    }
}

/** Speichert ein Bild im Cache und öffnet das Teilen-Menü (Bild + optionaler Text). */
suspend fun teileBild(ctx: Context, b: Bitmap, text: String, png: Boolean = false) {
    try {
        val datei = withContext(Dispatchers.IO) {
            val ordner = File(ctx.cacheDir, "teilen").apply { mkdirs() }
            ordner.listFiles()?.forEach { it.delete() }
            val f = File(ordner, "ai_snip_${System.currentTimeMillis()}." + if (png) "png" else "jpg")
            f.outputStream().use {
                b.compress(if (png) Bitmap.CompressFormat.PNG else Bitmap.CompressFormat.JPEG, 92, it)
            }
            f
        }
        val uri = FileProvider.getUriForFile(ctx, "com.mishkarockheart.aisnip.dateien", datei)
        val i = Intent(Intent.ACTION_SEND)
            .setType(if (png) "image/png" else "image/jpeg")
            .putExtra(Intent.EXTRA_STREAM, uri)
            .putExtra(Intent.EXTRA_TEXT, text)
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        ctx.startActivity(Intent.createChooser(i, "Teilen").addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION))
    } catch (e: Exception) {
        DevLog.log("E490", "Teilen des Bildes fehlgeschlagen", e)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Browser.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Browser.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.annotation.SuppressLint
import android.content.Context
import android.graphics.Bitmap
import android.os.Handler
import android.os.Looper
import android.webkit.CookieManager
import android.webkit.WebSettings
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material3.Button
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import kotlinx.coroutines.withTimeoutOrNull
import org.json.JSONArray
import kotlin.coroutines.resume
import kotlinx.coroutines.sync.withLock

/** Gemeinsame Einstellungen: echter Chrome-Kern, ohne „wv“-Kennung (manche Seiten sperren sonst). */
@SuppressLint("SetJavaScriptEnabled")
private fun WebView.einrichten(ctx: Context) {
    settings.javaScriptEnabled = true
    settings.domStorageEnabled = true
    settings.loadWithOverviewMode = true
    settings.useWideViewPort = true
    settings.userAgentString = WebSettings.getDefaultUserAgent(ctx).replace("; wv", "")
    CookieManager.getInstance().setAcceptCookie(true)
    CookieManager.getInstance().setAcceptThirdPartyCookies(this, true)
}

private const val HTML_JS = "(function(){return document.documentElement.outerHTML;})()"

/** Wandelt das Ergebnis von evaluateJavascript (JSON-Zeichenkette) in Text um. */
private fun jsText(r: String?): String? = try {
    if (r == null || r == "null") null else JSONArray("[$r]").getString(0)
} catch (_: Exception) {
    null
}

/** Unsichtbarer Browser: lädt Seiten, die einfache Abrufe blockieren (HTTP 403). */
object WebLeser {
    /** Gibt (Adresse, HTML) zurück oder null, wenn die Seite nicht lädt. */
    suspend fun html(url: String, wartenMs: Long = 25_000): Pair<String, String>? = withContext(Dispatchers.Main) {
        var wv: WebView? = null
        try {
            withTimeoutOrNull(wartenMs) {
                suspendCancellableCoroutine<Pair<String, String>?> { fort ->
                    val ctx = App.ctx
                    val handler = Handler(Looper.getMainLooper())
                    var fertig = false
                    val w = WebView(ctx)
                    wv = w
                    w.einrichten(ctx)
                    val holen = Runnable {
                        if (fertig) return@Runnable
                        w.evaluateJavascript(HTML_JS) { r ->
                            if (fertig) return@evaluateJavascript
                            fertig = true
                            val html = jsText(r)
                            fort.resume(if (html.isNullOrBlank()) null else (w.url ?: url) to html)
                        }
                    }
                    w.webViewClient = object : WebViewClient() {
                        override fun onPageStarted(view: WebView?, u: String?, favicon: Bitmap?) {
                            handler.removeCallbacks(holen)
                        }

                        override fun onPageFinished(view: WebView?, u: String?) {
                            // Kurz warten: Schutzseiten leiten oft per Skript weiter
                            handler.removeCallbacks(holen)
                            handler.postDelayed(holen, 2_500)
                        }
                    }
                    fort.invokeOnCancellation {
                        fertig = true
                        handler.removeCallbacks(holen)
                    }
                    w.loadUrl(url)
                }
            }
        } catch (e: Exception) {
            DevLog.log("E454", "Unsichtbarer Browser fehlgeschlagen", e)
            null
        } finally {
            wv?.let {
                it.stopLoading()
                it.destroy()
            }
            CookieManager.getInstance().flush()
        }
    }
}

/**
 * Ersatzbilder: Manche Seiten (z. B. BILD) sperren einfache Abrufe. Dann liest ein unsichtbarer
 * Browser nur das Vorschaubild (og:image) aus – ohne Bilder zu laden, immer nur eine Seite gleichzeitig.
 */
object BildErsatz {
    private val einzeln = kotlinx.coroutines.sync.Mutex()
    private val fehlschlaege = java.util.concurrent.ConcurrentHashMap<String, Int>()
    private const val OG_JS = "(function(){var m=document.querySelector('meta[property=\"og:image\"],meta[name=\"og:image\"]," +
        "meta[name=\"twitter:image\"],meta[property=\"twitter:image\"]');return m?(m.content||''):'';})()"

    suspend fun og(url: String, host: String): String? {
        // Seiten ohne Erfolg nach 3 Versuchen in dieser Sitzung nicht weiter belasten
        if ((fehlschlaege[host] ?: 0) >= 3) return null
        val r = einzeln.withLock { lesen(url) }
        if (r.isNullOrBlank()) {
            fehlschlaege[host] = (fehlschlaege[host] ?: 0) + 1
            return null
        }
        fehlschlaege.remove(host)
        return try {
            java.net.URL(java.net.URL(url), r.replace("&amp;", "&")).toString()
        } catch (_: Exception) {
            null
        }
    }

    private suspend fun lesen(url: String): String? = withContext(Dispatchers.Main) {
        var wv: WebView? = null
        try {
            withTimeoutOrNull(20_000) {
                suspendCancellableCoroutine<String?> { fort ->
                    val ctx = App.ctx
                    val handler = Handler(Looper.getMainLooper())
                    var fertig = false
                    val w = WebView(ctx)
                    wv = w
                    w.einrichten(ctx)
                    w.settings.blockNetworkImage = true
                    var versuche = 0
                    lateinit var holen: Runnable
                    holen = Runnable {
                        if (fertig) return@Runnable
                        w.evaluateJavascript(OG_JS) { r ->
                            if (fertig) return@evaluateJavascript
                            val v = jsText(r)
                            versuche++
                            if (!v.isNullOrBlank() || versuche >= 4) {
                                fertig = true
                                fort.resume(v?.takeIf { it.isNotBlank() })
                            } else {
                                handler.postDelayed(holen, 1_500)
                            }
                        }
                    }
                    w.webViewClient = object : WebViewClient() {
                        override fun onPageFinished(view: WebView?, u: String?) {
                            handler.removeCallbacks(holen)
                            handler.postDelayed(holen, 800)
                        }
                    }
                    fort.invokeOnCancellation {
                        fertig = true
                        handler.removeCallbacks(holen)
                    }
                    w.loadUrl(url)
                }
            }
        } catch (e: Exception) {
            DevLog.log("E454", "Ersatzbild fehlgeschlagen", e)
            null
        } finally {
            wv?.let {
                it.stopLoading()
                it.destroy()
            }
        }
    }
}

/**
 * Sichtbarer App-Browser: Seite ansehen, Cookie-Banner bestätigen oder anmelden,
 * dann „✂ Zusammenfassen“ – der Text wird direkt aus der Seite gelesen.
 * Die Bestätigung bleibt gespeichert, danach klappt auch der automatische Abruf.
 */
@Composable
fun AppBrowser(url: String, onArtikel: (ArtikelText) -> Unit, onClose: () -> Unit) {
    val scope = rememberCoroutineScope()
    var webView by remember { mutableStateOf<WebView?>(null) }
    var laedt by remember { mutableStateOf(true) }
    var liest by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }
    var adresse by remember { mutableStateOf(url) }

    DisposableEffect(Unit) {
        onDispose {
            webView?.let {
                it.stopLoading()
                it.destroy()
            }
            CookieManager.getInstance().flush()
        }
    }

    Dialog(onDismissRequest = onClose, properties = DialogProperties(usePlatformDefaultWidth = false, decorFitsSystemWindows = false)) {
        Surface(Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.surface) {
            Column(Modifier.fillMaxSize().statusBarsPadding().navigationBarsPadding()) {
                Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth().padding(end = 8.dp)) {
                    IconButton(onClick = onClose) { Icon(Icons.Default.Close, contentDescription = "Schließen") }
                    Text(
                        ArtikelLeser.host(adresse),
                        style = MaterialTheme.typography.labelLarge,
                        maxLines = 1, overflow = TextOverflow.Ellipsis,
                        modifier = Modifier.weight(1f)
                    )
                    Button(
                        onClick = {
                            val w = webView ?: return@Button
                            liest = true
                            meldung = null
                            w.evaluateJavascript(HTML_JS) { r ->
                                val html = jsText(r)
                                val endUrl = w.url ?: adresse
                                scope.launch {
                                    try {
                                        if (html.isNullOrBlank()) throw AiFehler("E454", "Seite noch nicht geladen")
                                        val a = withContext(Dispatchers.Default) { ArtikelLeser.ausHtml(endUrl, html) }
                                        onArtikel(a)
                                    } catch (e: AiFehler) {
                                        meldung = "${e.code}: ${e.message}"
                                    } catch (e: Exception) {
                                        meldung = "E454: ${e.javaClass.simpleName}"
                                    } finally {
                                        liest = false
                                    }
                                }
                            }
                        },
                        enabled = !liest
                    ) { Text(if (liest) "Liest …" else "✂ Zusammenfassen") }
                }
                Text(
                    meldung ?: "Cookie-Hinweis bestätigen oder anmelden, dann „✂ Zusammenfassen“ tippen.",
                    style = MaterialTheme.typography.bodySmall,
                    color = if (meldung != null) MaterialTheme.colorScheme.error else MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(horizontal = 16.dp, vertical = 4.dp)
                )
                if (laedt) LinearProgressIndicator(Modifier.fillMaxWidth())
                AndroidView(
                    factory = { c ->
                        WebView(c).apply {
                            einrichten(c)
                            webViewClient = object : WebViewClient() {
                                override fun onPageStarted(view: WebView?, u: String?, favicon: Bitmap?) {
                                    laedt = true
                                    if (u != null) adresse = u
                                }

                                override fun onPageFinished(view: WebView?, u: String?) {
                                    laedt = false
                                    if (u != null) adresse = u
                                }
                            }
                            loadUrl(url)
                            webView = this
                        }
                    },
                    modifier = Modifier.fillMaxWidth().weight(1f)
                )
            }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/ChatBilder.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/ChatBilder.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Notification
import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.drawable.Icon
import android.net.Uri
import android.os.Bundle
import androidx.core.graphics.drawable.IconCompat
import androidx.core.graphics.drawable.toBitmap
import java.io.ByteArrayOutputStream
import java.io.File

/** Speichert Bilder und Profilbilder aus Chat-Benachrichtigungen lokal (werden mit der Löschfrist entfernt). */
object ChatBilder {

    fun ordner(ctx: Context): File = File(ctx.filesDir, "chatbilder").apply { mkdirs() }

    private fun verkleinern(b: Bitmap, max: Int): Bitmap {
        val gross = maxOf(b.width, b.height)
        if (gross <= max) return b
        val f = max.toFloat() / gross
        return Bitmap.createScaledBitmap(b, (b.width * f).toInt().coerceAtLeast(1), (b.height * f).toInt().coerceAtLeast(1), true)
    }

    fun speichern(ctx: Context, b: Bitmap, name: String, max: Int = 1280): String? = try {
        val f = File(ordner(ctx), "$name.jpg")
        f.outputStream().use { verkleinern(b, max).compress(Bitmap.CompressFormat.JPEG, 85, it) }
        f.absolutePath
    } catch (e: Exception) {
        DevLog.log("E485", "Chat-Bild nicht speicherbar", e)
        null
    }

    /** Bild aus einer Nachricht (data-URI einer MessagingStyle-Nachricht). */
    fun ausUri(ctx: Context, uri: Uri?, mime: String?, name: String): String? {
        if (uri == null || mime == null || !mime.startsWith("image/")) return null
        return try {
            val b = ctx.contentResolver.openInputStream(uri)?.use { BitmapFactory.decodeStream(it) } ?: return null
            speichern(ctx, b, name)
        } catch (_: SecurityException) {
            null // Viele Apps geben das Originalbild nicht frei – dann bleibt es beim Platzhalter
        } catch (_: Exception) {
            null
        }
    }

    /** Großes Bild einer Benachrichtigung (BigPictureStyle). */
    fun ausExtras(ctx: Context, ex: Bundle, name: String): String? {
        val b: Bitmap? = try {
            @Suppress("DEPRECATION")
            (ex.get(Notification.EXTRA_PICTURE) as? Bitmap)
                ?: (ex.get(Notification.EXTRA_PICTURE_ICON) as? Icon)?.loadDrawable(ctx)?.toBitmap()
        } catch (_: Exception) {
            null
        }
        return b?.let { speichern(ctx, it, name) }
    }

    /** Profilbild eines Absenders (wird pro Absender nur einmal am Tag neu gespeichert). */
    fun avatar(ctx: Context, icon: IconCompat?, schluessel: String): String {
        val f = File(ordner(ctx), "av_" + sha(schluessel).take(16) + ".jpg")
        if (f.exists() && System.currentTimeMillis() - f.lastModified() < 86_400_000L) return f.absolutePath
        if (icon == null) return if (f.exists()) f.absolutePath else ""
        return try {
            val b = icon.loadDrawable(ctx)?.toBitmap(160, 160) ?: return ""
            speichern(ctx, b, f.nameWithoutExtension, 160) ?: ""
        } catch (_: Exception) {
            ""
        }
    }

    fun avatarAusIcon(ctx: Context, icon: Icon?, schluessel: String): String =
        avatar(ctx, icon?.let { IconCompat.createFromIcon(ctx, it) }, schluessel)

    /** Entfernt Bilder, die älter als die Löschfrist sind. */
    fun aufraeumen(ctx: Context) {
        val grenze = System.currentTimeMillis() - Einst.loeschTage * 86_400_000L
        ordner(ctx).listFiles()?.forEach { if (it.lastModified() < grenze) it.delete() }
    }

    /** Für „Bilder an die KI senden“: verkleinertes JPEG als Bytes. */
    fun fuerKi(pfad: String): ByteArray? = try {
        val b = BitmapFactory.decodeFile(pfad) ?: null
        b?.let {
            val out = ByteArrayOutputStream()
            verkleinern(it, 768).compress(Bitmap.CompressFormat.JPEG, 70, out)
            out.toByteArray()
        }
    } catch (_: Exception) {
        null
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Chats.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Chats.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Notification
import android.content.ContentValues
import android.content.Context
import androidx.core.app.NotificationCompat
import java.io.File

/** Chat-Namen vereinheitlichen und System-Meldungen der Messenger erkennen. */
object ChatName {
    private val I = RegexOption.IGNORE_CASE

    // WhatsApp hängt bei Gruppen die Anzahl an: „Beilroder Fanclub (9 Nachrichten)“ → „Beilroder Fanclub“.
    // Achtung: WhatsApp nutzt dabei unsichtbare Richtungszeichen und geschützte Leerzeichen.
    private val UNSICHTBAR = Regex("[\u200B-\u200F\u202A-\u202E\u2060-\u2069\uFEFF]")
    private val LEER = Regex("[\u00A0\u2007\u202F\u2009\u200A\\s]+")
    private val ZAEHLER = listOf(
        // „(10 Nachrichten)“, „(3 neue Nachrichten)“, „(5 messages)“ – jede Sprache: Zahl + 1–2 Wörter in Klammern
        Regex("""\s*\(\s*\d+\s+\p{L}+(\s+\p{L}+)?\s*\)\s*$"""),
        Regex("""\s*[:·–-]\s*\d+\s+(neue\s+|new\s+)?(nachrichten|nachricht|messages?)\s*$""", I)
    )

    fun normal(chat: String): String {
        val sauber = LEER.replace(UNSICHTBAR.replace(chat, ""), " ").trim()
        var c = sauber
        for (r in ZAEHLER) c = r.replace(c, "")
        return c.trim().ifBlank { sauber }
    }

    // Immer System-Meldung (ganze Zeile)
    private val SYSTEM = listOf(
        """überprüfe auf neue nachrichten""", """suche nach neuen nachrichten""", """nach neuen nachrichten suchen""",
        """checking for new messages""", """nachrichten werden (gesucht|abgerufen|geladen|synchronisiert)""",
        """whatsapp web (ist|is) (gerade |currently )?(aktiv|active)""", """\d+ neue nachrichten?( (aus|in|von) \d+ chats?)?""",
        """\d+ nachrichten? (aus|in|von) \d+ chats?""", """\d+ (new )?messages? (from|in) \d+ chats?""",
        """nachricht wird gesendet""", """medien werden (gesendet|hochgeladen)""", """sending (media|message)s?"""
    ).map { Regex("^\\s*$it\\s*[.…!]*\\s*$", I) }

    // Nur, wenn der „Chat“ die App selbst ist (z. B. Titel „WhatsApp“)
    private val SYSTEM_APP = listOf(
        "backup", "sicherung", "anruf", "call", "verbind", "connect", "aktualis", "update", "speicher", "storage", "verschlüssel"
    )

    fun istSystem(app: String, chat: String, text: String): Boolean {
        val t = text.trim()
        if (SYSTEM.any { it.matches(t) }) return true
        if (chat.equals(app, true) || chat.isBlank()) {
            val k = t.lowercase()
            if (SYSTEM_APP.any { k.contains(it) }) return true
        }
        return false
    }

    /** Benachrichtigungs-Arten, die nie Chat-Nachrichten sind. */
    private val KEINE_CHATS = setOf(
        Notification.CATEGORY_SERVICE, Notification.CATEGORY_PROGRESS, Notification.CATEGORY_SYSTEM,
        Notification.CATEGORY_STATUS, Notification.CATEGORY_TRANSPORT, Notification.CATEGORY_NAVIGATION,
        Notification.CATEGORY_STOPWATCH, Notification.CATEGORY_WORKOUT, Notification.CATEGORY_LOCATION_SHARING
    )

    fun keinChat(n: Notification): Boolean = n.category in KEINE_CHATS
}

/** App-Namen zuverlässig ermitteln: Android → gespeicherter Name → feste Liste → Paketname. */
object AppName {
    fun von(ctx: Context, pkg: String): String {
        try {
            val n = ctx.packageManager.getApplicationLabel(ctx.packageManager.getApplicationInfo(pkg, 0)).toString()
            if (n.isNotBlank() && n != pkg) return n
        } catch (_: Exception) {
        }
        try {
            Db.get(ctx).appName(pkg)?.let { return it }
        } catch (_: Exception) {
        }
        return Bekannt.NAMEN[pkg] ?: pkg
    }
}

/** Pflege der Chat-Liste: Altlasten zusammenführen, gelesene Chats aufräumen, Benachrichtigungen mitnehmen. */
object ChatPflege {

    /** Einmal pro Version: „(9 Nachrichten)“-Duplikate zusammenführen, System-Meldungen und doppelte Nachrichten entfernen. */
    fun bereinigen(ctx: Context) {
        if (Einst.chatsBereinigt == BuildConfig.VERSION_NAME) return
        try {
            val db = Db.get(ctx).writableDatabase
            val umbenannt = mutableListOf<Pair<String, String>>()   // alter → neuer Gelesen-Schlüssel
            db.beginTransaction()
            try {
                val paare = mutableListOf<Triple<String, String, String>>()
                db.rawQuery("SELECT DISTINCT pkg, app, chat FROM msg", null).use { c ->
                    while (c.moveToNext()) paare += Triple(c.getString(0), c.getString(1), c.getString(2))
                }
                for ((pkg, app, chat) in paare) {
                    val n = ChatName.normal(chat)
                    if (n != chat) {
                        db.update("msg", ContentValues().apply { put("chat", n) }, "pkg = ? AND chat = ?", arrayOf(pkg, chat))
                        umbenannt += "$app · $chat" to "$app · $n"
                    }
                }
                val weg = mutableListOf<Long>()
                db.rawQuery("SELECT id, app, chat, text FROM msg", null).use { c ->
                    while (c.moveToNext()) {
                        if (ChatName.istSystem(c.getString(1) ?: "", c.getString(2) ?: "", c.getString(3) ?: "")) weg += c.getLong(0)
                    }
                }
                weg.chunked(200).forEach { teil -> db.execSQL("DELETE FROM msg WHERE id IN (${teil.joinToString(",")})") }
                // Doppelte (gleicher Chat, Absender, Text, Zeit) – die Nachricht mit Foto bleibt
                db.execSQL(
                    "DELETE FROM msg WHERE EXISTS (SELECT 1 FROM msg o WHERE o.pkg = msg.pkg AND o.chat = msg.chat " +
                        "AND o.sender = msg.sender AND o.text = msg.text " +
                        "AND (IFNULL(o.bild, '') = '' OR IFNULL(msg.bild, '') = '' OR o.bild = msg.bild) AND o.ts = msg.ts AND o.id != msg.id AND " +
                        "((IFNULL(o.bild, '') != '' AND IFNULL(msg.bild, '') = '') OR " +
                        "((IFNULL(o.bild, '') != '') = (IFNULL(msg.bild, '') != '') AND o.id < msg.id)))"
                )
                db.setTransactionSuccessful()
            } finally {
                db.endTransaction()
            }
            umbenannt.forEach { (alt, neu) -> Gelesen.umbenennen(ctx, alt, neu) }
            bilderBereinigen(ctx)
            Einst.chatsBereinigt = BuildConfig.VERSION_NAME
            if (umbenannt.isNotEmpty()) Live.rev++
        } catch (e: Exception) {
            DevLog.log("E130", "Chats bereinigen fehlgeschlagen", e)
        }
    }

    /**
     * Bei jedem Start: Nachrichten, die nur unter dem Paketnamen gespeichert wurden („com.whatsapp“),
     * dem richtigen App-Namen zuordnen und doppelte Nachrichten entfernen.
     */
    fun reparieren(ctx: Context) {
        try {
            val db = Db.get(ctx).writableDatabase
            val falsch = mutableListOf<String>()
            db.rawQuery("SELECT DISTINCT pkg FROM msg WHERE app = pkg", null).use { c -> while (c.moveToNext()) falsch += c.getString(0) }
            var geaendert = false
            for (pkg in falsch) {
                val name = AppName.von(ctx, pkg)
                if (name == pkg) continue
                val chats = mutableListOf<String>()
                db.rawQuery("SELECT DISTINCT chat FROM msg WHERE pkg = ? AND app = ?", arrayOf(pkg, pkg)).use { c -> while (c.moveToNext()) chats += c.getString(0) }
                db.update("msg", ContentValues().apply { put("app", name) }, "pkg = ? AND app = ?", arrayOf(pkg, pkg))
                db.update("apps", ContentValues().apply { put("label", name) }, "pkg = ? AND label = pkg", arrayOf(pkg))
                chats.forEach { Gelesen.umbenennen(ctx, "$pkg · $it", "$name · $it") }
                geaendert = true
            }
            if (geaendert) {
                doppelteEntfernen(db)
                Live.rev++
            }
        } catch (e: Exception) {
            DevLog.log("E130", "App-Namen reparieren fehlgeschlagen", e)
        }
    }

    private fun doppelteEntfernen(db: android.database.sqlite.SQLiteDatabase) {
        db.execSQL(
            "DELETE FROM msg WHERE EXISTS (SELECT 1 FROM msg o WHERE o.pkg = msg.pkg AND o.chat = msg.chat " +
                "AND o.sender = msg.sender AND o.text = msg.text " +
                        "AND (IFNULL(o.bild, '') = '' OR IFNULL(msg.bild, '') = '' OR o.bild = msg.bild) AND ABS(o.ts - msg.ts) < 120000 AND o.id != msg.id AND " +
                "((IFNULL(o.bild, '') != '' AND IFNULL(msg.bild, '') = '') OR " +
                "((IFNULL(o.bild, '') != '') = (IFNULL(msg.bild, '') != '') AND o.id < msg.id)))"
        )
    }

    /** Dasselbe Foto mehrfach im Chat (WhatsApp hatte ein altes Foto erneut geschickt): nur das erste behalten. */
    private fun bilderBereinigen(ctx: Context) {
        try {
            val dbo = Db.get(ctx)
            val db = dbo.writableDatabase
            val zeilen = mutableListOf<Array<String>>()
            db.rawQuery("SELECT id, pkg, chat, bild FROM msg WHERE IFNULL(bild, '') != '' ORDER BY ts ASC", null).use { c ->
                while (c.moveToNext()) zeilen += arrayOf(c.getLong(0).toString(), c.getString(1), c.getString(2), c.getString(3))
            }
            val gesehen = HashSet<String>()
            var geaendert = false
            for (z in zeilen) {
                val id = z[0]
                val h = dbo.dateiHash(z[3])
                if (h == null || !gesehen.add(z[1] + "|" + z[2] + "|" + h)) {
                    db.execSQL("UPDATE msg SET bild = '' WHERE id = ?", arrayOf<Any>(id))
                    geaendert = true
                }
            }
            if (geaendert) {
                ChatBilder.aufraeumen(ctx)
                Live.rev++
            }
        } catch (e: Exception) {
            DevLog.log("E130", "Doppelte Fotos bereinigen fehlgeschlagen", e)
        }
    }

    /** Gelesene Chats nach der eingestellten Zeit löschen (Profilbilder bleiben, offene Chats nie). */
    fun aufraeumen(ctx: Context) {
        val std = Einst.gelesenLoeschen
        if (std < 0) return
        try {
            val grenze = System.currentTimeMillis() - std * 3_600_000L
            val db = Db.get(ctx)
            var geloescht = false
            db.nachrichten().groupBy { Gelesen.schluessel(it) }.forEach { (k, l) ->
                if (ChatZustand.offen[k] == true) return@forEach
                val gelesen = l.none { Gelesen.istNeu(ctx, it) }
                if (gelesen && l.maxOf { it.ts } <= grenze) {
                    db.chatLoeschen(l[0].app, l[0].chat).forEach { File(it).delete() }
                    geloescht = true
                }
            }
            if (geloescht) {
                ChatBilder.aufraeumen(ctx)
                Live.rev++
            }
        } catch (e: Exception) {
            DevLog.log("E131", "Gelesene Chats aufräumen fehlgeschlagen", e)
        }
    }

    fun syncAn(pkg: String): Boolean = pkg in Einst.gelesenSync.split("|")

    fun setzeSync(pkg: String, an: Boolean) {
        val l = Einst.gelesenSync.split("|").filter { it.isNotBlank() }.toMutableSet()
        if (an) l += pkg else l -= pkg
        Einst.gelesenSync = l.joinToString("|")
    }

    /**
     * Chat wurde aufgeklappt bzw. als gelesen markiert: Android-Benachrichtigung entfernen und –
     * falls für die App eingeschaltet – auch im Messenger „als gelesen“ markieren.
     * [chat] = null: alle Chats dieser App.
     */
    fun gelesen(ctx: Context, app: String, chat: String?, pkg: String?) {
        if (pkg != null && syncAn(pkg)) {
            if (chat != null) Antworten.alsGelesen(ctx, "$app · $chat")
            else Antworten.gelesen.keys.filter { it.startsWith("$app · ") }.forEach { Antworten.alsGelesen(ctx, it) }
        }
        if (Einst.benachrichtigungWeg) Listener.wegwischen(app, chat)
    }

    /** Für eine Liste von Nachrichten (ein Chat oder mehrere) – je Chat einmal. */
    fun gelesen(ctx: Context, liste: List<Msg>) {
        liste.groupBy { it.app to it.chat }.keys.forEach { (app, chat) ->
            gelesen(ctx, app, chat, liste.firstOrNull { it.app == app }?.pkg)
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Db.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Db.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.setValue
import java.security.MessageDigest

data class Msg(
    val id: Long = 0,
    val pkg: String,
    val app: String,
    val chat: String,
    val sender: String,
    val text: String,
    val ts: Long,
    val bild: String = "",
    val avatar: String = ""
)

data class ChatNachricht(val rolle: String, val text: String, val art: String = "", val links: List<Pair<String, String>> = emptyList())

data class AppEintrag(val pkg: String, val label: String, val enabled: Boolean)

data class VerlaufEintrag(val id: Long, val url: String, val titel: String, val quelle: String, val text: String, val ts: Long)

private const val SCAN_TABELLE = "CREATE TABLE IF NOT EXISTS scan(id INTEGER PRIMARY KEY AUTOINCREMENT, ts INTEGER, typ TEXT, " +
    "titel TEXT, quelle TEXT, datum TEXT, text TEXT, zf TEXT, fotos TEXT, funde TEXT, fristen TEXT)"

/** Online-Fund zu einem Scan (Google News). */
data class ScanFund(val titel: String, val link: String, val quelle: String, val ts: Long)

/** Ein Scan: Fotos (lokale Dateien), erkannter Text und Auswertung. typ = artikel | dokument | text */
data class Scan(
    val id: Long,
    val ts: Long,
    val typ: String,
    val titel: String,
    val quelle: String,
    val datum: String,
    val text: String,
    val zf: String,
    val fotos: List<String>,
    val funde: List<ScanFund>,
    val fristen: List<String>
)

/** Ein Artikel in einem Überblick-Paket (mit eigener Kurz-Zusammenfassung). */
data class PaketArtikel(val url: String, val titel: String, val quelle: String, val bild: String, val zf: String)

/** Überblick-Paket: bis zu 10 gemerkte Artikel + gemeinsame Zusammenfassung. */
data class Paket(val id: Long, val ts: Long, val text: String, val artikel: List<PaketArtikel>)

data class Merk(val url: String, val titel: String, val quelle: String, val ts: Long, val bild: String = "", val offline: Boolean = false)

data class Quelle(val url: String, val name: String, val aktiv: Boolean, val fav: Boolean = false)

data class FeedArtikel(
    val link: String,
    val titel: String,
    val quelle: String,
    val beschreibung: String,
    val ts: Long,
    val gelesen: Boolean = false,
    val bild: String = "",
    val herkunft: String = "",
    val herkunftUrl: String = "",
    val video: Boolean = false,
    /** Regional-Feed: Id der Region (leer = normaler Feed) und passendes Interesse. */
    val region: String = "",
    val interesse: String = "",
    /** Bei Google-News-Artikeln: die aufgelöste echte Adresse (leer = noch nicht aufgelöst). */
    val original: String = "",
    /** Thema (Politik, Sport …); leer = noch nicht eingeordnet. */
    val thema: String = "",
    /** Bezahlartikel (SPIEGEL+, Z+ …). */
    val bezahl: Boolean = false,
    /** Gleiche Meldung aus anderen Quellen (nur zur Anzeige, nicht gespeichert). */
    val weitere: List<FeedArtikel> = emptyList()
) {
    val istGoogle: Boolean get() = link.contains("news.google.")
    val anzeige: String get() = herkunft.ifBlank { quelle }
    val logoLink: String get() = herkunftUrl.ifBlank { link }
}

object Live {
    var rev by mutableIntStateOf(0)
    /** Sekunden bis zum nächsten Versuch nach Anfragelimit (0 = keine Wartezeit). */
    var warteSek by mutableIntStateOf(0)
}

object Bekannt {
    val MESSENGER = setOf(
        "com.google.android.apps.messaging",
        "com.samsung.android.messaging",
        "com.whatsapp",
        "com.whatsapp.w4b",
        "org.telegram.messenger",
        "org.thoughtcrime.securesms",
        "ch.threema.app",
        "com.facebook.orca",
        "com.discord"
    )

    /** Feste Namen, falls Android den App-Namen gerade nicht verrät. */
    val NAMEN = mapOf(
        "com.whatsapp" to "WhatsApp", "com.whatsapp.w4b" to "WhatsApp Business",
        "org.telegram.messenger" to "Telegram", "org.thoughtcrime.securesms" to "Signal",
        "ch.threema.app" to "Threema", "com.facebook.orca" to "Messenger", "com.discord" to "Discord",
        "com.google.android.apps.messaging" to "Messages", "com.samsung.android.messaging" to "Nachrichten"
    )
}

fun sha(s: String): String =
    MessageDigest.getInstance("SHA-256").digest(s.toByteArray()).joinToString("") { "%02x".format(it) }

class Db private constructor(ctx: Context) : SQLiteOpenHelper(ctx, "aisnip.db", null, 12) {

    companion object {
        @Volatile
        private var inst: Db? = null
        fun get(ctx: Context): Db =
            inst ?: synchronized(this) { inst ?: Db(ctx.applicationContext).also { inst = it } }
    }

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL("CREATE TABLE msg(id INTEGER PRIMARY KEY AUTOINCREMENT, pkg TEXT, app TEXT, chat TEXT, sender TEXT, text TEXT, ts INTEGER, hash TEXT UNIQUE, bild TEXT DEFAULT '', avatar TEXT DEFAULT '')")
        db.execSQL("CREATE TABLE IF NOT EXISTS artikelchat(schluessel TEXT PRIMARY KEY, json TEXT, ts INTEGER)")
        db.execSQL("CREATE INDEX msg_ts ON msg(ts)")
        db.execSQL("CREATE TABLE apps(pkg TEXT PRIMARY KEY, label TEXT, enabled INTEGER, seen INTEGER)")
        tabellenV2(db)
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {
        if (oldVersion < 2) {
            tabellenV2(db)
        } else {
            if (oldVersion < 3) {
                db.execSQL("ALTER TABLE feed ADD COLUMN herkunft TEXT DEFAULT ''")
                db.execSQL("ALTER TABLE feed ADD COLUMN herkunft_url TEXT DEFAULT ''")
            }
            if (oldVersion < 4) {
                db.execSQL("ALTER TABLE quellen ADD COLUMN fav INTEGER DEFAULT 0")
                db.execSQL("ALTER TABLE feed ADD COLUMN video INTEGER DEFAULT 0")
            }
        }
        if (oldVersion < 5) {
            if (oldVersion >= 1) {
                try {
                    db.execSQL("ALTER TABLE msg ADD COLUMN bild TEXT DEFAULT ''")
                    db.execSQL("ALTER TABLE msg ADD COLUMN avatar TEXT DEFAULT ''")
                } catch (_: Exception) {
                }
            }
            db.execSQL("CREATE TABLE IF NOT EXISTS artikelchat(schluessel TEXT PRIMARY KEY, json TEXT, ts INTEGER)")
        }
        if (oldVersion < 6) {
            // 2.0: Artikel ausblenden (wischen) und Regional-Feed
            for (sql in listOf(
                "ALTER TABLE feed ADD COLUMN weg INTEGER DEFAULT 0",
                "ALTER TABLE feed ADD COLUMN region TEXT DEFAULT ''",
                "ALTER TABLE feed ADD COLUMN interesse TEXT DEFAULT ''"
            )) {
                try {
                    db.execSQL(sql)
                } catch (_: Exception) {
                }
            }
        }
        if (oldVersion < 7) {
            try {
                db.execSQL("ALTER TABLE feed ADD COLUMN original TEXT DEFAULT ''")
            } catch (_: Exception) {
            }
        }
        if (oldVersion < 9) {
            // 2.7: Bezahlartikel
            try {
                db.execSQL("ALTER TABLE feed ADD COLUMN bezahl INTEGER DEFAULT 0")
            } catch (_: Exception) {
            }
        }
        if (oldVersion < 8) {
            // 2.5: Themen-Filter, Offline-Kopie gemerkter Artikel, Bilder erneut versuchen
            for (sql in listOf(
                "ALTER TABLE feed ADD COLUMN thema TEXT DEFAULT ''",
                "ALTER TABLE merk ADD COLUMN text TEXT DEFAULT ''",
                "ALTER TABLE merk ADD COLUMN paket INTEGER DEFAULT 0",
                "UPDATE feed SET bild = '' WHERE bild = '-'"
            )) {
                try {
                    db.execSQL(sql)
                } catch (_: Exception) {
                }
            }
        }
        if (oldVersion < 12) {
            // 3.6: Scans (Foto → Artikel/Dokument)
            db.execSQL(SCAN_TABELLE)
        }
        if (oldVersion < 11) {
            // 3.5: „schon einmal gemerkt“ (gelbes Herz)
            db.execSQL("CREATE TABLE IF NOT EXISTS merkalt(url TEXT PRIMARY KEY)")
            try {
                db.execSQL("INSERT OR IGNORE INTO merkalt(url) SELECT url FROM merk")
            } catch (_: Exception) {
            }
        }
        if (oldVersion < 10) {
            // 3.4: Überblick-Pakete im Gemerkt-Reiter
            db.execSQL("CREATE TABLE IF NOT EXISTS paket(id INTEGER PRIMARY KEY AUTOINCREMENT, ts INTEGER, text TEXT, artikel TEXT)")
            try {
                db.execSQL("ALTER TABLE merk ADD COLUMN paket INTEGER DEFAULT 0")
            } catch (_: Exception) {
            }
        }
        if (oldVersion < 4) {
            // Alte Google-News-Einträge ohne echte Quelle aufräumen
            db.execSQL("DELETE FROM feed WHERE link LIKE '%news.google.%' AND (herkunft IS NULL OR herkunft = '')")
        }
    }

    private fun tabellenV2(db: SQLiteDatabase) {
        db.execSQL(SCAN_TABELLE)
        db.execSQL("CREATE TABLE IF NOT EXISTS merkalt(url TEXT PRIMARY KEY)")
        db.execSQL("CREATE TABLE IF NOT EXISTS paket(id INTEGER PRIMARY KEY AUTOINCREMENT, ts INTEGER, text TEXT, artikel TEXT)")
        db.execSQL("CREATE TABLE IF NOT EXISTS verlauf(id INTEGER PRIMARY KEY AUTOINCREMENT, schluessel TEXT UNIQUE, url TEXT, titel TEXT, quelle TEXT, text TEXT, ts INTEGER)")
        db.execSQL("CREATE TABLE IF NOT EXISTS merk(url TEXT PRIMARY KEY, titel TEXT, quelle TEXT, ts INTEGER, bild TEXT DEFAULT '', text TEXT DEFAULT '', paket INTEGER DEFAULT 0)")
        db.execSQL("CREATE TABLE IF NOT EXISTS quellen(url TEXT PRIMARY KEY, name TEXT, aktiv INTEGER, fav INTEGER DEFAULT 0)")
        db.execSQL("CREATE TABLE IF NOT EXISTS feed(link TEXT PRIMARY KEY, titel TEXT, quelle TEXT, beschreibung TEXT, ts INTEGER, gelesen INTEGER DEFAULT 0, bild TEXT DEFAULT '', herkunft TEXT DEFAULT '', herkunft_url TEXT DEFAULT '', video INTEGER DEFAULT 0, weg INTEGER DEFAULT 0, region TEXT DEFAULT '', interesse TEXT DEFAULT '', original TEXT DEFAULT '', thema TEXT DEFAULT '', bezahl INTEGER DEFAULT 0)")
    }

    fun insertMsg(m: Msg, schluessel: String): Boolean {
        // Doppelte vermeiden: Manche Messenger schicken dieselbe Nachricht erneut (z. B. beim Öffnen) mit leicht anderer Zeit.
        // Fotos („📷 …“) sind ausgenommen – zwei Fotos hintereinander sind ja echte, getrennte Nachrichten.
        if (!m.text.startsWith("📷")) {
            val doppelt = readableDatabase.rawQuery(
                "SELECT 1 FROM msg WHERE pkg = ? AND chat = ? AND sender = ? AND text = ? AND ABS(ts - ?) < 120000 LIMIT 1",
                arrayOf(m.pkg, m.chat, m.sender, m.text, m.ts.toString())
            ).use { it.moveToFirst() }
            if (doppelt) return false
        }
        val cv = ContentValues().apply {
            put("pkg", m.pkg); put("app", m.app); put("chat", m.chat)
            put("sender", m.sender); put("text", m.text); put("ts", m.ts)
            put("hash", sha(schluessel)); put("bild", m.bild); put("avatar", m.avatar)
        }
        return writableDatabase.insertWithOnConflict("msg", null, cv, SQLiteDatabase.CONFLICT_IGNORE) != -1L
    }

    fun nachrichten(seit: Long = 0, limit: Int = 5000): List<Msg> {
        val out = mutableListOf<Msg>()
        readableDatabase.rawQuery(
            "SELECT id, pkg, app, chat, sender, text, ts, bild, avatar FROM msg WHERE ts >= ? ORDER BY ts DESC LIMIT ?",
            arrayOf(seit.toString(), limit.toString())
        ).use { c ->
            while (c.moveToNext()) {
                out += Msg(
                    c.getLong(0), c.getString(1), c.getString(2), c.getString(3), c.getString(4), c.getString(5), c.getLong(6),
                    c.getString(7) ?: "", c.getString(8) ?: ""
                )
            }
        }
        return out
    }

    fun anzahl(): Int =
        readableDatabase.rawQuery("SELECT COUNT(*) FROM msg", null).use { c -> if (c.moveToFirst()) c.getInt(0) else 0 }

    fun loescheAelter(ts: Long) {
        writableDatabase.delete("msg", "ts < ?", arrayOf(ts.toString()))
    }

    /**
     * Ordnet ein Foto aus einer Benachrichtigung zu: an die jüngste Foto-Nachricht („📷 …“) ohne Bild.
     * Rückgabe: "ok" = zugeordnet, "doppelt" = dieses Foto hängt schon an, "warten" = passende Nachricht fehlt noch.
     * Mit [notfall] geht es wie früher an die jüngste Nachricht ohne Bild.
     */
    /**
     * Großes Benachrichtigungs-Foto einer Foto-Nachricht zuordnen.
     * WhatsApp schickt bei Gruppen auch ältere Fotos erneut mit – schon bekannte Fotos (im ganzen Chat) werden verworfen,
     * und ein Foto kommt nur an eine Foto-Nachricht, die zeitlich passt (±10 Minuten), nie an eine Textnachricht.
     */
    fun bildZuordnen(pkg: String, chat: String, pfad: String, zeit: Long): String {
        val inhalt = dateiHash(pfad) ?: return "doppelt"
        readableDatabase.rawQuery(
            "SELECT bild FROM msg WHERE pkg = ? AND chat = ? AND bild != '' AND bild != ?",
            arrayOf(pkg, chat, pfad)
        ).use { c ->
            while (c.moveToNext()) if (dateiHash(c.getString(0)) == inhalt) return "doppelt"
        }
        var ziel: Long? = null
        readableDatabase.rawQuery(
            "SELECT id, text FROM msg WHERE pkg = ? AND chat = ? AND ABS(ts - ?) <= 600000 AND (bild IS NULL OR bild = '') ORDER BY ABS(ts - ?) LIMIT 15",
            arrayOf(pkg, chat, zeit.toString(), zeit.toString())
        ).use { c ->
            while (c.moveToNext()) {
                val t = c.getString(1) ?: ""
                if (ziel == null && FOTO_TEXT.containsMatchIn(t)) ziel = c.getLong(0)
            }
        }
        val id = ziel ?: return "warten"
        writableDatabase.execSQL("UPDATE msg SET bild = ? WHERE id = ?", arrayOf<Any>(pfad, id))
        return "ok"
    }

    /** Ist diese Nachricht schon gespeichert? (Spart erneutes Speichern von Bildern bei jeder WhatsApp-Aktualisierung.) */
    fun kennt(schluessel: String): Boolean =
        readableDatabase.rawQuery("SELECT 1 FROM msg WHERE hash = ? LIMIT 1", arrayOf(sha(schluessel))).use { it.moveToFirst() }

    private val hashes = java.util.concurrent.ConcurrentHashMap<String, String>()

    fun dateiHash(pfad: String): String? {
        hashes[pfad]?.let { return it }
        return try {
            java.io.File(pfad).takeIf { it.exists() }?.readBytes()?.let { sha(String(it, Charsets.ISO_8859_1)) }?.also { hashes[pfad] = it }
        } catch (_: Exception) {
            null
        }
    }

    /**
     * Löscht einen ganzen Chat. Gibt die Fotos zurück, die danach gelöscht werden sollen.
     * Profilbilder bleiben – sie gehören oft auch zu anderen Chats derselben Person.
     */
    fun chatLoeschen(app: String, chat: String): List<String> {
        val dateien = mutableListOf<String>()
        readableDatabase.rawQuery("SELECT bild FROM msg WHERE app = ? AND chat = ?", arrayOf(app, chat)).use { c ->
            while (c.moveToNext()) c.getString(0)?.takeIf { it.isNotBlank() }?.let { dateien += it }
        }
        writableDatabase.delete("msg", "app = ? AND chat = ?", arrayOf(app, chat))
        return dateien.distinct()
    }

    /** Alle Chats löschen (Profilbilder bleiben). Gibt die Fotos zurück. */
    fun alleChatsLoeschen(): List<String> {
        val dateien = mutableListOf<String>()
        readableDatabase.rawQuery("SELECT bild FROM msg WHERE bild IS NOT NULL AND bild != ''", null).use { c ->
            while (c.moveToNext()) dateien += c.getString(0)
        }
        writableDatabase.delete("msg", null, null)
        return dateien.distinct()
    }

    /** Setzt das Bild der jüngsten Nachricht eines Chats (z. B. aus einer Bild-Benachrichtigung). */
    fun bildZuLetzter(pkg: String, chat: String, pfad: String) {
        writableDatabase.execSQL(
            "UPDATE msg SET bild = ? WHERE id = (SELECT id FROM msg WHERE pkg = ? AND chat = ? ORDER BY ts DESC LIMIT 1) AND (bild IS NULL OR bild = '')",
            arrayOf(pfad, pkg, chat)
        )
    }

    // ---------- Artikel-Chat ----------
    fun chatLaden(schluessel: String): String? =
        readableDatabase.rawQuery("SELECT json FROM artikelchat WHERE schluessel = ?", arrayOf(schluessel)).use { c ->
            if (c.moveToFirst()) c.getString(0) else null
        }

    fun chatSpeichern(schluessel: String, json: String) {
        val cv = ContentValues().apply { put("schluessel", schluessel); put("json", json); put("ts", System.currentTimeMillis()) }
        writableDatabase.insertWithOnConflict("artikelchat", null, cv, SQLiteDatabase.CONFLICT_REPLACE)
        writableDatabase.execSQL("DELETE FROM artikelchat WHERE schluessel NOT IN (SELECT schluessel FROM artikelchat ORDER BY ts DESC LIMIT 100)")
    }

    fun loescheChat(pkg: String, chat: String) {
        writableDatabase.delete("msg", "pkg = ? AND chat = ?", arrayOf(pkg, chat))
    }

    fun loescheAlle() {
        writableDatabase.delete("msg", null, null)
        writableDatabase.delete("verlauf", null, null)
        writableDatabase.delete("merk", null, null)
        writableDatabase.delete("feed", null, null)
        writableDatabase.delete("artikelchat", null, null)
        Live.rev++
    }

    private fun zaehle(tabelle: String): Int =
        readableDatabase.rawQuery("SELECT COUNT(*) FROM $tabelle", null).use { c -> if (c.moveToFirst()) c.getInt(0) else 0 }

    fun anzahlVerlauf() = zaehle("verlauf")
    fun anzahlFeed() = zaehle("feed")
    fun anzahlMerk() = zaehle("merk")

    // ---------- Verlauf ----------
    fun verlaufHole(schluessel: String): VerlaufEintrag? =
        readableDatabase.rawQuery(
            "SELECT id, url, titel, quelle, text, ts FROM verlauf WHERE schluessel = ?", arrayOf(schluessel)
        ).use { c ->
            if (c.moveToFirst()) VerlaufEintrag(c.getLong(0), c.getString(1), c.getString(2), c.getString(3), c.getString(4), c.getLong(5)) else null
        }

    fun verlaufSpeichere(schluessel: String, url: String, titel: String, quelle: String, text: String) {
        val cv = ContentValues().apply {
            put("schluessel", schluessel); put("url", url); put("titel", titel)
            put("quelle", quelle); put("text", text); put("ts", System.currentTimeMillis())
        }
        writableDatabase.insertWithOnConflict("verlauf", null, cv, SQLiteDatabase.CONFLICT_REPLACE)
        writableDatabase.execSQL("DELETE FROM verlauf WHERE id NOT IN (SELECT id FROM verlauf ORDER BY ts DESC LIMIT 50)")
        Live.rev++
    }

    fun verlauf(): List<VerlaufEintrag> {
        val out = mutableListOf<VerlaufEintrag>()
        readableDatabase.rawQuery("SELECT id, url, titel, quelle, text, ts FROM verlauf ORDER BY ts DESC", null).use { c ->
            while (c.moveToNext()) {
                out += VerlaufEintrag(c.getLong(0), c.getString(1), c.getString(2), c.getString(3), c.getString(4), c.getLong(5))
            }
        }
        return out
    }

    fun verlaufLoeschen(id: Long) {
        writableDatabase.delete("verlauf", "id = ?", arrayOf(id.toString()))
        Live.rev++
    }

    fun verlaufLeeren() {
        writableDatabase.delete("verlauf", null, null)
        Live.rev++
    }

    // ---------- Merkliste ----------
    fun merke(url: String, titel: String, quelle: String, bild: String = "") {
        val cv = ContentValues().apply {
            put("url", url); put("titel", titel); put("quelle", quelle); put("ts", System.currentTimeMillis())
            put("bild", bild)
        }
        // Offline-Kopie nicht überschreiben, falls schon vorhanden
        if (writableDatabase.insertWithOnConflict("merk", null, cv, SQLiteDatabase.CONFLICT_IGNORE) == -1L) {
            writableDatabase.update("merk", cv, "url = ?", arrayOf(url))
        }
        writableDatabase.insertWithOnConflict("merkalt", null, ContentValues().apply { put("url", url) }, SQLiteDatabase.CONFLICT_IGNORE)
        Live.rev++
        Offline.sichern(url)
    }

    fun merkText(url: String): String =
        readableDatabase.rawQuery("SELECT IFNULL(text, '') FROM merk WHERE url = ?", arrayOf(url)).use { if (it.moveToFirst()) it.getString(0) else "" }

    fun setMerkText(url: String, text: String) {
        writableDatabase.update("merk", ContentValues().apply { put("text", text) }, "url = ?", arrayOf(url))
    }

    /** Gemerkte Artikel ohne Offline-Kopie. */
    fun merkOhneText(): List<String> {
        val out = mutableListOf<String>()
        readableDatabase.rawQuery("SELECT url FROM merk WHERE IFNULL(text, '') = ''", null).use { c -> while (c.moveToNext()) out += c.getString(0) }
        return out
    }

    fun istGemerkt(url: String): Boolean =
        readableDatabase.rawQuery("SELECT 1 FROM merk WHERE url = ?", arrayOf(url)).use { it.moveToFirst() }

    fun merkliste(): List<Merk> {
        val out = mutableListOf<Merk>()
        readableDatabase.rawQuery("SELECT url, titel, quelle, ts, bild, IFNULL(text, '') NOT IN ('', '-') FROM merk WHERE IFNULL(paket, 0) = 0 ORDER BY ts DESC", null).use { c ->
            while (c.moveToNext()) out += Merk(c.getString(0), c.getString(1), c.getString(2), c.getLong(3), c.getString(4) ?: "", c.getInt(5) == 1)
        }
        return out
    }

    fun entferneMerk(url: String) {
        // Steckt der Artikel in einem Paket, verschwindet er auch aus dessen Artikelliste
        val paketId = readableDatabase.rawQuery("SELECT IFNULL(paket, 0) FROM merk WHERE url = ?", arrayOf(url))
            .use { if (it.moveToFirst()) it.getLong(0) else 0L }
        if (paketId > 0) {
            val alt = readableDatabase.rawQuery("SELECT IFNULL(artikel, '[]') FROM paket WHERE id = ?", arrayOf(paketId.toString()))
                .use { if (it.moveToFirst()) it.getString(0) else null }
            if (alt != null) {
                try {
                    val arr = org.json.JSONArray(alt)
                    val neu = org.json.JSONArray()
                    for (i in 0 until arr.length()) {
                        val o = arr.getJSONObject(i)
                        if (o.optString("url") != url) neu.put(o)
                    }
                    if (neu.length() == 0) {
                        writableDatabase.delete("paket", "id = ?", arrayOf(paketId.toString()))
                    } else {
                        writableDatabase.update("paket", ContentValues().apply { put("artikel", neu.toString()) }, "id = ?", arrayOf(paketId.toString()))
                    }
                } catch (_: Exception) {
                }
            }
        }
        writableDatabase.delete("merk", "url = ?", arrayOf(url))
        Live.rev++
    }

    /** 2 = gemerkt, 1 = schon einmal gemerkt (jetzt nicht mehr), 0 = noch nie. */
    fun merkStatus(url: String): Int {
        if (url.isBlank()) return 0
        if (readableDatabase.rawQuery("SELECT 1 FROM merk WHERE url = ?", arrayOf(url)).use { it.moveToFirst() }) return 2
        return if (readableDatabase.rawQuery("SELECT 1 FROM merkalt WHERE url = ?", arrayOf(url)).use { it.moveToFirst() }) 1 else 0
    }

    fun merklisteLeeren() {
        writableDatabase.delete("merk", "IFNULL(paket, 0) = 0", null)
        Live.rev++
    }

    // ---------- Scans ----------
    private fun fundeJson(f: List<ScanFund>): String {
        val arr = org.json.JSONArray()
        f.forEach { arr.put(org.json.JSONObject().put("titel", it.titel).put("link", it.link).put("quelle", it.quelle).put("ts", it.ts)) }
        return arr.toString()
    }

    fun scanSpeichern(s: Scan): Long {
        val cv = ContentValues().apply {
            put("ts", s.ts); put("typ", s.typ); put("titel", s.titel); put("quelle", s.quelle); put("datum", s.datum)
            put("text", s.text); put("zf", s.zf)
            put("fotos", org.json.JSONArray(s.fotos).toString())
            put("funde", fundeJson(s.funde))
            put("fristen", org.json.JSONArray(s.fristen).toString())
        }
        val id = writableDatabase.insert("scan", null, cv)
        Live.rev++
        return id
    }

    private fun scanAus(c: android.database.Cursor): Scan {
        fun liste(j: String?): List<String> = try {
            val a = org.json.JSONArray(j ?: "[]")
            (0 until a.length()).map { a.getString(it) }
        } catch (_: Exception) {
            emptyList()
        }
        val funde = try {
            val a = org.json.JSONArray(c.getString(9) ?: "[]")
            (0 until a.length()).map {
                val o = a.getJSONObject(it)
                ScanFund(o.optString("titel"), o.optString("link"), o.optString("quelle"), o.optLong("ts"))
            }
        } catch (_: Exception) {
            emptyList()
        }
        return Scan(
            c.getLong(0), c.getLong(1), c.getString(2) ?: "text", c.getString(3) ?: "", c.getString(4) ?: "", c.getString(5) ?: "",
            c.getString(6) ?: "", c.getString(7) ?: "", liste(c.getString(8)), funde, liste(c.getString(10))
        )
    }

    fun scans(): List<Scan> {
        val out = mutableListOf<Scan>()
        readableDatabase.rawQuery("SELECT id, ts, typ, titel, quelle, datum, text, zf, fotos, funde, fristen FROM scan ORDER BY ts DESC", null)
            .use { c -> while (c.moveToNext()) out += scanAus(c) }
        return out
    }

    fun scan(id: Long): Scan? =
        readableDatabase.rawQuery("SELECT id, ts, typ, titel, quelle, datum, text, zf, fotos, funde, fristen FROM scan WHERE id = ?", arrayOf(id.toString()))
            .use { c -> if (c.moveToFirst()) scanAus(c) else null }

    fun setScanFunde(id: Long, f: List<ScanFund>) {
        writableDatabase.update("scan", ContentValues().apply { put("funde", fundeJson(f)) }, "id = ?", arrayOf(id.toString()))
        Live.rev++
    }

    /** Scan löschen – die Fotodateien gleich mit. */
    fun scanLoeschen(id: Long) {
        scan(id)?.fotos?.forEach { try { java.io.File(it).delete() } catch (_: Exception) { } }
        writableDatabase.delete("scan", "id = ?", arrayOf(id.toString()))
        Live.rev++
    }

    // ---------- Überblick-Pakete ----------
    fun paketSpeichern(text: String, artikel: List<PaketArtikel>): Long {
        val arr = org.json.JSONArray()
        artikel.forEach {
            arr.put(org.json.JSONObject().put("url", it.url).put("titel", it.titel).put("quelle", it.quelle).put("bild", it.bild).put("zf", it.zf))
        }
        val cv = ContentValues().apply { put("ts", System.currentTimeMillis()); put("text", text); put("artikel", arr.toString()) }
        val id = writableDatabase.insert("paket", null, cv)
        artikel.forEach { writableDatabase.update("merk", ContentValues().apply { put("paket", id) }, "url = ?", arrayOf(it.url)) }
        Live.rev++
        return id
    }

    fun pakete(): List<Paket> {
        val out = mutableListOf<Paket>()
        readableDatabase.rawQuery("SELECT id, ts, IFNULL(text, ''), IFNULL(artikel, '[]') FROM paket ORDER BY ts DESC", null).use { c ->
            while (c.moveToNext()) {
                val liste = mutableListOf<PaketArtikel>()
                try {
                    val arr = org.json.JSONArray(c.getString(3))
                    for (i in 0 until arr.length()) {
                        val o = arr.getJSONObject(i)
                        liste += PaketArtikel(o.optString("url"), o.optString("titel"), o.optString("quelle"), o.optString("bild"), o.optString("zf"))
                    }
                } catch (_: Exception) {
                }
                out += Paket(c.getLong(0), c.getLong(1), c.getString(2), liste)
            }
        }
        return out
    }

    /** Paket löschen – samt seiner gemerkten Artikel. */
    fun paketLoeschen(id: Long) {
        writableDatabase.delete("paket", "id = ?", arrayOf(id.toString()))
        writableDatabase.delete("merk", "paket = ?", arrayOf(id.toString()))
        Live.rev++
    }

    /** Paket auflösen – die Artikel kommen zurück in die Liste (wieder ungelesen). */
    fun paketAufloesen(id: Long) {
        writableDatabase.delete("paket", "id = ?", arrayOf(id.toString()))
        writableDatabase.update("merk", ContentValues().apply { put("paket", 0) }, "paket = ?", arrayOf(id.toString()))
        Live.rev++
    }

    // ---------- Quellen & Feed ----------
    fun quellen(): List<Quelle> {
        val out = mutableListOf<Quelle>()
        readableDatabase.rawQuery("SELECT url, name, aktiv, fav FROM quellen ORDER BY fav DESC, name", null).use { c ->
            while (c.moveToNext()) out += Quelle(c.getString(0), c.getString(1), c.getInt(2) == 1, c.getInt(3) == 1)
        }
        return out
    }

    fun quelleSpeichere(url: String, name: String) {
        val cv = ContentValues().apply { put("url", url); put("name", name); put("aktiv", 1) }
        if (writableDatabase.insertWithOnConflict("quellen", null, cv, SQLiteDatabase.CONFLICT_IGNORE) == -1L) {
            writableDatabase.update("quellen", ContentValues().apply { put("name", name); put("aktiv", 1) }, "url = ?", arrayOf(url))
        }
        Live.rev++
    }

    fun quelleFav(url: String, fav: Boolean) {
        writableDatabase.update("quellen", ContentValues().apply { put("fav", if (fav) 1 else 0) }, "url = ?", arrayOf(url))
        Live.rev++
    }

    fun quelleAktiv(url: String, an: Boolean) {
        writableDatabase.update("quellen", ContentValues().apply { put("aktiv", if (an) 1 else 0) }, "url = ?", arrayOf(url))
        Live.rev++
    }

    fun quelleLoeschen(q: Quelle) {
        writableDatabase.delete("quellen", "url = ?", arrayOf(q.url))
        writableDatabase.delete("feed", "quelle = ?", arrayOf(q.name))
        Live.rev++
    }

    fun feedEinfuegen(a: FeedArtikel): Boolean {
        val cv = ContentValues().apply {
            put("link", a.link); put("titel", a.titel); put("quelle", a.quelle)
            put("beschreibung", a.beschreibung); put("ts", a.ts); put("gelesen", 0); put("bild", a.bild)
            put("herkunft", a.herkunft); put("herkunft_url", a.herkunftUrl); put("video", if (a.video) 1 else 0)
            put("region", a.region); put("interesse", a.interesse); put("thema", a.thema)
            put("bezahl", if (a.bezahl) 1 else 0)
            // Schalter „Ohne Bezahlartikel“: gar nicht erst zeigen (kein Bild, keine KI) – 24 h zurückholbar
            put(
                "weg", when {
                    a.bezahl && Einst.ohneBezahl -> 2
                    // Seite mit Bezahlangebot: kurz zurückhalten, bis der Seitenanfang geprüft ist
                    Einst.ohneBezahl && !a.istGoogle && Bezahl.pruefSeite(a.link) -> 3
                    else -> 0
                }
            )
        }
        return writableDatabase.insertWithOnConflict("feed", null, cv, SQLiteDatabase.CONFLICT_IGNORE) != -1L
    }

    /** Sichtbare Artikel (weggewischte nicht). [region] = null: alle, sonst nur diese Region bzw. "" für den normalen Feed. */
    fun feed(limit: Int = 500, region: String? = null): List<FeedArtikel> {
        val out = mutableListOf<FeedArtikel>()
        val (wo, args) = if (region == null) "weg = 0" to arrayOf(limit.toString())
        else "weg = 0 AND IFNULL(region, '') = ?" to arrayOf(region, limit.toString())
        readableDatabase.rawQuery(
            "SELECT link, titel, quelle, beschreibung, ts, gelesen, bild, herkunft, herkunft_url, video, region, interesse, original, thema FROM feed WHERE $wo ORDER BY ts DESC LIMIT ?",
            args
        ).use { c ->
            while (c.moveToNext()) {
                out += FeedArtikel(
                    c.getString(0), c.getString(1), c.getString(2), c.getString(3), c.getLong(4), c.getInt(5) == 1,
                    c.getString(6) ?: "", c.getString(7) ?: "", c.getString(8) ?: "", c.getInt(9) == 1,
                    c.getString(10) ?: "", c.getString(11) ?: "", c.getString(12) ?: "", c.getString(13) ?: ""
                )
            }
        }
        return out
    }

    /** Noch nicht eingeordnete Artikel (Link, Titel, Beschreibung) – neueste zuerst. */
    fun ohneThema(limit: Int): List<OhneThema> {
        val out = mutableListOf<OhneThema>()
        readableDatabase.rawQuery(
            "SELECT link, titel, IFNULL(beschreibung, ''), IFNULL(NULLIF(herkunft, ''), quelle), IFNULL(herkunft_url, '') FROM feed " +
                "WHERE weg = 0 AND IFNULL(thema, '') = '' ORDER BY ts DESC LIMIT ?",
            arrayOf(limit.toString())
        ).use { c -> while (c.moveToNext()) out += OhneThema(c.getString(0), c.getString(1), c.getString(2), c.getString(3) ?: "", c.getString(4)) }
        return out
    }

    fun setVideo(link: String) {
        writableDatabase.update("feed", ContentValues().apply { put("video", 1) }, "link = ? OR original = ?", arrayOf(link, link))
    }

    fun setThema(link: String, thema: String) {
        writableDatabase.update("feed", ContentValues().apply { put("thema", thema) }, "link = ?", arrayOf(link))
    }

    /** Neues eigenes Thema: „Sonstiges“ noch einmal einordnen lassen. */
    fun sonstigesNeu() {
        writableDatabase.update("feed", ContentValues().apply { put("thema", "") }, "thema = ?", arrayOf(Themen.SONST))
    }

    /** Aufgelöste echte Adresse eines Google-News-Artikels speichern. */
    fun setOriginal(link: String, original: String) {
        writableDatabase.update("feed", ContentValues().apply { put("original", original) }, "link = ?", arrayOf(link))
    }

    /** Wischen im Feed: Artikel ausblenden (bleibt in der Datenbank, damit er beim Aktualisieren nicht wiederkommt). */
    fun feedAusblenden(link: String, weg: Boolean) {
        writableDatabase.update("feed", ContentValues().apply { put("weg", if (weg) 1 else 0) }, "link = ?", arrayOf(link))
    }

    /** Artikel einer gelöschten Region entfernen. */
    fun regionLoeschen(id: String) {
        writableDatabase.delete("feed", "region = ?", arrayOf(id))
    }

    fun gelesen(link: String) {
        writableDatabase.update("feed", ContentValues().apply { put("gelesen", 1) }, "link = ?", arrayOf(link))
        Live.rev++
    }

    /** Speichert ein nachgeladenes Bild ("-" = keins vorhanden). Ohne Neuaufbau der Liste. */
    fun setBild(link: String, bild: String) {
        writableDatabase.update("feed", ContentValues().apply { put("bild", bild) }, "link = ?", arrayOf(link))
    }

    fun feedAlteLoeschen(ts: Long) {
        writableDatabase.delete("feed", "ts < ?", arrayOf(ts.toString()))
    }

    fun chats(pkg: String): List<String> {
        val out = mutableListOf<String>()
        readableDatabase.rawQuery("SELECT DISTINCT chat FROM msg WHERE pkg = ? ORDER BY chat", arrayOf(pkg)).use { c ->
            while (c.moveToNext()) out += c.getString(0)
        }
        return out
    }

    fun appGesehen(pkg: String, label: String, standardAn: Boolean) {
        val cv = ContentValues().apply {
            put("pkg", pkg); put("label", label); put("enabled", if (standardAn) 1 else 0)
            put("seen", System.currentTimeMillis())
        }
        val neu = writableDatabase.insertWithOnConflict("apps", null, cv, SQLiteDatabase.CONFLICT_IGNORE) != -1L
        // Früher nur der Paketname bekannt („com.whatsapp“) – jetzt den echten Namen nachtragen
        if (!neu && label != pkg) {
            writableDatabase.update("apps", ContentValues().apply { put("label", label) }, "pkg = ? AND label = pkg", arrayOf(pkg))
        }
        if (neu) Live.rev++
    }

    /** Gespeicherter App-Name (nur wenn er nicht bloß der Paketname ist). */
    fun appName(pkg: String): String? =
        readableDatabase.rawQuery("SELECT label FROM apps WHERE pkg = ? AND label != pkg", arrayOf(pkg)).use { if (it.moveToFirst()) it.getString(0) else null }

    fun apps(): List<AppEintrag> {
        val out = mutableListOf<AppEintrag>()
        readableDatabase.rawQuery("SELECT pkg, label, enabled FROM apps ORDER BY enabled DESC, label", null).use { c ->
            while (c.moveToNext()) out += AppEintrag(c.getString(0), c.getString(1), c.getInt(2) == 1)
        }
        return out
    }

    fun appEnabled(pkg: String): Boolean =
        readableDatabase.rawQuery("SELECT enabled FROM apps WHERE pkg = ?", arrayOf(pkg)).use { c ->
            c.moveToFirst() && c.getInt(0) == 1
        }

    fun setAppEnabled(pkg: String, an: Boolean) {
        writableDatabase.update("apps", ContentValues().apply { put("enabled", if (an) 1 else 0) }, "pkg = ?", arrayOf(pkg))
        Live.rev++
    }
}

/** Text einer Foto- oder Video-Nachricht („📷 Foto“, „Hat ein Bild gesendet“, „🎥 Video“ …). */
val FOTO_TEXT = Regex("📷|📸|🖼|\\b(Foto|Photo|Bild|Image)\\b", RegexOption.IGNORE_CASE)
val VIDEO_TEXT = Regex("🎥|🎬|📹|\\b(Video|GIF)\\b", RegexOption.IGNORE_CASE)

/** Artikel ohne Thema – für die Einordnung. */
data class OhneThema(val link: String, val titel: String, val beschreibung: String, val quelle: String, val herkunftUrl: String)
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/DevLog.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/DevLog.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.os.Build
import androidx.core.app.NotificationManagerCompat
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

object DevLog {
    private var file: File? = null
    private const val TRENNER = "\n---\n"

    fun init(ctx: Context) {
        file = File(ctx.filesDir, "devlog.txt")
    }

    @Synchronized
    fun log(code: String, msg: String, e: Throwable? = null) {
        val f = file ?: return
        try {
            val zeit = SimpleDateFormat("dd.MM. HH:mm:ss", Locale.GERMANY).format(Date())
            var eintrag = "[$zeit] $code: $msg"
            if (e != null) eintrag += "\n" + e.stackTraceToString().take(1500)
            val alt = if (f.exists()) f.readText().split(TRENNER).filter { it.isNotBlank() } else emptyList()
            f.writeText((alt + eintrag).takeLast(200).joinToString(TRENNER))
        } catch (_: Exception) {
        }
    }

    @Synchronized
    fun inhalt(): String {
        val f = file ?: return ""
        return if (f.exists()) f.readText() else ""
    }

    @Synchronized
    fun loeschen() {
        file?.delete()
    }

    fun bericht(ctx: Context): String = buildString {
        appendLine("=== AI Snip Fehlerbericht ===")
        appendLine("App ${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE})")
        appendLine("Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT}) | ${Build.MANUFACTURER} ${Build.MODEL}")
        appendLine("Listener aktiv: ${listenerAktiv(ctx)}")
        appendLine("Anbieter: ${Einst.anbieter} | Modell: ${Einst.modell()} | Ausweich: ${Einst.ausweichAn}")
        appendLine("Keys: " + Anbieterliste.ALLE.joinToString(", ") { it.id + "=" + if (Einst.bereit(it.id)) "ja" else "nein" })
        appendLine("Reihenfolge: " + Einst.reihenfolge().joinToString(" > "))
        val db = Db.get(ctx)
        appendLine("Nachrichten gespeichert: ${db.anzahl()} | Apps aktiv: ${db.apps().count { it.enabled }}")
        appendLine("Filter: ${Einst.zeitfilter} | Max: ${Einst.maxNachrichten} | Löschfrist: ${Einst.loeschTage} Tage")
        appendLine("Kostenlimit: ${if (Einst.limitAn) "an (${Einst.limitBetrag} $)" else "aus"} | Monat: ${"%.4f".format(Einst.ausgabenAktuell())} $")
        appendLine("Profile: ${Einst.profile().size} | App-Sperre: ${Einst.sperreAn}")
        appendLine("News-Quellen: ${db.quellen().count { it.aktiv }}/${db.quellen().size} | Feed: ${db.anzahlFeed()} | Gemerkt: ${db.anzahlMerk()} | Verlauf: ${db.anzahlVerlauf()}")
        appendLine("Alarm: ${Einst.alarmAn} | Filter: ${if (Einst.filterNur.isBlank() && Einst.filterOhne.isBlank()) "aus" else "an"}")
        appendLine("=== Protokoll ===")
        append(inhalt().ifBlank { "Keine Einträge" })
    }
}

fun listenerAktiv(ctx: Context): Boolean =
    NotificationManagerCompat.getEnabledListenerPackages(ctx).contains(ctx.packageName)
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Einst.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Einst.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.content.SharedPreferences
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.setValue
import org.json.JSONArray
import org.json.JSONObject
import java.security.KeyStore
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.UUID
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import kotlin.reflect.KProperty

data class Profil(val id: String, val name: String, val anweisung: String)

const val ARTIKEL_ANWEISUNG =
    "Fasse den Artikel sachlich zusammen. Nenne zuerst die Kernaussage in einem Satz, " +
        "dann die wichtigsten Fakten und Zahlen in Stichpunkten und zum Schluss ein kurzes Fazit – ohne etwas zu wiederholen."

object Crypto {
    private const val ALIAS = "aisnip_key"

    private fun key(): SecretKey {
        val ks = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        (ks.getKey(ALIAS, null) as? SecretKey)?.let { return it }
        val gen = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
        gen.init(
            KeyGenParameterSpec.Builder(ALIAS, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .build()
        )
        return gen.generateKey()
    }

    fun enc(plain: String): String {
        if (plain.isEmpty()) return ""
        val c = Cipher.getInstance("AES/GCM/NoPadding")
        c.init(Cipher.ENCRYPT_MODE, key())
        return Base64.encodeToString(c.iv + c.doFinal(plain.toByteArray()), Base64.NO_WRAP)
    }

    fun dec(data: String): String {
        if (data.isEmpty()) return ""
        return try {
            val raw = Base64.decode(data, Base64.NO_WRAP)
            val c = Cipher.getInstance("AES/GCM/NoPadding")
            c.init(Cipher.DECRYPT_MODE, key(), GCMParameterSpec(128, raw, 0, 12))
            String(c.doFinal(raw, 12, raw.size - 12))
        } catch (e: Exception) {
            DevLog.log("E210", "API-Key konnte nicht entschlüsselt werden, bitte neu eintragen", e)
            ""
        }
    }
}

internal class BoolP(val k: String, val d: Boolean) {
    operator fun getValue(t: Any?, p: KProperty<*>): Boolean = Einst.beobachten().let { Einst.p.getBoolean(k, d) }
    operator fun setValue(t: Any?, p: KProperty<*>, v: Boolean) = Einst.put { putBoolean(k, v) }
}

internal class StrP(val k: String, val d: String) {
    operator fun getValue(t: Any?, p: KProperty<*>): String = Einst.beobachten().let { Einst.p.getString(k, d) ?: d }
    operator fun setValue(t: Any?, p: KProperty<*>, v: String) = Einst.put { putString(k, v) }
}

internal class IntP(val k: String, val d: Int) {
    operator fun getValue(t: Any?, p: KProperty<*>): Int = Einst.beobachten().let { Einst.p.getInt(k, d) }
    operator fun setValue(t: Any?, p: KProperty<*>, v: Int) = Einst.put { putInt(k, v) }
}

internal class FloatP(val k: String, val d: Float) {
    operator fun getValue(t: Any?, p: KProperty<*>): Float = Einst.beobachten().let { Einst.p.getFloat(k, d) }
    operator fun setValue(t: Any?, p: KProperty<*>, v: Float) = Einst.put { putFloat(k, v) }
}

internal class LongP(val k: String, val d: Long) {
    operator fun getValue(t: Any?, p: KProperty<*>): Long = Einst.beobachten().let { Einst.p.getLong(k, d) }
    operator fun setValue(t: Any?, p: KProperty<*>, v: Long) = Einst.put { putLong(k, v) }
}

internal class KeyP(val k: String) {
    operator fun getValue(t: Any?, p: KProperty<*>): String = Einst.beobachten().let { Crypto.dec(Einst.p.getString(k, "") ?: "") }
    operator fun setValue(t: Any?, p: KProperty<*>, v: String) = Einst.put { putString(k, Crypto.enc(v.trim())) }
}

object Einst {
    lateinit var p: SharedPreferences
    var rev by mutableIntStateOf(0)

    fun init(ctx: Context) {
        p = ctx.getSharedPreferences("einst", Context.MODE_PRIVATE)
        if (!p.contains("profile")) {
            speichereProfile(
                listOf(
                    Profil(
                        UUID.randomUUID().toString(), "Standard",
                        "Fasse die Nachrichten übersichtlich zusammen. Gruppiere nach Chat. " +
                            "Nenne zuerst Termine, offene Fragen an mich und Aufgaben. Danach den Rest in Stichpunkten."
                    )
                )
            )
        }
        if (!p.getBoolean("artikel_init", false)) {
            val neu = Profil(UUID.randomUUID().toString(), "Artikel", ARTIKEL_ANWEISUNG)
            speichereProfile(profile() + neu)
            put {
                putString("art_profil", neu.id)
                putBoolean("artikel_init", true)
            }
        }
        // Wer die App schon eingerichtet hat, sieht den Assistenten nicht automatisch
        if (!p.contains("einrichtung") && p.getBoolean("zugestimmt", false)) {
            put { putBoolean("einrichtung", true) }
        }
        // Reparatur: Artikel-Profil-Verweis zeigt ins Leere
        val ids = profile().map { it.id }
        if (artikelProfilId !in ids) {
            profile().firstOrNull { it.name.equals("Artikel", ignoreCase = true) }?.let { artikelProfilId = it.id }
        }
    }

    /** Liest den Änderungszähler, damit die Oberfläche bei jeder Änderung neu zeichnet. */
    fun beobachten(): Int = rev

    fun put(block: SharedPreferences.Editor.() -> Unit) {
        p.edit().apply(block).apply()
        rev++
    }

    var zugestimmt by BoolP("zugestimmt", false)
    var anbieter by StrP("anbieter", "openai")
    var keyOpenai: String
        get() = key("openai")
        set(v) = setKey("openai", v)
    var keyGemini: String
        get() = key("gemini")
        set(v) = setKey("gemini", v)
    var modellOpenai by StrP("m_oa", "gpt-4o-mini")
    var modellGemini by StrP("m_ge", "gemini-3.5-flash-lite")
    var preisInOa by FloatP("pi_oa", 0.15f)
    var preisOutOa by FloatP("po_oa", 0.60f)
    var preisInGe by FloatP("pi_ge", 0.30f)
    var preisOutGe by FloatP("po_ge", 2.50f)
    var maxNachrichten by IntP("max", 50)
    var loeschTage by IntP("tage", 14)
    var sprache by StrP("sprache", "Deutsch")
    var zeitfilter by StrP("filter", "anzahl")
    var letzteZusammenfassung by LongP("letzte", 0L)
    var limitAn by BoolP("limit_an", false)
    var limitBetrag by FloatP("limit", 2f)
    var ausgabenMonat by StrP("ausg_monat", "")
    var ausgaben by FloatP("ausg", 0f)
    var sperreAn by BoolP("sperre", false)
    var designModus by StrP("design", "auto")
    var dynamisch by BoolP("dyn", true)
    var akzent by IntP("akzent", 0)
    var hgTyp by StrP("hg", "standard")
    var hgFarbe by IntP("hg_farbe", 0)
    var abdunkeln by FloatP("dim", 0.35f)
    var unschaerfe by FloatP("blur", 0f)
    var fotoRev by IntP("foto_rev", 0)
    var schrift by FloatP("schrift", 1f)
    var standardProfil by StrP("std_profil", "")
    var artikelProfilId by StrP("art_profil", "")
    var laenge by StrP("laenge", "mittel")
    var filterNur by StrP("filter_nur", "")
    var filterOhne by StrP("filter_ohne", "")
    var nurUngelesen by BoolP("nur_ungelesen", false)
    var alarmAn by BoolP("alarm", false)
    var alarmWoerter by StrP("alarm_woerter", "")
    var letzteAktualisierung by LongP("letzte_akt", 0L)
    var bilder by StrP("bilder", "immer")
    var stil by StrP("stil", "gemischt")
    var eilAlarm by BoolP("eil_alarm", false)
    var bewegterHg by BoolP("parallax", true)
    var tempo by FloatP("tempo", 1f)
    var stimme by StrP("stimme", "")
    /** KI-Stimme: "" = Handy-Stimme, sonst "gemini" oder "openai". */
    var kiStimme by StrP("ki_stimme", "")
    var kiStimmeName by StrP("ki_stimme_name", "")
    var kiStimmStil by StrP("ki_stimm_stil", "nachrichten")
    /** Release-Tag, dessen Update-Hinweis weggewischt wurde. */
    var updateWeg by StrP("update_weg", "")
    var kartenFormat by StrP("karte_format", "quadrat")
    var kartenStil by StrP("karte_stil", "dunkel")
    var kartenFoto by BoolP("karte_foto", true)

    fun artikelProfil(): Profil {
        val alle = profile()
        return alle.firstOrNull { it.id == artikelProfilId }
            ?: alle.firstOrNull { it.name.equals("Artikel", ignoreCase = true) }
            ?: alle.firstOrNull()
            ?: Profil("artikel", "Artikel", ARTIKEL_ANWEISUNG)
    }

    // ---- Anbieter-spezifische Werte (OpenAI/Gemini behalten ihre alten Speichernamen) ----
    private fun kuerzel(id: String) = when (id) {
        "openai" -> "oa"
        "gemini" -> "ge"
        else -> id
    }

    fun key(id: String): String {
        beobachten()
        return Crypto.dec(p.getString("k_" + kuerzel(id), "") ?: "")
    }

    fun setKey(id: String, v: String) = put { putString("k_" + kuerzel(id), Crypto.enc(v.trim())) }

    fun modellVon(id: String): String {
        beobachten()
        return (p.getString("m_" + kuerzel(id), null) ?: Anbieterliste.get(id).standardModell).trim()
    }

    fun setModell(id: String, v: String) = put { putString("m_" + kuerzel(id), v.trim()) }

    fun preisIn(id: String): Float {
        beobachten()
        return p.getFloat("pi_" + kuerzel(id), Anbieterliste.get(id).preisIn)
    }

    fun preisOut(id: String): Float {
        beobachten()
        return p.getFloat("po_" + kuerzel(id), Anbieterliste.get(id).preisOut)
    }

    fun setPreisIn(id: String, v: Float) = put { putFloat("pi_" + kuerzel(id), v) }
    fun setPreisOut(id: String, v: Float) = put { putFloat("po_" + kuerzel(id), v) }

    var eigenUrl by StrP("eigen_url", "")
    var bilderAnKi by BoolP("bilder_ki", false)
    var webImmer by BoolP("web_immer", false)
    var einrichtungFertig by BoolP("einrichtung", false)
    /** News-Überblick aus- oder eingeklappt – bleibt so, bis der Nutzer es ändert. */
    var ueberblickOffen by BoolP("ub_offen", true)
    var chatZfOffen by BoolP("chat_zf_offen", true)
    /** Regional-Feed: Regionen (JSON) und gewählter Feed ("" = Alle, sonst Region-Id). */
    var regionen by StrP("regionen", "[]")
    var feedWahl by StrP("feed_wahl", "")
    /** Google-Links nur im WLAN auflösen (Bilder & Zusammenfassung für Google-Artikel). */
    var googleNurWlan by BoolP("google_wlan", false)

    // 3.1: Stil & Verzierungen
    var farbStil by StrP("farb_stil", "jahreszeit")
    var stilFruehling by StrP("stil_fruehling", "salbei")
    var stilSommer by StrP("stil_sommer", "rose")
    var stilHerbst by StrP("stil_herbst", "mokka")
    var stilWinter by StrP("stil_winter", "lavendel")
    var hgMuster by StrP("hg_muster", "wellen")
    var buchSchrift by BoolP("buch_schrift", true)
    var begruessung by BoolP("begruessung", true)
    var nutzerName by StrP("nutzer_name", "")
    var dekoZweig by BoolP("deko_zweig", true)
    var dekoTrenner by BoolP("deko_trenner", true)
    var dekoInitiale by BoolP("deko_initiale", true)
    var dekoZitat by BoolP("deko_zitat", true)
    var dekoEcken by BoolP("deko_ecken", true)
    var dekoJahreszeit by BoolP("deko_jahreszeit", true)
    var dekoBelohnung by BoolP("deko_belohnung", true)

    // 3.0: Video-Player
    var videoDoppeltipp by BoolP("video_doppeltipp", true)
    var videoWischen by BoolP("video_wischen", true)
    var videoHalten by BoolP("video_halten", true)
    var videoRunter by BoolP("video_runter", true)
    var videoMini by BoolP("video_mini", true)
    var videoMerken by BoolP("video_merken", true)
    var videoBenachrichtigung by BoolP("video_benachrichtigung", true)
    // 3.3: Standard-Auflösung (0 = Auto, sonst Zeilen wie 480)
    var videoQualiWlan by IntP("video_quali_wlan", 0)
    var videoQualiMobil by IntP("video_quali_mobil", 480)
    // 3.5: beim Vorlesen „Auf einen Blick“ auslassen (für ältere Zusammenfassungen mit Doppelungen)
    var blickUeberspringen by BoolP("blick_ueberspringen", false)
    // 3.6: Fotos im Artikel (Collage/Galerie): immer, wlan, aus
    var artikelFotos by StrP("artikel_fotos", "wlan")

    // 2.7: Bezahlartikel nicht aufnehmen
    var ohneBezahl by BoolP("ohne_bezahl", false)
    var bildHolenErklaert by BoolP("bild_holen_erklaert", false)
    /** Gelernte Seiten mit Bezahlschranke (| getrennt). */
    var bezahlSeiten by StrP("bezahl_seiten", "")
    /** Zuletzt per Benachrichtigung gemeldete Version. */
    var updateGemeldet by StrP("update_gemeldet", "")

    // 2.6: Gelesene Chats
    /** Stunden, nach denen gelesene Chats gelöscht werden: -1 = nie, 0 = sofort nach dem Zuklappen. */
    var gelesenLoeschen by IntP("gelesen_loeschen", 1)
    /** Beim Aufklappen die Android-Benachrichtigung des Chats entfernen. */
    var benachrichtigungWeg by BoolP("benachrichtigung_weg", true)
    /** Apps, in denen Aufklappen auch im Messenger „als gelesen“ markiert (Paketnamen, | getrennt). */
    var gelesenSync by StrP("gelesen_sync", "")
    var chatsBereinigt by StrP("chats_bereinigt", "")

    // 2.5: Themen-Filter
    var themenReihe by StrP("themen_reihe", "")
    var themenAus by StrP("themen_aus", "")
    var kiThemen by BoolP("ki_themen", true)
    var themenGeprueft by StrP("themen_geprueft", "")

    // 2.5: Morgen-Briefing
    var briefingAn by BoolP("briefing_an", false)
    var briefingZeit by StrP("briefing_zeit", "07:00")

    // 2.5: Wöchentliche Sicherung der Einstellungen (ohne API-Keys)
    var autoSicherung by BoolP("auto_sicherung", true)
    var letzteSicherung by LongP("letzte_sicherung", 0L)
    /** Seiten ohne eigenen Feed: "google" = immer über Google folgen, "skip" = überspringen, "sammeln" = am Ende fragen. */
    var ohneFeed by StrP("ohne_feed", "google")
    /** Sende-Helfer je App (JSON: Paket → "aus" / "einfuegen" / "senden"). */
    var autoSenden by StrP("auto_senden", "{}")
    /** Aufgeklappte Messenger-Gruppen im Reiter Chats. */
    var offeneApps by StrP("offene_apps", "")
    /** Höchstens so viele Artikel pro Quelle und Tag im Feed (0 = unbegrenzt). */
    var vielschreiber by IntP("vielschreiber", 15)
    var ausweichAn by BoolP("ausweich", true)
    var sperreZeit by IntP("sperre_zeit", 120)
    var mitscrollen by BoolP("mitscrollen", true)
    var benachrichtigungGefragt by BoolP("notif_gefragt", false)

    /** Ausweich-Reihenfolge der Anbieter (IDs). */
    fun reihenfolge(): List<String> {
        beobachten()
        val roh = p.getString("reihenfolge", null)
        val gespeichert = if (roh == null) emptyList() else JSONArray(roh).let { a -> (0 until a.length()).map { a.getString(it) } }
        val alle = Anbieterliste.ALLE.map { it.id }
        return (gespeichert.filter { it in alle } + alle).distinct()
    }

    fun setReihenfolge(liste: List<String>) = put { putString("reihenfolge", JSONArray(liste).toString()) }

    /** Ist dieser Anbieter nutzbar (Key vorhanden, beim eigenen auch Adresse)? */
    fun bereit(id: String): Boolean = key(id).isNotBlank() && (id != "eigen" || eigenUrl.isNotBlank())

    fun modell(): String = modellVon(anbieter)

    // ---- Kosten ----
    private fun monat() = SimpleDateFormat("yyyy-MM", Locale.US).format(Date())

    fun ausgabenAktuell(): Float = if (ausgabenMonat == monat()) ausgaben else 0f

    fun addAusgaben(betrag: Double) {
        val m = monat()
        val basis = if (ausgabenMonat == m) ausgaben else 0f
        put {
            putString("ausg_monat", m)
            putFloat("ausg", basis + betrag.toFloat())
        }
    }

    // ---- Ausgeschlossene Chats ("pkg|chat") ----
    fun ausgeschlossen(): Set<String> {
        val a = JSONArray(p.getString("excl", "[]") ?: "[]")
        return (0 until a.length()).map { a.getString(it) }.toSet()
    }

    fun setAusgeschlossen(eintrag: String, aus: Boolean) {
        val s = ausgeschlossen().toMutableSet()
        if (aus) s.add(eintrag) else s.remove(eintrag)
        put { putString("excl", JSONArray(s.toList()).toString()) }
    }

    // ---- Profile ----
    fun profile(): List<Profil> {
        val a = JSONArray(p.getString("profile", "[]") ?: "[]")
        return (0 until a.length()).map {
            val o = a.getJSONObject(it)
            Profil(o.getString("id"), o.getString("name"), o.getString("anweisung"))
        }
    }

    fun speichereProfile(liste: List<Profil>) {
        val a = JSONArray()
        liste.forEach { a.put(JSONObject().put("id", it.id).put("name", it.name).put("anweisung", it.anweisung)) }
        put { putString("profile", a.toString()) }
    }

    fun standard(): Profil? {
        val alle = profile()
        return alle.firstOrNull { it.id == standardProfil } ?: alle.firstOrNull()
    }

    fun exportProfile(): String {
        val a = JSONArray()
        profile().forEach { a.put(JSONObject().put("name", it.name).put("anweisung", it.anweisung)) }
        return JSONObject().put("aisnip_profile", a).toString(2)
    }

    fun importProfile(text: String): Int {
        val o = JSONObject(text.trim())
        val a = o.getJSONArray("aisnip_profile")
        val neu = (0 until a.length()).map {
            val j = a.getJSONObject(it)
            Profil(UUID.randomUUID().toString(), j.getString("name"), j.getString("anweisung"))
        }
        speichereProfile(profile() + neu)
        return neu.size
    }

    // ---- Cache ----
    fun cache(profilId: String): Pair<String, String>? {
        val s = p.getString("cache_$profilId", null) ?: return null
        return try {
            val o = JSONObject(s)
            o.getString("k") to o.getString("t")
        } catch (_: Exception) {
            null
        }
    }

    fun setCache(profilId: String, k: String, t: String) {
        put { putString("cache_$profilId", JSONObject().put("k", k).put("t", t).toString()) }
    }

    fun loescheCaches() {
        val keys = p.all.keys.filter { it.startsWith("cache_") }
        put { keys.forEach { remove(it) } }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Extras.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Extras.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.Manifest
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.provider.MediaStore
import android.widget.RemoteViews
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import kotlinx.coroutines.launch
import java.io.File
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import java.util.concurrent.TimeUnit

// ======================= Absturz-Bericht =======================

/** Merkt sich einen Absturz – beim nächsten Start bietet AI Snip „Bericht kopieren“ an. */
object Absturz {
    private fun datei(ctx: Context) = File(ctx.filesDir, "absturz.txt")

    fun speichern(ctx: Context, t: Thread, e: Throwable) {
        try {
            val text = buildString {
                appendLine("=== AI Snip Absturz ===")
                appendLine("Zeit: " + SimpleDateFormat("dd.MM.yyyy HH:mm:ss", Locale.GERMANY).format(Date()))
                appendLine("App ${BuildConfig.VERSION_NAME} · Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT}) · ${Build.MANUFACTURER} ${Build.MODEL}")
                appendLine("Thread: ${t.name}")
                appendLine(android.util.Log.getStackTraceString(e).take(12_000))
            }
            datei(ctx).writeText(text)
        } catch (_: Exception) {
        }
    }

    /** Bericht des letzten Absturzes (ohne API-Keys – es stehen nur Fehlerzeilen darin). */
    fun bericht(ctx: Context): String? = try {
        datei(ctx).takeIf { it.exists() }?.readText()?.takeIf { it.isNotBlank() }
    } catch (_: Exception) {
        null
    }

    fun vergessen(ctx: Context) {
        try {
            datei(ctx).delete()
        } catch (_: Exception) {
        }
    }
}

// ======================= Wöchentliche Sicherung =======================

/** Sichert die Einstellungen einmal pro Woche in „Downloads/AI Snip“ (ohne API-Keys, die letzten 4 bleiben). */
object Sicherung {
    private const val ARBEIT = "aisnip_sicherung"

    fun planen(ctx: Context) {
        try {
            val wm = WorkManager.getInstance(ctx)
            if (Einst.autoSicherung) {
                val req = PeriodicWorkRequestBuilder<SicherungWorker>(7, TimeUnit.DAYS)
                    .setInitialDelay(1, TimeUnit.HOURS)
                    .build()
                wm.enqueueUniquePeriodicWork(ARBEIT, ExistingPeriodicWorkPolicy.KEEP, req)
            } else {
                wm.cancelUniqueWork(ARBEIT)
            }
        } catch (e: Exception) {
            DevLog.log("E496", "Sicherung konnte nicht geplant werden", e)
        }
    }

    /** Schreibt eine Sicherung nach Downloads/AI Snip. Gibt den Dateinamen zurück. */
    fun jetzt(ctx: Context): String {
        val text = Backup.export(ctx)
        val name = "AI-Snip-Sicherung-" + SimpleDateFormat("yyyy-MM-dd", Locale.GERMANY).format(Date()) + ".json"
        val cr = ctx.contentResolver
        val ordner = android.os.Environment.DIRECTORY_DOWNLOADS + "/AI Snip"
        // Gleicher Tag: alte Datei ersetzen
        alte(ctx).filter { it.second == name }.forEach {
            try {
                cr.delete(it.first, null, null)
            } catch (_: Exception) {
            }
        }
        val werte = ContentValues().apply {
            put(MediaStore.MediaColumns.DISPLAY_NAME, name)
            put(MediaStore.MediaColumns.MIME_TYPE, "application/json")
            put(MediaStore.MediaColumns.RELATIVE_PATH, ordner)
        }
        val uri = cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, werte) ?: throw AiFehler("E496", "Sicherung konnte nicht angelegt werden")
        cr.openOutputStream(uri)?.use { it.write(text.toByteArray()) }
        // Nur die letzten 4 behalten
        alte(ctx).drop(4).forEach {
            try {
                cr.delete(it.first, null, null)
            } catch (_: Exception) {
            }
        }
        Einst.letzteSicherung = System.currentTimeMillis()
        return name
    }

    /** Eigene Sicherungen, neueste zuerst. */
    private fun alte(ctx: Context): List<Pair<android.net.Uri, String>> {
        val out = mutableListOf<Pair<android.net.Uri, String>>()
        try {
            ctx.contentResolver.query(
                MediaStore.Downloads.EXTERNAL_CONTENT_URI,
                arrayOf(android.provider.BaseColumns._ID, MediaStore.MediaColumns.DISPLAY_NAME),
                "${MediaStore.MediaColumns.DISPLAY_NAME} LIKE ?", arrayOf("AI-Snip-Sicherung-%"),
                "${MediaStore.MediaColumns.DATE_ADDED} DESC"
            )?.use { c ->
                while (c.moveToNext()) {
                    out += android.content.ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI, c.getLong(0)) to c.getString(1)
                }
            }
        } catch (_: Exception) {
        }
        return out
    }
}

class SicherungWorker(ctx: Context, params: WorkerParameters) : CoroutineWorker(ctx, params) {
    override suspend fun doWork(): Result = try {
        if (Einst.autoSicherung) Sicherung.jetzt(applicationContext)
        Result.success()
    } catch (e: Exception) {
        DevLog.log("E496", "Wöchentliche Sicherung fehlgeschlagen", e)
        Result.success()
    }
}

// ======================= Morgen-Briefing =======================

object Briefing {
    private const val ARBEIT = "aisnip_briefing"
    private const val KANAL = "briefing"

    private fun datei(ctx: Context) = File(ctx.filesDir, "briefing.md")

    fun text(ctx: Context): String = try {
        datei(ctx).takeIf { it.exists() }?.readText() ?: ""
    } catch (_: Exception) {
        ""
    }

    fun zeit(ctx: Context): Long = datei(ctx).let { if (it.exists()) it.lastModified() else 0L }

    /** Millisekunden bis zur nächsten eingestellten Uhrzeit. */
    private fun bisZur(zeit: String): Long {
        val (h, m) = zeit.split(":").let { (it.getOrNull(0)?.toIntOrNull() ?: 7) to (it.getOrNull(1)?.toIntOrNull() ?: 0) }
        val jetzt = Calendar.getInstance()
        val ziel = (jetzt.clone() as Calendar).apply {
            set(Calendar.HOUR_OF_DAY, h.coerceIn(0, 23)); set(Calendar.MINUTE, m.coerceIn(0, 59))
            set(Calendar.SECOND, 0); set(Calendar.MILLISECOND, 0)
        }
        if (!ziel.after(jetzt)) ziel.add(Calendar.DAY_OF_MONTH, 1)
        return ziel.timeInMillis - jetzt.timeInMillis
    }

    /** [neu] = Uhrzeit geändert: Plan neu anlegen. */
    fun planen(ctx: Context, neu: Boolean = false) {
        try {
            val wm = WorkManager.getInstance(ctx)
            if (Einst.briefingAn) {
                val req = PeriodicWorkRequestBuilder<BriefingWorker>(24, TimeUnit.HOURS)
                    .setInitialDelay(bisZur(Einst.briefingZeit), TimeUnit.MILLISECONDS)
                    .setConstraints(Constraints.Builder().setRequiredNetworkType(NetworkType.CONNECTED).build())
                    .build()
                wm.enqueueUniquePeriodicWork(
                    ARBEIT,
                    if (neu) ExistingPeriodicWorkPolicy.CANCEL_AND_REENQUEUE else ExistingPeriodicWorkPolicy.KEEP,
                    req
                )
            } else {
                wm.cancelUniqueWork(ARBEIT)
            }
        } catch (e: Exception) {
            DevLog.log("E813", "Morgen-Briefing konnte nicht geplant werden", e)
        }
    }

    /** Sofort im Hintergrund erstellen (Knopf „Jetzt erstellen“). */
    fun sofort(ctx: Context) {
        WorkManager.getInstance(ctx).enqueue(
            OneTimeWorkRequestBuilder<BriefingWorker>()
                .setConstraints(Constraints.Builder().setRequiredNetworkType(NetworkType.CONNECTED).build())
                .build()
        )
    }

    /** Erstellt das Briefing aus Feed, Regionen und ungelesenen Chats. */
    suspend fun erstellen(ctx: Context): String {
        try {
            Feeds.aktualisieren(ctx)
        } catch (e: Exception) {
            DevLog.log("E813", "Briefing: Feed nicht aktualisiert", e)
        }
        val db = Db.get(ctx)
        val tag = System.currentTimeMillis() - 20 * 3_600_000L
        val zeilen = mutableListOf<String>()
        Feeds.liste(ctx, "").filter { it.ts > tag }.take(40).forEach {
            zeilen += "- ${it.titel} (${it.anzeige}${if (it.weitere.isNotEmpty()) ", ${it.weitere.size + 1} Quellen" else ""})"
        }
        Regionen.alle().forEach { r ->
            db.feed(60, r.id).filter { it.ts > tag }.take(8).forEach { zeilen += "- 📍 ${r.name}: ${it.titel} (${it.anzeige})" }
        }
        if (zeilen.isEmpty()) throw AiFehler("E400", "Keine aktuellen Schlagzeilen für das Briefing")
        val neu = db.nachrichten(seit = System.currentTimeMillis() - 24 * 3_600_000L, limit = 500).filter { Gelesen.istNeu(ctx, it) }
        val chats = neu.groupBy { "${it.app} · ${it.chat}" }.entries.take(15).joinToString("\n") { (k, l) ->
            "$k: " + l.takeLast(3).joinToString(" | ") { m -> "${m.sender}: ${m.text.take(120)}" }
        }
        val r = Ai.briefing(zeilen.joinToString("\n"), chats)
        val titel = "Morgen-Briefing " + SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY).format(Date())
        datei(ctx).writeText(r.text)
        db.verlaufSpeichere(sha("br|" + System.currentTimeMillis()), "", titel, "${zeilen.size} Schlagzeilen · ${neu.size} Chat-Nachrichten", r.text)
        return r.text
    }

    fun melden(ctx: Context, text: String) {
        if (Build.VERSION.SDK_INT >= 33 &&
            ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) return
        val nm = NotificationManagerCompat.from(ctx)
        nm.createNotificationChannel(
            NotificationChannelCompat.Builder(KANAL, NotificationManagerCompat.IMPORTANCE_DEFAULT).setName("Morgen-Briefing").build()
        )
        fun oeffnen(nr: Int, vorlesen: Boolean): PendingIntent {
            val i = Intent(ctx, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                .putExtra("seite", "briefing")
                .putExtra("vorlesen", vorlesen)
            return PendingIntent.getActivity(ctx, nr, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        }
        val klar = Md.klartext(text)
        try {
            nm.notify(
                1500,
                NotificationCompat.Builder(ctx, KANAL)
                    .setSmallIcon(R.drawable.ic_tile)
                    .setContentTitle("☀️ Dein Morgen-Briefing")
                    .setContentText(klar.lines().firstOrNull { it.isNotBlank() && !it.startsWith("Top") } ?: klar.take(80))
                    .setStyle(NotificationCompat.BigTextStyle().bigText(klar.take(900)))
                    .setContentIntent(oeffnen(1501, false))
                    .addAction(0, "🔊 Vorlesen", oeffnen(1502, true))
                    .setAutoCancel(true)
                    .build()
            )
        } catch (e: SecurityException) {
            DevLog.log("E810", "Benachrichtigung nicht erlaubt", e)
        }
    }
}

class BriefingWorker(ctx: Context, params: WorkerParameters) : CoroutineWorker(ctx, params) {
    override suspend fun doWork(): Result = try {
        val t = Briefing.erstellen(applicationContext)
        Briefing.melden(applicationContext, t)
        Result.success()
    } catch (e: Exception) {
        DevLog.log("E813", "Morgen-Briefing fehlgeschlagen", e)
        if (runAttemptCount < 2) Result.retry() else Result.success()
    }
}

// ======================= Startbildschirm-Widget =======================

/** Widget: neueste Schlagzeilen zu deinen Stichwörtern und ungelesene Chats. Antippen öffnet die Zusammenfassung. */
class SnipWidget : AppWidgetProvider() {
    override fun onUpdate(ctx: Context, mgr: AppWidgetManager, ids: IntArray) {
        zeichnen(ctx, mgr, ids)
    }

    companion object {
        private val ZEILEN = intArrayOf(R.id.w_t1, R.id.w_t2, R.id.w_t3, R.id.w_t4, R.id.w_t5)

        private val bereich = kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.SupervisorJob() + kotlinx.coroutines.Dispatchers.IO)
        private var auftrag: kotlinx.coroutines.Job? = null

        /** Im Hintergrund neu zeichnen – mehrere Aufrufe kurz hintereinander zählen als einer. */
        fun auffrischen(ctx: Context) {
            val app = ctx.applicationContext
            auftrag?.cancel()
            auftrag = bereich.launch {
                kotlinx.coroutines.delay(800)
                try {
                    val mgr = AppWidgetManager.getInstance(app)
                    val ids = mgr.getAppWidgetIds(ComponentName(app, SnipWidget::class.java))
                    if (ids.isNotEmpty()) zeichnen(app, mgr, ids)
                } catch (e: Exception) {
                    DevLog.log("E820", "Widget nicht aktualisiert", e)
                }
            }
        }

        private fun zeichnen(ctx: Context, mgr: AppWidgetManager, ids: IntArray) {
            val db = Db.get(ctx)
            val woerter = Feeds.woerter(Einst.alarmWoerter)
            val treffer = if (woerter.isEmpty()) emptyList() else db.feed(400).filter { Feeds.istAlarm(it) }.take(ZEILEN.size)
            val neuChats = try {
                Gelesen.anzahl(ctx, db.nachrichten(limit = 300))
            } catch (_: Exception) {
                0
            }
            val v = RemoteViews(ctx.packageName, R.layout.widget)
            v.setTextViewText(R.id.w_chats, if (neuChats > 0) "💬 $neuChats ungelesen" else "💬 keine neuen Chats")
            v.setOnClickPendingIntent(R.id.w_chats, oeffnen(ctx, 4000, "tab", "chats"))
            v.setOnClickPendingIntent(R.id.w_kopf, oeffnen(ctx, 4001, "tab", "news"))
            val leer = when {
                woerter.isEmpty() -> "Keine Stichwörter eingetragen – in AI Snip unter News → ✏️ → Stichwort-Alarm."
                treffer.isEmpty() -> "Noch keine Treffer für: " + woerter.take(5).joinToString(", ")
                else -> ""
            }
            v.setTextViewText(R.id.w_leer, leer)
            v.setViewVisibility(R.id.w_leer, if (leer.isEmpty()) android.view.View.GONE else android.view.View.VISIBLE)
            ZEILEN.forEachIndexed { i, id ->
                val a = treffer.getOrNull(i)
                if (a == null) {
                    v.setViewVisibility(id, android.view.View.GONE)
                } else {
                    v.setViewVisibility(id, android.view.View.VISIBLE)
                    v.setTextViewText(id, "• ${a.titel}  ·  ${a.anzeige}")
                    v.setOnClickPendingIntent(id, oeffnen(ctx, 4100 + i, "artikel", a.original.ifBlank { a.link }))
                }
            }
            for (w in ids) mgr.updateAppWidget(w, v)
        }

        private fun oeffnen(ctx: Context, nr: Int, schluessel: String, wert: String): PendingIntent {
            val i = Intent(ctx, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                .putExtra(schluessel, wert)
            return PendingIntent.getActivity(ctx, nr, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Feeds.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Feeds.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.util.Xml
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.sync.withPermit
import kotlinx.coroutines.withContext
import org.xmlpull.v1.XmlPullParser
import java.io.StringReader
import java.net.URL
import java.net.URLEncoder
import java.text.SimpleDateFormat
import java.util.Locale

object Feeds {

    val VORSCHLAEGE = listOf(
        "Tagesschau" to "https://www.tagesschau.de/index~rss2.xml",
        "Spiegel" to "https://www.spiegel.de/schlagzeilen/index.rss",
        "Welt" to "https://www.welt.de/feeds/latest.rss",
        "n-tv" to "https://www.n-tv.de/rss",
        "NZZ" to "https://www.nzz.ch/recent.rss",
        "Epoch Times" to "epochtimes.de",
        "Focus" to "focus.de",
        "Anti-Spiegel" to "anti-spiegel.ru",
        "Apollo News" to "apollo-news.net",
        "Google News" to "https://news.google.com/rss?hl=de&gl=DE&ceid=DE:de"
    )

    /** Bekannte Feed-Adressen großer Seiten (werden vor der automatischen Suche probiert). */
    private val BEKANNT = mapOf(
        "apollo-news.net" to listOf("https://apollo-news.net/feed/"),
        "finanzen.net" to listOf("https://www.finanzen.net/rss/news", "https://www.finanzen.net/rss/analysen"),
        "handelsblatt.com" to listOf("https://www.handelsblatt.com/contentexport/feed/schlagzeilen"),
        "bild.de" to listOf("https://www.bild.de/feed/alles.xml"),
        "faz.net" to listOf("https://www.faz.net/rss/aktuell/"),
        "zeit.de" to listOf("https://newsfeed.zeit.de/index"),
        "sueddeutsche.de" to listOf("https://rss.sueddeutsche.de/rss/Topthemen"),
        "tagesspiegel.de" to listOf("https://www.tagesspiegel.de/contentexport/feed/home"),
        "focus.de" to listOf("https://rss.focus.de/fol/XML/rss_folnews.xml"),
        "stern.de" to listOf("https://www.stern.de/feed/standard/alle-nachrichten/"),
        "t-online.de" to listOf("https://www.t-online.de/feed.rss"),
        "heise.de" to listOf("https://www.heise.de/rss/heise-atom.xml"),
        "manager-magazin.de" to listOf("https://www.manager-magazin.de/news/index.rss")
    )

    fun googleSuche(wort: String): String =
        "https://news.google.com/rss/search?q=" + URLEncoder.encode(wort.trim(), "UTF-8") + "&hl=de&gl=DE&ceid=DE:de"

    private fun istFeed(s: String): Boolean {
        val kopf = s.take(1500).lowercase()
        return kopf.contains("<rss") || kopf.contains("<feed") || kopf.contains("<rdf:rdf")
    }

    private fun istSitemap(s: String): Boolean {
        val kopf = s.take(3000).lowercase()
        return kopf.contains("<urlset") || kopf.contains("<sitemapindex")
    }

    /** Folgt einem Sitemap-Index zur News-Sitemap. Gibt (Adresse, Inhalt) einer News-Sitemap zurück oder null. */
    private fun newsSitemap(url: String, inhalt: String, tiefe: Int = 0): Pair<String, String>? {
        if (inhalt.contains("<urlset", ignoreCase = true)) {
            return if (inhalt.contains("news:", ignoreCase = true) || inhalt.contains("<lastmod", ignoreCase = true)) url to inhalt else null
        }
        if (tiefe > 1 || !inhalt.contains("<sitemapindex", ignoreCase = true)) return null
        val locs = Regex("<loc>\\s*(?:<!\\[CDATA\\[)?([^<\\]]+)", RegexOption.IGNORE_CASE).findAll(inhalt).map { it.groupValues[1].trim() }.toList()
        val bevorzugt = locs.filter { it.contains("news", ignoreCase = true) } + locs.take(2)
        for (l in bevorzugt.distinct().take(4)) {
            try {
                val (_, t) = Net.get(l, "E461")
                newsSitemap(l, t, tiefe + 1)?.let { return it }
            } catch (_: Exception) {
            }
        }
        return null
    }

    /** Google-News-Ersatz für Seiten ohne eigenen Feed. */
    fun googleSeite(adresse: String): String =
        "https://news.google.com/rss/search?q=" + URLEncoder.encode("site:" + ArtikelLeser.host(adresse), "UTF-8") + "&hl=de&gl=DE&ceid=DE:de"

    /**
     * Findet zu einer Eingabe (Webseite oder Feed-Link) einen Feed: RSS/Atom → weitere Pfade → News-Sitemap.
     * Wirft E462, wenn nichts gefunden wurde (dann kann Google News als Ausweg angeboten werden).
     */
    suspend fun hinzufuegen(ctx: Context, eingabe: String, name: String? = null): String = withContext(Dispatchers.IO) {
        var u = eingabe.trim()
        if (u.isEmpty()) throw AiFehler("E461", "Bitte eine Adresse eingeben")
        if (!u.startsWith("http")) u = "https://$u"
        // Startseite laden – blockt die Seite (z. B. HTTP 403), trotzdem weitersuchen
        val (endUrl, inhalt) = try {
            Net.get(u, "E461")
        } catch (e: AiFehler) {
            if (e.code == "E300") throw e
            DevLog.log("E461", "Startseite blockiert (${e.message}) – suche Feed trotzdem weiter")
            u to ""
        }
        var feedUrl: String? = null
        var feedInhalt: String? = null
        for (k in BEKANNT[domain(endUrl)] ?: emptyList()) {
            try {
                val (_, t) = Net.get(k, "E461")
                if (istFeed(t)) {
                    feedUrl = k
                    feedInhalt = t
                    break
                }
            } catch (_: AiFehler) {
            }
        }
        if (feedUrl != null) {
            // bekannter Feed gefunden
        } else if (istFeed(inhalt) || istSitemap(inhalt)) {
            feedUrl = u
            feedInhalt = inhalt
        } else {
            val treffer = Regex(
                "<link[^>]+type=[\"']application/(?:rss|atom)\\+xml[\"'][^>]*>",
                RegexOption.IGNORE_CASE
            ).findAll(inhalt).mapNotNull {
                Regex("href=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE).find(it.value)?.groupValues?.get(1)
            }.toList()
            val pfade = listOf(
                "/feed", "/rss", "/rss.xml", "/feed.xml", "/index.rss", "/feeds/latest.rss", "/feed/", "/rss/",
                "/feed/rss", "/atom.xml", "/index.xml", "/rss.php", "/feeds/all.rss", "/rss/news.xml"
            )
            val kandidaten = (treffer.map { URL(URL(endUrl), it.replace("&amp;", "&")).toString() } +
                pfade.map { URL(URL(endUrl), it).toString() }).distinct()
            for (k in kandidaten) {
                try {
                    val (_, t) = Net.get(k, "E461")
                    if (istFeed(t)) {
                        feedUrl = k
                        feedInhalt = t
                        break
                    }
                } catch (_: AiFehler) {
                }
            }
            // Ersatz: News-Sitemap (über robots.txt oder typische Pfade)
            if (feedUrl == null) {
                val robots = try {
                    Net.get(URL(URL(endUrl), "/robots.txt").toString(), "E461").second
                } catch (_: Exception) {
                    ""
                }
                val ausRobots = Regex("(?im)^\\s*sitemap:\\s*(\\S+)").findAll(robots).map { it.groupValues[1] }.toList()
                val sitemapKandidaten = (ausRobots.sortedByDescending { it.contains("news", ignoreCase = true) } +
                    listOf("/news-sitemap.xml", "/sitemap-news.xml", "/sitemap_news.xml", "/news_sitemap.xml", "/sitemaps/news.xml")
                        .map { URL(URL(endUrl), it).toString() }).distinct().take(8)
                for (k in sitemapKandidaten) {
                    try {
                        val (_, t) = Net.get(k, "E461")
                        val ns = newsSitemap(k, t)
                        if (ns != null) {
                            feedUrl = ns.first
                            feedInhalt = ns.second
                            break
                        }
                    } catch (_: Exception) {
                    }
                }
            }
        }
        if (feedUrl == null || feedInhalt == null) {
            throw AiFehler("E462", "Diese Seite bietet keinen eigenen News-Feed an")
        }
        val kanal = if (istSitemap(feedInhalt)) null else parse(feedInhalt, "").first
        val anzeige = name ?: kanal?.takeIf { it.isNotBlank() }?.take(40) ?: ArtikelLeser.host(endUrl)
        Db.get(ctx).quelleSpeichere(feedUrl, anzeige)
        anzeige
    }

    /** Fügt eine Seite ohne eigenen Feed über die Google-News-Suche hinzu. */
    fun ueberGoogle(ctx: Context, adresse: String, name: String): String {
        val n = "$name (via Google)"
        Db.get(ctx).quelleSpeichere(googleSeite(adresse), n)
        return n
    }

    /** Lädt alle aktiven Quellen neu. Gibt die neu hinzugekommenen Artikel zurück. */
    suspend fun aktualisieren(ctx: Context): List<FeedArtikel> = withContext(Dispatchers.IO) {
        val db = Db.get(ctx)
        val neu = mutableListOf<FeedArtikel>()
        // Aufgaben: alle eigenen Quellen + Regional-Suchen (Region allgemein und je Interesse)
        class Aufgabe(val name: String, val url: String, val quelle: String, val region: String = "", val interesse: String = "")
        val aufgaben = db.quellen().filter { it.aktiv }.map { Aufgabe(it.name, it.url, it.name) } +
            Regionen.alle().flatMap { r ->
                Regionen.suchen(r).map { (url, i) -> Aufgabe("📍 " + r.name + (if (i.isNotBlank()) " · $i" else ""), url, "📍 " + r.name, r.id, i) }
            }
        // Live-Fortschritt (x/y) – springt weiter, sobald eine Quelle fertig ist
        val zaehler = java.util.concurrent.atomic.AtomicInteger(0)
        val fehlgeschlagen = java.util.Collections.synchronizedList(mutableListOf<String>())
        FeedStand.gesamt = aufgaben.size
        FeedStand.fertig = 0
        FeedStand.fehler = emptyList()
        FeedStand.laeuft = true
        // Alle gleichzeitig (höchstens 6) und mit kurzer Wartezeit: eine langsame Seite hält die anderen nicht auf
        val gleichzeitig = kotlinx.coroutines.sync.Semaphore(6)
        val ergebnisse = try {
            kotlinx.coroutines.coroutineScope {
                aufgaben.map { q ->
                    async {
                        gleichzeitig.withPermit {
                            try {
                                val (_, inhalt) = Net.get(q.url, "E460", geduldig = false)
                                val roh = if (istSitemap(inhalt)) parseSitemap(inhalt, q.quelle) else parse(inhalt, q.quelle).second
                                if (q.region.isEmpty()) roh else roh.map { it.copy(region = q.region, interesse = q.interesse) }
                            } catch (e: Exception) {
                                DevLog.log("E460", "Feed „${q.name}“ nicht lesbar: ${e.message}")
                                fehlgeschlagen += q.name
                                emptyList()
                            } finally {
                                FeedStand.fertig = zaehler.incrementAndGet()
                            }
                        }
                    }
                }.awaitAll()
            }
        } finally {
            FeedStand.fehler = fehlgeschlagen.toList()
            FeedStand.laeuft = false
        }
        for (artikel in ergebnisse) for (a in artikel) if (db.feedEinfuegen(a)) neu += a
        FeedStand.neu = neu.count { !(it.bezahl && Einst.ohneBezahl) }
        FeedStand.ende = System.currentTimeMillis()
        db.feedAlteLoeschen(System.currentTimeMillis() - Einst.loeschTage * 86_400_000L)
        Einst.letzteAktualisierung = System.currentTimeMillis()
        Live.rev++
        Bezahl.aufraeumen(ctx)
        Bezahl.imHintergrund(ctx)
        // Themen im Hintergrund einordnen (Rubrik → Adresse → KI), Widget auffrischen
        Themen.imHintergrund(ctx)
        SnipWidget.auffrischen(ctx)
        neu
    }

    /** Liest eine News-Sitemap wie einen Feed (Titel, Datum, Bild). */
    fun parseSitemap(xml: String, quelle: String): List<FeedArtikel> {
        val jetzt = System.currentTimeMillis()
        val out = mutableListOf<FeedArtikel>()
        fun feld(block: String, name: String): String? =
            Regex("<$name[^>]*>\\s*(?:<!\\[CDATA\\[)?(.*?)(?:]]>)?\\s*</$name>", setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL))
                .find(block)?.groupValues?.get(1)?.trim()
        Regex("<url>(.*?)</url>", setOf(RegexOption.IGNORE_CASE, RegexOption.DOT_MATCHES_ALL)).findAll(xml).take(120).forEachIndexed { i, m ->
            val b = m.groupValues[1]
            val loc = feld(b, "loc") ?: return@forEachIndexed
            val titel = feld(b, "news:title") ?: feld(b, "image:title") ?: return@forEachIndexed
            val datum = feld(b, "news:publication_date") ?: feld(b, "lastmod") ?: ""
            val bild = feld(b, "image:loc") ?: ""
            out += FeedArtikel(
                link = loc, titel = ArtikelLeser.ohneHtml(titel), quelle = quelle, beschreibung = "",
                ts = datum(datum, jetzt - i * 60_000L), bild = if (bild.startsWith("http")) bild else "",
                video = istVideo(loc, ""),
                thema = Themen.ausQuelle(feld(b, "news:keywords") ?: "", loc),
                bezahl = Bezahl.beimEinlesen(titel, loc, feld(b, "news:keywords") ?: "")
            )
        }
        return out
    }

    private val VIDEO = Regex("/video|/videos/|[-_]video[-_./]|/mediathek|/multimedia/video|_20_uhr|tagesthemen/|/sendung|/podcast", RegexOption.IGNORE_CASE)

    fun istVideo(link: String, typ: String): Boolean = typ.contains("video", ignoreCase = true) || VIDEO.containsMatchIn(link)

    private val EIL = Regex("eilmeldung|\\beil\\s*[:+]|\\+\\+\\+|breaking", RegexOption.IGNORE_CASE)

    fun istEil(a: FeedArtikel): Boolean =
        !a.gelesen && EIL.containsMatchIn(a.titel) && System.currentTimeMillis() - a.ts < 6 * 3_600_000L

    fun woerter(s: String) = s.split(',').map { it.trim() }.filter { it.isNotEmpty() }

    fun passt(a: FeedArtikel): Boolean {
        val t = a.titel + " " + a.beschreibung
        val nur = woerter(Einst.filterNur)
        val ohne = woerter(Einst.filterOhne)
        if (nur.isNotEmpty() && nur.none { t.contains(it, ignoreCase = true) }) return false
        if (ohne.any { t.contains(it, ignoreCase = true) }) return false
        return true
    }

    fun istAlarm(a: FeedArtikel): Boolean {
        val t = a.titel + " " + a.beschreibung
        return woerter(Einst.alarmWoerter).any { t.contains(it, ignoreCase = true) }
    }

    /** Grobe Hauptdomain, z. B. "rss.focus.de" -> "focus.de". */
    fun domain(url: String): String = ArtikelLeser.host(url).split('.').takeLast(2).joinToString(".")

    /** Domains der direkt abonnierten Quellen (ohne Google News). */
    fun abonniert(ctx: Context): Set<String> =
        Db.get(ctx).quellen().filter { !it.url.contains("news.google.") }.map { domain(it.url) }.toSet()

    /**
     * Faires Mischen: Jede Quelle hat ihre eigene Warteschlange (neueste zuerst).
     * Gewählt wird jeweils der neueste Artikel – aber Quellen, die gerade schon dran waren,
     * bekommen einen Zeitabzug. So kommen „Vielschreiber“ nicht als Block, und keine Quelle
     * erscheint mehr als 2× direkt hintereinander, solange es andere gibt.
     */
    fun mischen(liste: List<FeedArtikel>): List<FeedArtikel> {
        if (liste.size < 3) return liste.sortedByDescending { it.ts }
        val schlangen = liste.groupBy { it.anzeige }
            .mapValues { (_, l) -> ArrayDeque(l.sortedByDescending { it.ts }) }
            .toMutableMap()
        val out = ArrayList<FeedArtikel>(liste.size)
        val strafe = 50 * 60_000L // 50 Minuten Abzug je kürzlichem Auftritt
        while (schlangen.isNotEmpty()) {
            val zuletzt = out.takeLast(6).map { it.anzeige }
            val gesperrt = if (out.size >= 2 && out[out.size - 1].anzeige == out[out.size - 2].anzeige) out.last().anzeige else null
            val kandidaten = schlangen.filter { it.key != gesperrt }.ifEmpty { schlangen }
            val wahl = kandidaten.maxByOrNull { (q, s) -> s.first().ts - strafe * zuletzt.count { it == q } }!!.key
            val s = schlangen.getValue(wahl)
            out += s.removeFirst()
            if (s.isEmpty()) schlangen.remove(wahl)
        }
        return out
    }

    /** Vielschreiber begrenzen: je Quelle und Kalendertag nur die neuesten N Artikel (Eilmeldungen bleiben immer). */
    fun begrenzen(liste: List<FeedArtikel>): List<FeedArtikel> {
        val max = Einst.vielschreiber
        if (max <= 0) return liste
        val tagFormat = SimpleDateFormat("yyyyMMdd", Locale.GERMANY)
        val behalten = liste.groupBy { it.anzeige + "|" + tagFormat.format(java.util.Date(it.ts)) }
            .values.flatMap { gruppe -> gruppe.sortedByDescending { it.ts }.take(max) }.toSet()
        return liste.filter { it in behalten || istEil(it) }
    }

    fun favoriten(ctx: Context): Set<String> = Db.get(ctx).quellen().filter { it.fav }.map { it.name }.toSet()

    /** Reihenfolge: Eilmeldungen → neue Favoriten-Artikel (24 h) → Rest, jeweils gemischt. */
    fun liste(ctx: Context, wahl: String = Einst.feedWahl): List<FeedArtikel> {
        val abo = abonniert(ctx)
        val fav = favoriten(ctx)
        val region = if (wahl.isNotEmpty()) Regionen.get(wahl) else null
        val db = Db.get(ctx)
        val roh = if (region == null) {
            db.feed(region = "")
        } else {
            // Regional: eigene Google-Suchen + Artikel aus deinen Quellen, in denen die Region vorkommt
            val eigene = db.feed(region = "").filter { (it.titel + " " + it.beschreibung).contains(region.name, ignoreCase = true) }
            (db.feed(region = region.id) + eigene).distinctBy { it.link }
                .map { it.copy(interesse = Regionen.interesseIn(region, it)) }
                .filter { !region.nurInteressen || it.interesse.isNotBlank() }
        }
        val alle = roh.filter { a ->
            (region != null || passt(a)) && (!Einst.nurUngelesen || !a.gelesen) &&
                !(region == null && a.istGoogle && a.herkunftUrl.isNotBlank() && domain(a.herkunftUrl) in abo)
        }.let { gleichesZiel(buendeln(ohneGoogleDoppel(begrenzen(it)))) }
        val tag = System.currentTimeMillis() - 86_400_000L
        val eil = alle.filter { istEil(it) }.sortedByDescending { it.ts }
        val favNeu = alle.filter { it !in eil && it.quelle in fav && !it.gelesen && it.ts > tag }
        val rest = alle.filter { it !in eil && it !in favNeu }
        return eil + mischen(favNeu) + mischen(rest)
    }

    private val FUELL = setOf(
        "dass", "nach", "nicht", "eine", "einen", "einem", "einer", "über", "ueber", "sich", "sind", "wird", "werden", "wurde",
        "auch", "noch", "mehr", "jetzt", "heute", "gegen", "unter", "dieser", "diese", "dieses", "beim", "aber", "oder", "wenn",
        "weil", "schon", "will", "soll", "kann", "muss", "haben", "hatte", "zwei", "drei", "ganz", "neue", "neuer", "neues",
        "live", "ticker", "news", "video", "fotos", "bilder"
    )

    private fun stamm(titel: String): Set<String> =
        titel.lowercase().split(Regex("[^\\p{L}\\p{N}]+"))
            .filter { it.length >= 4 && it !in FUELL }
            .map { it.take(6) }
            .toSet()

    private fun hostVon(a: FeedArtikel): String {
        val u = if (a.istGoogle) a.original.ifBlank { a.herkunftUrl } else a.link
        return try {
            (android.net.Uri.parse(if (u.startsWith("http")) u else "https://$u").host ?: "").removePrefix("www.").lowercase()
        } catch (_: Exception) {
            ""
        }
    }

    private fun titelKey(t: String): String = t.lowercase().replace(Regex("[^\\p{L}\\p{N}]+"), " ").trim().take(80)

    /** Derselbe Artikel über Google News und direkt von der Seite (z. B. nach „Mit Bild holen“) → nur die direkte Version. */
    private fun ohneGoogleDoppel(liste: List<FeedArtikel>): List<FeedArtikel> {
        val direkt = liste.asSequence().filter { !it.istGoogle }.map { titelKey(it.titel) + "|" + hostVon(it) }.toHashSet()
        if (direkt.isEmpty()) return liste
        return liste.filter { a -> !a.istGoogle || (titelKey(a.titel) + "|" + hostVon(a)) !in direkt }
    }

    /**
     * Zwei Karten, die auf dieselbe Seite bzw. dasselbe Video führen (z. B. zwei Google-Links auf eine WDR-Seite),
     * werden zu einer Karte – die zweite steht unter „📰 N Quellen“.
     */
    private fun gleichesZiel(liste: List<FeedArtikel>): List<FeedArtikel> {
        fun ziel(a: FeedArtikel): String? {
            val seite = a.original.ifBlank { GoogleAufloeser.original(a.link) ?: "" }.ifBlank { a.link }
            VideoQuellen.von(seite)?.let { return "v:$it" }
            if (seite != a.link) VideoQuellen.von(a.link)?.let { return "v:$it" }
            return if (a.original.isNotBlank() || GoogleAufloeser.original(a.link) != null) "s:" + seite.substringBefore('#').trimEnd('/') else null
        }
        val erster = HashMap<String, Int>()
        val out = ArrayList<FeedArtikel>(liste.size)
        for (a in liste) {
            val z = try {
                ziel(a)
            } catch (_: Exception) {
                null
            }
            val i = z?.let { erster[it] }
            if (i == null) {
                if (z != null) erster[z] = out.size
                out += a
            } else {
                val h = out[i]
                out[i] = h.copy(weitere = h.weitere + a + a.weitere)
            }
        }
        return out
    }

    /** Gleiche Meldung aus mehreren Quellen (ähnlicher Titel, höchstens 36 Stunden auseinander) zu einer Karte bündeln. */
    private fun buendeln(liste: List<FeedArtikel>): List<FeedArtikel> {
        val w = liste.map { stamm(it.titel) }
        val genutzt = BooleanArray(liste.size)
        val out = ArrayList<FeedArtikel>(liste.size)
        for (i in liste.indices) {
            if (genutzt[i]) continue
            genutzt[i] = true
            val gruppe = mutableListOf(liste[i])
            if (w[i].size >= 3) {
                for (j in i + 1 until liste.size) {
                    if (genutzt[j] || w[j].size < 3) continue
                    val b = liste[j]
                    if (kotlin.math.abs(b.ts - liste[i].ts) > 36 * 3_600_000L) continue
                    if (gruppe.any { it.anzeige == b.anzeige }) continue
                    val schnitt = w[i].count { it in w[j] }
                    val jaccard = schnitt.toDouble() / (w[i].size + w[j].size - schnitt)
                    if ((schnitt >= 3 && jaccard >= 0.4) || (schnitt >= 2 && jaccard >= 0.6)) {
                        genutzt[j] = true
                        gruppe += b
                    }
                }
            }
            if (gruppe.size == 1) {
                out += liste[i]
            } else {
                // Karte zeigt am liebsten einen eigenen Feed mit Bild
                val haupt = gruppe.firstOrNull { !it.istGoogle && it.bild.startsWith("http") } ?: gruppe.firstOrNull { !it.istGoogle } ?: gruppe[0]
                out += haupt.copy(weitere = gruppe.filter { it !== haupt })
            }
        }
        return out
    }

    /** Gibt (Kanal-Titel, Artikel) zurück. */
    fun parse(xml: String, quelle: String): Pair<String?, List<FeedArtikel>> {
        val p = Xml.newPullParser()
        try {
            p.setFeature("http://xmlpull.org/v1/doc/features.html#relaxed", true)
        } catch (_: Exception) {
        }
        p.setInput(StringReader(xml.trimStart('﻿', ' ', '\n', '\r', '\t')))
        val out = mutableListOf<FeedArtikel>()
        var kanal: String? = null
        var imEintrag = false
        var tag = ""
        var titel = StringBuilder()
        var link = StringBuilder()
        var besch = StringBuilder()
        var datum = StringBuilder()
        var bild = ""
        var roh = StringBuilder()
        var herkunft = StringBuilder()
        var herkunftUrl = ""
        var istVideoEintrag = false
        var kat = StringBuilder()
        val jetzt = System.currentTimeMillis()
        var ereignis = p.eventType
        while (ereignis != XmlPullParser.END_DOCUMENT) {
            when (ereignis) {
                XmlPullParser.START_TAG -> {
                    tag = p.name.lowercase()
                    if (tag == "item" || tag == "entry") {
                        imEintrag = true
                        titel = StringBuilder(); link = StringBuilder(); besch = StringBuilder(); datum = StringBuilder()
                        bild = ""
                        roh = StringBuilder()
                        herkunft = StringBuilder()
                        herkunftUrl = ""
                        istVideoEintrag = false
                        kat = StringBuilder()
                    } else if (imEintrag && tag == "category") {
                        p.getAttributeValue(null, "term")?.let { kat.append(it).append(' ') }
                    } else if (imEintrag && tag == "source") {
                        herkunftUrl = p.getAttributeValue(null, "url") ?: ""
                    } else if (imEintrag && (tag == "enclosure" || tag == "media:content" || tag == "media:thumbnail")) {
                        val u = p.getAttributeValue(null, "url")
                        val typ = (p.getAttributeValue(null, "type") ?: "") + (p.getAttributeValue(null, "medium") ?: "")
                        if (typ.contains("video", ignoreCase = true)) istVideoEintrag = true
                        val istBild = tag == "media:thumbnail" || typ.contains("image") ||
                            (typ.isEmpty() && u != null && Regex("\\.(jpe?g|png|webp)", RegexOption.IGNORE_CASE).containsMatchIn(u))
                        if (u != null && istBild && (bild.isEmpty() || tag == "media:content")) bild = u
                    } else if (imEintrag && tag == "itunes:image") {
                        val u = p.getAttributeValue(null, "href")
                        if (u != null && bild.isEmpty()) bild = u
                    } else if (imEintrag && tag == "link") {
                        val href = p.getAttributeValue(null, "href")
                        val rel = p.getAttributeValue(null, "rel")
                        if (href != null && link.isEmpty() && (rel == null || rel == "alternate")) link.append(href)
                    }
                }
                XmlPullParser.TEXT -> {
                    val t = p.text ?: ""
                    if (imEintrag) {
                        when (tag) {
                            "title" -> titel.append(t)
                            "link" -> if (t.isNotBlank()) link.append(t.trim())
                            "description", "summary", "content" -> {
                                if (besch.length < 2000) besch.append(t)
                                if (roh.length < 20_000) roh.append(t)
                            }
                            "content:encoded" -> if (roh.length < 20_000) roh.append(t)
                            "source" -> herkunft.append(t)
                            "category", "dc:subject" -> if (kat.length < 300) kat.append(t).append(' ')
                            "pubdate", "published", "updated", "dc:date" -> datum.append(t)
                        }
                    } else if (tag == "title" && kanal == null && t.isNotBlank()) {
                        kanal = t.trim()
                    }
                }
                XmlPullParser.END_TAG -> {
                    val name = p.name.lowercase()
                    if ((name == "item" || name == "entry") && imEintrag) {
                        imEintrag = false
                        val l = link.toString().trim()
                        val hk = herkunft.toString().trim()
                        var ti = ArtikelLeser.ohneHtml(titel.toString())
                        if (hk.isNotEmpty() && ti.endsWith(" - $hk")) ti = ti.removeSuffix(" - $hk").trim()
                        if (bild.isEmpty()) {
                            val html = ArtikelLeser.entkodieren(ArtikelLeser.entkodieren(roh.toString()))
                            bild = Regex("<img[^>]+src=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE)
                                .find(html)?.groupValues?.get(1)?.replace("&amp;", "&") ?: ""
                        }
                        val zeit = datum(datum.toString().trim(), jetzt - out.size * 60_000L)
                        // Zu kurze Titel (z. B. nur „tagesschau“) mit Uhrzeit ergänzen
                        if (ti.isNotEmpty() && (ti.equals(kanal ?: "", ignoreCase = true) || ti.equals(quelle, ignoreCase = true) ||
                                (ti.length <= 14 && !ti.contains(' ')))
                        ) {
                            ti = "$ti – Sendung " + SimpleDateFormat("HH:mm 'Uhr'", Locale.GERMANY).format(java.util.Date(zeit))
                        }
                        if (l.isNotEmpty() && ti.isNotEmpty()) {
                            out += FeedArtikel(
                                link = l, titel = ti, quelle = quelle,
                                beschreibung = ArtikelLeser.ohneHtml(besch.toString()).take(300),
                                ts = zeit,
                                bild = if (bild.startsWith("http")) bild else "",
                                herkunft = hk,
                                herkunftUrl = herkunftUrl,
                                video = istVideoEintrag || istVideo(l, ""),
                                thema = Themen.ausQuelle(ArtikelLeser.ohneHtml(kat.toString()), l, "$quelle $herkunftUrl $herkunft"),
                                bezahl = Bezahl.beimEinlesen(ti, l, ArtikelLeser.ohneHtml(kat.toString()))
                            )
                        }
                    }
                    tag = ""
                }
            }
            ereignis = p.next()
        }
        return kanal to out
    }

    private val sperre = kotlinx.coroutines.sync.Semaphore(3)

    /** Lädt das Vorschaubild eines Artikels nach (nur der Seitenkopf wird geladen). */
    suspend fun ogBild(link: String): String? {
        val host = ArtikelLeser.host(link).removePrefix("www.")
        if (host.contains("news.google.")) return null
        var leer = false
        if (host !in Net.gesperrt) {
            val r = sperre.withPermit {
                withContext(Dispatchers.IO) {
                    Net.kopf(link)?.let {
                        // Seitenkopf verrät Bezahlartikel („isAccessibleForFree: false“)
                        if (Bezahl.imSeitenkopf(it)) Bezahl.gefunden(link, ausblenden = true)
                        if (Bezahl.istVideoSeite(it)) Db.get(App.ctx).setVideo(link)
                        ArtikelLeser.ogBild(it, link)
                            // Kein Titelbild: erstes passendes Foto aus dem Artikeltext (etwas mehr von der Seite lesen)
                            ?: Net.kopf(link, 400_000)?.let { lang -> ArtikelLeser.fotos(lang, link, 1).firstOrNull()?.url }
                            ?: ""
                    }
                }
            }
            if (!r.isNullOrEmpty()) return r
            leer = r != null
            if (!leer && host !in Net.gesperrt) return null
        }
        // Seite sperrt den Abruf oder liefert eine Schutzseite: über den unsichtbaren Browser
        if (Einst.googleNurWlan && !imWlan(App.ctx)) return null
        return BildErsatz.og(link, host)
    }

    private val FORMATE = listOf(
        "EEE, dd MMM yyyy HH:mm:ss Z", "EEE, dd MMM yyyy HH:mm:ss zzz", "EEE, d MMM yyyy HH:mm:ss Z", "EEE, d MMM yyyy HH:mm:ss zzz",
        "EEE, dd MMM yyyy HH:mm Z", "dd MMM yyyy HH:mm:ss Z", "EEE, dd MMM yy HH:mm:ss Z", "yyyy-MM-dd HH:mm:ss Z",
        "yyyy-MM-dd'T'HH:mm:ssZ", "yyyy-MM-dd HH:mm:ss", "yyyy-MM-dd'T'HH:mm:ss", "yyyy-MM-dd"
    )

    /** Liest ein Datum in vielen Formaten. Gelingt es nicht, wird [ersatz] verwendet (erhält die Reihenfolge). */
    private fun datum(roh: String, ersatz: Long): Long {
        val s = roh.trim().replace(Regex("\\s+"), " ")
        val jetzt = System.currentTimeMillis()
        if (s.isEmpty()) return ersatz
        try {
            return minOf(java.time.OffsetDateTime.parse(s).toInstant().toEpochMilli(), jetzt)
        } catch (_: Exception) {
        }
        try {
            return minOf(java.time.Instant.parse(s).toEpochMilli(), jetzt)
        } catch (_: Exception) {
        }
        try {
            return minOf(java.time.ZonedDateTime.parse(s, java.time.format.DateTimeFormatter.RFC_1123_DATE_TIME).toInstant().toEpochMilli(), jetzt)
        } catch (_: Exception) {
        }
        for (f in FORMATE) {
            try {
                val d = SimpleDateFormat(f, Locale.US).parse(s)
                if (d != null) return minOf(d.time, jetzt)
            } catch (_: Exception) {
            }
        }
        // deutsche Wochentage/Monate
        for (f in FORMATE.take(4)) {
            try {
                val d = SimpleDateFormat(f, Locale.GERMAN).parse(s)
                if (d != null) return minOf(d.time, jetzt)
            } catch (_: Exception) {
            }
        }
        return ersatz
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Fotos.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Fotos.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInVertically
import androidx.compose.animation.slideOutVertically
import androidx.compose.animation.togetherWith
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.rememberTransformableState
import androidx.compose.foundation.gestures.transformable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.FilledTonalButton
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import coil.compose.AsyncImage
import coil.request.ImageRequest

/** Darf der Artikel seine Fotos laden? (Einstellung „Artikelfotos“: immer · nur WLAN · aus) */
fun artikelFotosErlaubt(ctx: Context): Boolean = when (Einst.artikelFotos) {
    "aus" -> false
    "wlan" -> imWlan(ctx)
    else -> true
}

/** Titelbild + Fotos aus dem Text, ohne Doppelte. */
fun alleFotos(titelbild: String, fotos: List<Foto>): List<Foto> {
    val liste = mutableListOf<Foto>()
    if (titelbild.startsWith("http") || titelbild.startsWith("file:")) liste += Foto(titelbild)
    fun stamm(u: String) = u.substringBefore('?').substringAfterLast('/').replace(Regex("[-_]?\\d{2,4}x\\d{2,4}"), "").lowercase()
    fotos.forEach { f -> if (liste.none { stamm(it.url) == stamm(f.url) }) liste += f }
    return liste
}

/**
 * Fotos im Artikel: großes Bild oben, darunter Kacheln für den schnellen Überblick.
 * Kachel antippen → wird weich zum großen Bild. Lupe → Vollbild-Galerie.
 * Gibt es nur ein Foto (oder sind Fotos gerade nicht erlaubt), sieht es aus wie bisher.
 */
@Composable
fun ArtikelFotos(
    a: ArtikelText,
    hoehe: Dp,
    modifier: Modifier = Modifier,
    ecken: Dp = 0.dp,
    /** Eigene Fotos (Scans): immer zeigen, auch ein einzelnes in der Galerie öffnen. */
    lokal: Boolean = false
) {
    val ctx = LocalContext.current
    var erlaubt by remember(a.url) { mutableStateOf(lokal || artikelFotosErlaubt(ctx)) }
    val alle = remember(a.url, a.bild, a.fotos) { alleFotos(a.bild, a.fotos) }
    val fotos = if (erlaubt) alle else alle.take(1)
    var gewaehlt by remember(a.url) { mutableIntStateOf(0) }
    var galerie by remember { mutableStateOf(false) }

    if (fotos.isEmpty() || (fotos.size == 1 && !lokal)) {
        ArtikelBild(a.bild, a.url, a.titel, a.quelle, hoehe = hoehe, nachladen = false, modifier = modifier, ecken = ecken)
        if (!erlaubt && alle.size > 1) {
            FilledTonalButton(
                onClick = { erlaubt = true },
                modifier = Modifier.padding(top = 6.dp)
            ) { Text("📷 Fotos laden (${alle.size})") }
        }
        return
    }
    val sicher = gewaehlt.coerceIn(0, fotos.lastIndex)
    Column(modifier, verticalArrangement = Arrangement.spacedBy(6.dp)) {
        // Großes Bild – wechselt weich
        Box(
            Modifier
                .fillMaxWidth()
                .height(hoehe)
                .clip(RoundedCornerShape(ecken))
                .clickable { galerie = true }
        ) {
            Themenkarte(a.titel, a.quelle, Modifier.fillMaxSize())
            AnimatedContent(
                targetState = sicher,
                transitionSpec = { fadeIn(tween(300)) togetherWith fadeOut(tween(300)) },
                label = "titelfoto"
            ) { i ->
                AsyncImage(
                    model = ImageRequest.Builder(ctx).data(fotos[i].url).crossfade(true).build(),
                    contentDescription = fotos[i].text.ifBlank { a.titel },
                    contentScale = ContentScale.Crop,
                    modifier = Modifier.fillMaxSize()
                )
            }
            // Bildunterschrift dezent unten auf einem Verlauf
            val text = fotos[sicher].text
            if (text.isNotBlank()) {
                Text(
                    text,
                    color = Color.White,
                    style = MaterialTheme.typography.labelMedium,
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis,
                    modifier = Modifier
                        .align(Alignment.BottomStart)
                        .fillMaxWidth()
                        .background(Brush.verticalGradient(listOf(Color.Transparent, Color.Black.copy(alpha = 0.65f))))
                        .padding(start = 14.dp, end = 14.dp, top = 22.dp, bottom = 10.dp)
                )
            }
            if (fotos.size > 1) Text(
                "📷 ${sicher + 1}/${fotos.size}",
                color = Color.White,
                style = MaterialTheme.typography.labelMedium,
                modifier = Modifier
                    .align(Alignment.TopStart)
                    .padding(10.dp)
                    .background(Color.Black.copy(alpha = 0.45f), RoundedCornerShape(50))
                    .padding(horizontal = 10.dp, vertical = 4.dp)
            )
            IconButton(
                onClick = { galerie = true },
                modifier = Modifier
                    .align(Alignment.TopEnd)
                    .padding(6.dp)
                    .size(36.dp)
                    .background(Color.Black.copy(alpha = 0.45f), CircleShape)
            ) {
                Icon(Icons.Default.Search, contentDescription = "Galerie im Vollbild", tint = Color.White)
            }
        }
        // Kacheln: bis zu 4, die letzte zeigt „+N“
        val sichtbar = 4
        if (fotos.size > 1) Row(
            horizontalArrangement = Arrangement.spacedBy(6.dp),
            modifier = Modifier.fillMaxWidth().padding(horizontal = if (ecken == 0.dp) 6.dp else 0.dp)
        ) {
            val kacheln = fotos.indices.take(sichtbar)
            kacheln.forEach { i ->
                val aktiv = i == sicher
                val deckkraft by animateFloatAsState(if (aktiv) 1f else 0.72f, tween(250), label = "kachel")
                val mehr = fotos.size - sichtbar
                Box(
                    Modifier
                        .weight(1f)
                        .height(64.dp)
                        .shadow(if (aktiv) 4.dp else 1.dp, RoundedCornerShape(12.dp))
                        .clip(RoundedCornerShape(12.dp))
                        .then(
                            if (aktiv) Modifier.border(2.dp, MaterialTheme.colorScheme.primary, RoundedCornerShape(12.dp))
                            else Modifier
                        )
                        .clickable {
                            if (i == kacheln.last() && mehr > 0 && aktiv) galerie = true else gewaehlt = i
                        }
                ) {
                    AsyncImage(
                        model = ImageRequest.Builder(ctx).data(fotos[i].url).size(320).crossfade(true).build(),
                        contentDescription = null,
                        contentScale = ContentScale.Crop,
                        modifier = Modifier.fillMaxSize().graphicsLayer { alpha = deckkraft }
                    )
                    if (i == kacheln.last() && mehr > 0) {
                        Box(
                            Modifier
                                .fillMaxSize()
                                .background(Color.Black.copy(alpha = 0.5f))
                                .clickable { galerie = true },
                            contentAlignment = Alignment.Center
                        ) {
                            Text("+$mehr", color = Color.White, fontWeight = FontWeight.Bold, fontSize = 18.sp)
                        }
                    }
                }
            }
        }
    }
    if (galerie) FotoGalerie(fotos, sicher, a.titel, onWahl = { gewaehlt = it }) { galerie = false }
}

/**
 * Vollbild-Galerie: oben das Foto groß und zoombar, unten die Bilderleiste zum Wischen.
 * Doppeltippen aufs große Foto → ganz allein im Vollbild (ebenfalls zoombar), nochmal doppeltippen → zurück.
 */
@Composable
fun FotoGalerie(
    fotos: List<Foto>,
    start: Int,
    titel: String,
    onWahl: (Int) -> Unit = {},
    onClose: () -> Unit
) {
    val ctx = LocalContext.current
    var index by remember { mutableIntStateOf(start.coerceIn(0, (fotos.size - 1).coerceAtLeast(0))) }
    var allein by remember { mutableStateOf(false) }
    val leiste = rememberLazyListState()
    LaunchedEffect(index) {
        onWahl(index)
        leiste.animateScrollToItem((index - 1).coerceAtLeast(0))
    }
    Dialog(
        onDismissRequest = { if (allein) allein = false else onClose() },
        properties = DialogProperties(usePlatformDefaultWidth = false, decorFitsSystemWindows = false)
    ) {
        Box(Modifier.fillMaxSize().background(Color(0xFF0E0E12))) {
            Column(Modifier.fillMaxSize()) {
                // Kopf: Titel, Zähler, Schließen
                AnimatedVisibility(
                    visible = !allein,
                    enter = fadeIn(tween(250)) + slideInVertically(tween(250)) { -it / 2 },
                    exit = fadeOut(tween(200)) + slideOutVertically(tween(200)) { -it / 2 }
                ) {
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        modifier = Modifier
                            .fillMaxWidth()
                            .statusBarsPadding()
                            .padding(start = 16.dp, end = 4.dp, top = 6.dp)
                    ) {
                        Column(Modifier.weight(1f)) {
                            Text(titel, color = Color.White, maxLines = 1, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.titleSmall)
                            Text("${index + 1} von ${fotos.size}", color = Color.White.copy(alpha = 0.7f), style = MaterialTheme.typography.labelMedium)
                        }
                        IconButton(onClick = onClose) { Icon(Icons.Default.Close, contentDescription = "Schließen", tint = Color.White) }
                    }
                }
                // Großes Foto, zoombar
                Box(Modifier.weight(1f).fillMaxWidth()) {
                    AnimatedContent(
                        targetState = index,
                        transitionSpec = { fadeIn(tween(250)) togetherWith fadeOut(tween(200)) },
                        label = "galerie"
                    ) { i ->
                        ZoomFoto(fotos[i].url, fotos[i].text.ifBlank { titel }) { allein = !allein }
                    }
                }
                // Bildunterschrift + Leiste
                AnimatedVisibility(
                    visible = !allein,
                    enter = fadeIn(tween(250)) + slideInVertically(tween(250)) { it / 2 },
                    exit = fadeOut(tween(200)) + slideOutVertically(tween(200)) { it / 2 }
                ) {
                    Column(Modifier.fillMaxWidth().navigationBarsPadding().padding(bottom = 10.dp)) {
                        val text = fotos.getOrNull(index)?.text ?: ""
                        if (text.isNotBlank()) {
                            Text(
                                text,
                                color = Color.White.copy(alpha = 0.85f),
                                style = MaterialTheme.typography.bodySmall,
                                maxLines = 3,
                                overflow = TextOverflow.Ellipsis,
                                modifier = Modifier.padding(horizontal = 16.dp, vertical = 8.dp)
                            )
                        }
                        LazyRow(
                            state = leiste,
                            horizontalArrangement = Arrangement.spacedBy(8.dp),
                            contentPadding = PaddingValues(horizontal = 16.dp)
                        ) {
                            itemsIndexed(fotos) { i, f ->
                                val aktiv = i == index
                                val groesse by animateFloatAsState(if (aktiv) 1f else 0.88f, tween(200), label = "leiste")
                                Box(
                                    Modifier
                                        .size(width = 76.dp, height = 76.dp)
                                        .graphicsLayer { scaleX = groesse; scaleY = groesse; alpha = if (aktiv) 1f else 0.6f }
                                        .clip(RoundedCornerShape(14.dp))
                                        .then(if (aktiv) Modifier.border(2.dp, MaterialTheme.colorScheme.primary, RoundedCornerShape(14.dp)) else Modifier)
                                        .clickable { index = i }
                                ) {
                                    AsyncImage(
                                        model = ImageRequest.Builder(ctx).data(f.url).size(300).crossfade(true).build(),
                                        contentDescription = null,
                                        contentScale = ContentScale.Crop,
                                        modifier = Modifier.fillMaxSize()
                                    )
                                }
                            }
                        }
                    }
                }
            }
            if (allein) {
                Text(
                    "Doppeltippen = zurück",
                    color = Color.White.copy(alpha = 0.5f),
                    style = MaterialTheme.typography.labelSmall,
                    modifier = Modifier.align(Alignment.BottomCenter).navigationBarsPadding().padding(bottom = 12.dp)
                )
            }
        }
    }
}

/** Ein Foto mit Zwei-Finger-Zoom und Verschieben; Doppeltippen meldet [onDoppel]. */
@Composable
fun ZoomFoto(url: String, beschreibung: String, onDoppel: () -> Unit) {
    val ctx = LocalContext.current
    var zoom by remember(url) { mutableFloatStateOf(1f) }
    var versatz by remember(url) { mutableStateOf(Offset.Zero) }
    val zustand = rememberTransformableState { z, pan, _ ->
        zoom = (zoom * z).coerceIn(1f, 6f)
        versatz = if (zoom == 1f) Offset.Zero else versatz + pan
    }
    AsyncImage(
        model = ImageRequest.Builder(ctx).data(url).crossfade(true).build(),
        contentDescription = beschreibung,
        contentScale = ContentScale.Fit,
        modifier = Modifier
            .fillMaxSize()
            .pointerInput(url) {
                detectTapGestures(onDoubleTap = {
                    zoom = 1f
                    versatz = Offset.Zero
                    onDoppel()
                })
            }
            .transformable(zustand)
            .graphicsLayer(scaleX = zoom, scaleY = zoom, translationX = versatz.x, translationY = versatz.y)
    )
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Gelesen.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Gelesen.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.setValue

/**
 * Merkt sich pro Chat, bis zu welcher Nachricht er gesehen wurde.
 * Ungelesen = neuer als diese Marke und nicht von „Ich“.
 */
object Gelesen {
    var rev by mutableIntStateOf(0)

    private fun p(ctx: Context) = ctx.applicationContext.getSharedPreferences("chatgelesen", Context.MODE_PRIVATE)

    fun schluessel(m: Msg) = "${m.app} · ${m.chat}"

    /** Beim ersten Start gilt alles Bisherige als gelesen – sonst wäre nach dem Update alles „neu“. */
    private fun basis(ctx: Context): Long {
        val sp = p(ctx)
        var b = sp.getLong("_basis", 0L)
        if (b == 0L) {
            b = System.currentTimeMillis()
            sp.edit().putLong("_basis", b).apply()
        }
        return b
    }

    fun bis(ctx: Context, key: String): Long {
        rev
        return maxOf(p(ctx).getLong(key, 0L), basis(ctx))
    }

    fun istNeu(ctx: Context, m: Msg): Boolean = m.sender != "Ich" && m.ts > bis(ctx, schluessel(m))

    fun anzahl(ctx: Context, liste: List<Msg>): Int = liste.count { istNeu(ctx, it) }

    /** Chat wurde umbenannt (z. B. „(9 Nachrichten)“ entfernt): Gelesen-Marke übernehmen. */
    fun umbenennen(ctx: Context, alt: String, neu: String) {
        val sp = p(ctx)
        val a = sp.getLong(alt, 0L)
        if (a > sp.getLong(neu, 0L)) sp.edit().putLong(neu, a).remove(alt).apply() else sp.edit().remove(alt).apply()
        rev++
    }

    /** Markiert die Nachrichten (pro Chat bis zur neuesten) als gelesen. */
    fun markiere(ctx: Context, liste: List<Msg>) {
        if (liste.isEmpty()) return
        val sp = p(ctx)
        val e = sp.edit()
        liste.groupBy { schluessel(it) }.forEach { (k, l) ->
            val ts = l.maxOf { it.ts }
            if (ts > sp.getLong(k, 0L)) e.putLong(k, ts)
        }
        e.apply()
        rev++
        SnipWidget.auffrischen(ctx)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/GoogleLinks.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/GoogleLinks.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.graphics.Bitmap
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.util.Base64
import android.webkit.CookieManager
import android.webkit.WebResourceRequest
import android.webkit.WebSettings
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.compose.runtime.mutableStateMapOf
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.channels.Channel
import kotlinx.coroutines.launch
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import kotlinx.coroutines.withTimeoutOrNull
import kotlin.coroutines.resume

/** Ergebnis der Auflösung: echte Adresse und Vorschaubild (beides kann leer sein). */
data class GoogleZiel(val original: String, val bild: String)

/**
 * Löst Google-News-Links im Hintergrund zur echten Zeitungsseite auf – eine nach der anderen,
 * nur für Karten, die gerade sichtbar sind. Danach gibt es ein echtes Vorschaubild und die
 * Zusammenfassung direkt in der App.
 */
object GoogleAufloeser {
    /** Fertige Ergebnisse (Google-Link → Ziel). Karten zeichnen sich damit einzeln neu. */
    val ziele = mutableStateMapOf<String, GoogleZiel>()
    private val inArbeit = java.util.Collections.synchronizedSet(mutableSetOf<String>())
    private val schlange = Channel<String>(Channel.UNLIMITED)
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private var gestartet = false

    fun original(link: String): String? = ziele[link]?.original?.takeIf { it.isNotBlank() }

    /** Karte ist sichtbar: Link in die Warteschlange (doppelte werden ignoriert). */
    fun anstossen(ctx: Context, link: String) {
        if (ziele.containsKey(link) || !inArbeit.add(link)) return
        val app = ctx.applicationContext
        if (!gestartet) {
            gestartet = true
            bereich.launch {
                for (l in schlange) {
                    try {
                        bearbeiten(app, l)
                    } catch (e: Exception) {
                        DevLog.log("E464", "Google-Link nicht auflösbar", e)
                    } finally {
                        inArbeit.remove(l)
                    }
                }
            }
        }
        schlange.trySend(link)
    }

    private suspend fun bearbeiten(ctx: Context, link: String) {
        if (Einst.googleNurWlan && !imWlan(ctx)) return
        val ziel = schnell(link) ?: ueberBrowser(link) ?: return
        if (ziel.contains("google.", ignoreCase = true)) return
        val db = Db.get(ctx)
        db.setOriginal(link, ziel)
        val bild = try {
            Feeds.ogBild(ziel)
        } catch (_: Exception) {
            null
        } ?: ""
        if (bild.isNotBlank()) db.setBild(link, bild)
        withContext(Dispatchers.Main) { ziele[link] = GoogleZiel(ziel, bild) }
    }

    /** Löst einen Google-News-Link sofort auf (für Scans: Online-Funde). */
    suspend fun aufloesen(link: String): String? {
        original(link)?.let { return it }
        return (schnell(link) ?: ueberBrowser(link))?.takeIf { !it.contains("google.", ignoreCase = true) }
    }

    /** Ältere Google-Links enthalten die Adresse direkt (Base64) – dann geht es ohne Browser. */
    private fun schnell(link: String): String? = try {
        val id = Uri.parse(link).pathSegments.lastOrNull() ?: ""
        val roh = String(Base64.decode(id, Base64.URL_SAFE or Base64.NO_PADDING or Base64.NO_WRAP), Charsets.ISO_8859_1)
        Regex("https?://[\\x21-\\x7e]+").find(roh)?.value?.takeIf { !it.contains("google.") }
    } catch (_: Exception) {
        null
    }

    /**
     * Neuere Links leitet nur ein echter Browser weiter. Sobald die Weiterleitung zur Zeitung beginnt,
     * wird abgebrochen – geladen wird die Zeitungsseite dabei nicht.
     */
    private suspend fun ueberBrowser(link: String): String? = withContext(Dispatchers.Main) {
        var wv: WebView? = null
        try {
            withTimeoutOrNull(20_000) {
                suspendCancellableCoroutine<String?> { fort ->
                    val ctx = App.ctx
                    val cm = CookieManager.getInstance()
                    cm.setAcceptCookie(true)
                    // Google-Einwilligung vorab setzen, sonst bleibt der Browser auf der Cookie-Seite hängen
                    cm.setCookie("https://news.google.com", "CONSENT=YES+cb; Domain=.google.com; Path=/")
                    cm.setCookie("https://news.google.com", "SOCS=CAESHAgBEhJnd3NfMjAyMzA4MTAtMF9SQzIaAmRlIAEaBgiA_LyaBg; Domain=.google.com; Path=/")
                    val w = WebView(ctx)
                    wv = w
                    w.settings.javaScriptEnabled = true
                    w.settings.domStorageEnabled = true
                    w.settings.blockNetworkImage = true
                    w.settings.userAgentString = WebSettings.getDefaultUserAgent(ctx).replace("; wv", "")
                    var fertig = false
                    fun ziel(u: String?): Boolean {
                        if (fertig || u == null || !u.startsWith("http")) return false
                        val host = Uri.parse(u).host ?: return false
                        if (host.contains("google.") || host.contains("gstatic.") || host.contains("doubleclick.")) return false
                        fertig = true
                        w.stopLoading()
                        fort.resume(u)
                        return true
                    }
                    w.webViewClient = object : WebViewClient() {
                        override fun shouldOverrideUrlLoading(view: WebView?, request: WebResourceRequest?): Boolean =
                            ziel(request?.url?.toString())

                        override fun onPageStarted(view: WebView?, url: String?, favicon: Bitmap?) {
                            ziel(url)
                        }
                    }
                    fort.invokeOnCancellation { fertig = true }
                    Handler(Looper.getMainLooper()).post { w.loadUrl(link) }
                }
            }
        } catch (e: Exception) {
            DevLog.log("E464", "Google-Link: Browser fehlgeschlagen", e)
            null
        } finally {
            wv?.let {
                it.stopLoading()
                it.destroy()
            }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/KiStimme.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/KiStimme.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest

/**
 * KI-Stimme: Text wird über den API-Key in Sprache umgewandelt (Google Gemini oder OpenAI).
 * Fertige Audios werden gespeichert – erneutes Vorlesen kostet nichts.
 */
object KiStimme {
    /** Anbieter mit Sprachausgabe: id → Anzeigename. */
    val ANBIETER = listOf("gemini" to "Google Gemini", "openai" to "OpenAI")

    val GEMINI_STIMMEN = listOf(
        "Kore" to "klar, fest",
        "Charon" to "sachlich, informativ",
        "Sulafat" to "warm",
        "Achird" to "freundlich",
        "Schedar" to "ausgeglichen",
        "Puck" to "fröhlich",
        "Fenrir" to "lebhaft",
        "Aoede" to "leicht, luftig",
        "Leda" to "jugendlich",
        "Orus" to "fest, tief",
        "Gacrux" to "reif, ruhig",
        "Zephyr" to "hell"
    )

    val OPENAI_STIMMEN = listOf(
        "marin" to "natürlich",
        "cedar" to "natürlich, tief",
        "coral" to "warm",
        "nova" to "hell, freundlich",
        "sage" to "ruhig",
        "onyx" to "tief",
        "ash" to "klar",
        "ballad" to "weich",
        "alloy" to "neutral",
        "echo" to "ruhig, männlich",
        "fable" to "erzählend",
        "shimmer" to "hell",
        "verse" to "ausdrucksstark"
    )

    val STILE = listOf(
        "nachrichten" to "Nachrichtensprecher",
        "ruhig" to "Ruhig",
        "freundlich" to "Freundlich",
        "lebendig" to "Lebendig"
    )

    private val GEMINI_MODELLE = listOf("gemini-3.1-flash-tts-preview", "gemini-2.5-flash-preview-tts")
    private const val OPENAI_MODELL = "gpt-4o-mini-tts"

    fun stimmen(anbieter: String): List<Pair<String, String>> = if (anbieter == "openai") OPENAI_STIMMEN else GEMINI_STIMMEN

    /** Ist eine KI-Stimme gewählt und der passende Key vorhanden? */
    fun aktiv(): Boolean {
        val a = Einst.kiStimme
        return a.isNotEmpty() && ANBIETER.any { it.first == a } && Einst.bereit(a)
    }

    fun stimme(): String {
        val liste = stimmen(Einst.kiStimme)
        val gewaehlt = Einst.kiStimmeName
        return if (liste.any { it.first == gewaehlt }) gewaehlt else liste.first().first
    }

    private fun stilAnweisung(): String = when (Einst.kiStimmStil) {
        "ruhig" -> "Sprich ruhig, entspannt und gleichmäßig, mit angenehmen Pausen."
        "freundlich" -> "Sprich freundlich, warm und zugewandt, wie ein guter Bekannter."
        "lebendig" -> "Sprich lebendig, mit Energie und natürlicher Betonung."
        else -> "Sprich wie ein professioneller deutscher Nachrichtensprecher: klar, sachlich, deutlich betont."
    }

    /** Erste Blöcke klein (schneller Start), danach größer (weniger Anfragen). */
    fun bloecke(saetze: List<IntRange>): List<IntRange> {
        val out = mutableListOf<IntRange>()
        var start = 0
        var laenge = 0
        for (i in saetze.indices) {
            laenge += saetze[i].last - saetze[i].first + 2
            val grenze = when {
                out.isEmpty() -> 320
                Einst.kiStimme == "gemini" -> 2200
                else -> 1400
            }
            if (laenge >= grenze || i == saetze.lastIndex) {
                out += start..i
                start = i + 1
                laenge = 0
            }
        }
        return out
    }

    private fun ordner(ctx: Context): File = File(ctx.cacheDir, "stimme").apply { mkdirs() }

    private fun hash(s: String): String =
        MessageDigest.getInstance("SHA-1").digest(s.toByteArray()).joinToString("") { "%02x".format(it) }

    /** Liefert die Audiodatei zum Text – aus dem Speicher oder neu erzeugt (blockiert, nur im Hintergrund aufrufen). */
    fun datei(ctx: Context, text: String): File {
        val anbieter = Einst.kiStimme
        val endung = if (anbieter == "openai") "mp3" else "wav"
        val f = File(ordner(ctx), hash("$anbieter|${stimme()}|${Einst.kiStimmStil}|$text") + "." + endung)
        if (f.exists() && f.length() > 1000) {
            f.setLastModified(System.currentTimeMillis())
            return f
        }
        val daten = if (anbieter == "openai") openai(text) else gemini(text)
        val tmp = File(f.parentFile, f.name + ".tmp")
        tmp.writeBytes(daten)
        tmp.renameTo(f)
        aufraeumen(ctx)
        return f
    }

    /** Hält den Audio-Speicher unter 80 MB (älteste zuerst löschen). */
    fun aufraeumen(ctx: Context) {
        val dateien = ordner(ctx).listFiles()?.sortedBy { it.lastModified() } ?: return
        var summe = dateien.sumOf { it.length() }
        for (d in dateien) {
            if (summe < 80L * 1024 * 1024) break
            summe -= d.length()
            d.delete()
        }
    }

    fun speicherMb(ctx: Context): Double = (ordner(ctx).listFiles()?.sumOf { it.length() } ?: 0L) / 1048576.0

    fun leeren(ctx: Context) {
        ordner(ctx).listFiles()?.forEach { it.delete() }
    }

    // ---------- Anbieter ----------

    private fun openai(text: String): ByteArray {
        val body = JSONObject()
            .put("model", OPENAI_MODELL)
            .put("input", text)
            .put("voice", stimme())
            .put("instructions", stilAnweisung() + " Die Sprache ist Deutsch.")
            .put("response_format", "mp3")
        return senden(
            "https://api.openai.com/v1/audio/speech",
            mapOf("Authorization" to "Bearer ${Einst.key("openai")}"),
            body.toString()
        )
    }

    private fun gemini(text: String): ByteArray {
        var letzter: AiFehler? = null
        for (modell in GEMINI_MODELLE) {
            val body = JSONObject()
                .put(
                    "contents", JSONArray().put(
                        JSONObject().put(
                            "parts", JSONArray().put(
                                JSONObject().put("text", "${stilAnweisung()} Lies den folgenden deutschen Text genau so vor, ohne etwas hinzuzufügen:\n\n$text")
                            )
                        )
                    )
                )
                .put(
                    "generationConfig", JSONObject()
                        .put("responseModalities", JSONArray().put("AUDIO"))
                        .put(
                            "speechConfig", JSONObject().put(
                                "voiceConfig", JSONObject().put("prebuiltVoiceConfig", JSONObject().put("voiceName", stimme()))
                            )
                        )
                )
            try {
                val roh = senden(
                    "https://generativelanguage.googleapis.com/v1beta/models/$modell:generateContent",
                    mapOf("x-goog-api-key" to Einst.key("gemini")),
                    body.toString()
                )
                val j = JSONObject(String(roh))
                val parts = j.getJSONArray("candidates").getJSONObject(0).getJSONObject("content").getJSONArray("parts")
                for (i in 0 until parts.length()) {
                    val d = parts.getJSONObject(i).optJSONObject("inlineData") ?: parts.getJSONObject(i).optJSONObject("inline_data") ?: continue
                    val pcm = android.util.Base64.decode(d.optString("data"), android.util.Base64.DEFAULT)
                    val rate = Regex("rate=(\\d+)").find(d.optString("mimeType"))?.groupValues?.get(1)?.toIntOrNull() ?: 24000
                    return wav(pcm, rate)
                }
                throw AiFehler("E486", "Gemini hat kein Audio geliefert")
            } catch (e: AiFehler) {
                letzter = e
                if (e.code != "E206") throw e
            } catch (e: Exception) {
                throw AiFehler("E486", "Audio von Gemini nicht lesbar (${e.javaClass.simpleName})")
            }
        }
        throw letzter ?: AiFehler("E486", "Kein Sprachmodell bei Gemini gefunden")
    }

    /** PCM (16 Bit, mono) in eine WAV-Datei verpacken. */
    private fun wav(pcm: ByteArray, rate: Int): ByteArray {
        val out = ByteArrayOutputStream()
        fun int(v: Int) = out.write(byteArrayOf(v.toByte(), (v shr 8).toByte(), (v shr 16).toByte(), (v shr 24).toByte()))
        fun kurz(v: Int) = out.write(byteArrayOf(v.toByte(), (v shr 8).toByte()))
        out.write("RIFF".toByteArray())
        int(36 + pcm.size)
        out.write("WAVEfmt ".toByteArray())
        int(16)
        kurz(1)
        kurz(1)
        int(rate)
        int(rate * 2)
        kurz(2)
        kurz(16)
        out.write("data".toByteArray())
        int(pcm.size)
        out.write(pcm)
        return out.toByteArray()
    }

    private fun senden(url: String, kopf: Map<String, String>, body: String): ByteArray {
        var con: HttpURLConnection? = null
        try {
            val c = URL(url).openConnection() as HttpURLConnection
            con = c
            c.requestMethod = "POST"
            c.connectTimeout = 20_000
            c.readTimeout = 120_000
            c.doOutput = true
            c.setRequestProperty("Content-Type", "application/json; charset=utf-8")
            for ((k, v) in kopf) c.setRequestProperty(k, v)
            c.outputStream.use { it.write(body.toByteArray()) }
            val code = c.responseCode
            if (code in 200..299) return c.inputStream.use { it.readBytes() }
            val txt = c.errorStream?.bufferedReader()?.use { it.readText() } ?: ""
            throw when (code) {
                401, 403 -> AiFehler("E201", "API-Key ohne Berechtigung für die KI-Stimme (HTTP $code)")
                404 -> AiFehler("E206", "Sprachmodell nicht gefunden (HTTP 404)")
                429 -> Ai.limitFehler(c.getHeaderField("Retry-After"), txt)
                in 500..599 -> AiFehler("E203", "Server-Fehler bei der KI-Stimme (HTTP $code)")
                else -> AiFehler("E486", "KI-Stimme abgelehnt (HTTP $code): ${txt.replace("\n", " ").take(200)}")
            }
        } catch (e: AiFehler) {
            throw e
        } catch (e: IOException) {
            throw AiFehler("E300", "Keine Verbindung für die KI-Stimme (${e.javaClass.simpleName})")
        } finally {
            con?.disconnect()
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Listener.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Listener.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Notification
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import androidx.core.app.NotificationCompat

class Listener : NotificationListenerService() {

    companion object {
        /** Laufender Dienst – zum Wegwischen von Benachrichtigungen. */
        @Volatile
        var instanz: Listener? = null

        /**
         * Entfernt die Android-Benachrichtigungen eines Chats ([chat] = null: alle der App).
         * Bleibt von der App nichts übrig, verschwindet auch die Sammel-Benachrichtigung.
         */
        fun wegwischen(app: String, chat: String?) {
            val l = instanz ?: return
            try {
                val alle = l.activeNotifications ?: return
                val vonApp = alle.filter { l.label(it.packageName) == app }
                if (vonApp.isEmpty()) return
                val einzeln = vonApp.filter { (it.notification.flags and Notification.FLAG_GROUP_SUMMARY) == 0 }
                val treffer = if (chat == null) vonApp else einzeln.filter { sbn ->
                    val n = sbn.notification
                    val style = NotificationCompat.MessagingStyle.extractMessagingStyleFromNotification(n)
                    val titel = style?.conversationTitle?.toString() ?: n.extras.getCharSequence(Notification.EXTRA_TITLE)?.toString() ?: ""
                    ChatName.normal(titel) == chat
                }
                treffer.forEach { l.cancelNotification(it.key) }
                if (chat != null && treffer.isNotEmpty() && einzeln.all { it in treffer }) {
                    vonApp.filter { it !in treffer }.forEach { l.cancelNotification(it.key) }
                }
            } catch (e: Exception) {
                DevLog.log("E132", "Benachrichtigung nicht entfernt", e)
            }
        }
    }

    private val labels = mutableMapOf<String, String>()

    /** App-Name; nie dauerhaft der Paketname, sonst entstehen doppelte Gruppen („com.whatsapp“ neben „WhatsApp“). */
    fun label(pkg: String): String {
        labels[pkg]?.let { return it }
        val n = AppName.von(this, pkg)
        if (n != pkg) labels[pkg] = n
        return n
    }

    override fun onListenerDisconnected() {
        instanz = null
        super.onListenerDisconnected()
    }

    override fun onDestroy() {
        if (instanz === this) instanz = null
        super.onDestroy()
    }

    /** Nach einem Neustart/Update: Benachrichtigungen, die noch da sind, erneut lesen – so ist ↩ wieder möglich. */
    override fun onListenerConnected() {
        super.onListenerConnected()
        instanz = this
        try {
            activeNotifications?.forEach {
                try {
                    verarbeite(it)
                } catch (_: Exception) {
                }
            }
        } catch (e: Exception) {
            DevLog.log("E110", "Vorhandene Benachrichtigungen nicht lesbar", e)
        }
    }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        try {
            verarbeite(sbn)
        } catch (e: Exception) {
            DevLog.log("E110", "Benachrichtigung von ${sbn.packageName} nicht lesbar", e)
        }
    }

    private fun verarbeite(sbn: StatusBarNotification) {
        val pkg = sbn.packageName
        if (pkg == packageName || sbn.isOngoing) return
        val n = sbn.notification
        if ((n.flags and Notification.FLAG_GROUP_SUMMARY) != 0) return
        // System-Meldungen (Synchronisieren, Hochladen, Anrufe …) sind keine Chats
        if (ChatName.keinChat(n)) return

        val db = Db.get(this)
        val label = label(pkg)
        db.appGesehen(pkg, label, pkg in Bekannt.MESSENGER)
        if (!db.appEnabled(pkg)) return

        val ex = n.extras
        val titel = ex.getCharSequence(Notification.EXTRA_TITLE)?.toString()
        val excl = Einst.ausgeschlossen()
        var neu = false

        val style = NotificationCompat.MessagingStyle.extractMessagingStyleFromNotification(n)
        var letzterChat: String? = null
        if (style != null && style.messages.isNotEmpty()) {
            val chat = ChatName.normal(style.conversationTitle?.toString() ?: titel ?: label)
            if ("$pkg|$chat" in excl) return
            letzterChat = chat
            for (m in style.messages) {
                val text = m.text?.toString() ?: (if (m.dataUri != null) "📷 Foto" else continue)
                if (ChatName.istSystem(label, chat, text)) continue
                val sender = m.person?.name?.toString() ?: "Ich"
                val schluessel = "$pkg|$chat|$sender|$text|${m.timestamp}"
                // Schon gespeichert: nichts neu schreiben (WhatsApp schickt bei jeder Aktualisierung den ganzen Verlauf)
                if (db.kennt(schluessel)) continue
                val bild = ChatBilder.ausUri(this, m.dataUri, m.dataMimeType, "b_" + sha(schluessel).take(16)) ?: ""
                val avatar = if (m.person != null) ChatBilder.avatar(this, m.person?.icon, "$pkg|$sender") else ""
                val msg = Msg(pkg = pkg, app = label, chat = chat, sender = sender, text = text, ts = m.timestamp, bild = bild, avatar = avatar)
                if (db.insertMsg(msg, schluessel)) neu = true
            }
        } else {
            val chat = ChatName.normal(titel ?: return)
            if ("$pkg|$chat" in excl) return
            val text = (ex.getCharSequence(Notification.EXTRA_BIG_TEXT)
                ?: ex.getCharSequence(Notification.EXTRA_TEXT))?.toString() ?: return
            if (ChatName.istSystem(label, chat, text)) return
            letzterChat = chat
            val avatar = ChatBilder.avatarAusIcon(this, n.getLargeIcon(), "$pkg|$chat")
            val msg = Msg(pkg = pkg, app = label, chat = chat, sender = chat, text = text, ts = sbn.postTime, avatar = avatar)
            if (db.insertMsg(msg, "$pkg|$chat|$text|${sbn.postTime / 600_000}")) neu = true
        }

        // Antwortfeld, Sprung in den Chat, „gelesen“, Nummer – für Antworten aus AI Snip
        letzterChat?.let {
            try {
                Antworten.merken(this, pkg, label, it, n, style)
            } catch (e: Exception) {
                DevLog.log("E120", "Antwortweg nicht lesbar", e)
            }
        }

        // Großes Bild der Benachrichtigung (Fotovorschau) der passenden Foto-Nachricht zuordnen.
        // Kommt das Foto vor seiner Nachricht, wartet es kurz (mehrere Fotos hintereinander).
        val lc = letzterChat
        if (lc != null) {
            val key = "$pkg|$lc"
            if (ex.containsKey(Notification.EXTRA_PICTURE) || ex.containsKey(Notification.EXTRA_PICTURE_ICON)) {
                ChatBilder.ausExtras(this, ex, "p_" + sha("$key|${sbn.postTime}").take(16))?.let {
                    wartend.getOrPut(key) { mutableListOf() }.add(WartendesBild(it, zeit = sbn.postTime))
                }
            }
            val liste = wartend[key]
            if (liste != null) {
                val iter = liste.iterator()
                while (iter.hasNext()) {
                    val w = iter.next()
                    when (db.bildZuordnen(pkg, lc, w.pfad, w.zeit)) {
                        "ok" -> {
                            neu = true
                            iter.remove()
                        }
                        "doppelt" -> {
                            java.io.File(w.pfad).delete()
                            iter.remove()
                        }
                        else -> {
                            // Nach 3 Versuchen ohne passende Foto-Nachricht verwerfen (nie an Textnachrichten hängen)
                            w.versuche++
                            if (w.versuche >= 3) {
                                java.io.File(w.pfad).delete()
                                iter.remove()
                            }
                        }
                    }
                }
                if (liste.isEmpty()) wartend.remove(key)
            }
        }

        if (neu) {
            db.loescheAelter(System.currentTimeMillis() - Einst.loeschTage * 86_400_000L)
            ChatBilder.aufraeumen(this)
            ChatPflege.aufraeumen(this)
            Live.rev++
            SnipWidget.auffrischen(this)
        }
    }
}

/** Foto, dessen Nachricht noch nicht da ist. */
class WartendesBild(val pfad: String, var versuche: Int = 0, val zeit: Long = System.currentTimeMillis())

/** Wartende Fotos pro Chat (solange der Dienst läuft). */
private val wartend = mutableMapOf<String, MutableList<WartendesBild>>()
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/MainActivity.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/MainActivity.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.app.PictureInPictureParams
import android.content.Intent
import android.content.res.Configuration
import android.util.Rational
import android.os.Build
import android.os.Bundle
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricPrompt
import androidx.compose.foundation.ScrollState
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import kotlinx.coroutines.launch
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material.icons.Icons
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.graphics.Color
import androidx.compose.material3.Surface
import androidx.compose.material3.IconButton
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.Refresh
import androidx.compose.material.icons.filled.Edit
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.layout.windowInsetsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.only
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.WindowInsetsSides
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.background
import androidx.compose.material.icons.automirrored.filled.List
import androidx.compose.material.icons.filled.DateRange
import androidx.compose.material.icons.filled.Email
import androidx.compose.material.icons.filled.Star
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.NavigationRail
import androidx.compose.material3.NavigationRailItem
import androidx.compose.material3.Text
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.unit.dp
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.core.content.ContextCompat
import androidx.fragment.app.FragmentActivity
import androidx.compose.foundation.layout.imePadding
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.foundation.layout.ime

class MainActivity : FragmentActivity() {

    private var entsperrt by mutableStateOf(false)
    private var schnell by mutableStateOf(false)
    private var startTab by mutableStateOf<String?>(null)
    private var weg = 0L

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        entsperrt = !Einst.sperreAn
        vorschauSchuetzen()
        schnell = intent?.getBooleanExtra("schnell", false) == true
        startTab = intent?.getStringExtra("tab")
        Start.artikel = intent?.getStringExtra("artikel")
        Start.seite = intent?.getStringExtra("seite")
        Start.vorlesen = intent?.getBooleanExtra("vorlesen", false) == true
        scanAnnehmen(intent)
        setContent {
            AiSnipTheme {
                // Die App bleibt unter dem Sperrbildschirm erhalten – nach dem Entsperren ist man an derselben Stelle
                Box(Modifier.fillMaxSize()) {
                    AppRoot(schnell, { schnell = false }, startTab) { startTab = null }
                    if (!entsperrt) {
                        SperrScreen(onZurueck = { moveTaskToBack(true) }) { entsperren() }
                    }
                }
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.getBooleanExtra("schnell", false)) schnell = true
        intent.getStringExtra("tab")?.let { startTab = it }
        intent.getStringExtra("artikel")?.let { Start.artikel = it }
        intent.getStringExtra("seite")?.let {
            Start.vorlesen = intent.getBooleanExtra("vorlesen", false)
            Start.seite = it
        }
        scanAnnehmen(intent)
    }

    /** Geteilte Fotos (über „Teilen → AI Snip“): direkt zum Zuschneiden. */
    private fun scanAnnehmen(i: Intent?) {
        val dateien = i?.getStringArrayListExtra("scanDateien") ?: return
        if (dateien.isEmpty()) return
        ScanWerk.eingang = ScanWerk.eingang + dateien.filter { it !in ScanWerk.eingang }
        Start.seite = "scannen"
        i.removeExtra("scanDateien")
    }

    /** Home-Taste während ein Video läuft: als kleines Fenster weiterspielen (Bild-in-Bild). */
    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        if (Video.sichtbar && Sprecher.modus == Modus.VIDEO && Sprecher.spricht) {
            try {
                val w = Sprecher.videoBreite.coerceAtLeast(1)
                val h = Sprecher.videoHoehe.coerceAtLeast(1)
                val verh = (w.toFloat() / h).coerceIn(0.42f, 2.39f)
                val r = if (verh == w.toFloat() / h) Rational(w, h) else Rational((verh * 1000).toInt(), 1000)
                enterPictureInPictureMode(PictureInPictureParams.Builder().setAspectRatio(r).build())
            } catch (e: Exception) {
                DevLog.log("E488", "Bild-in-Bild nicht möglich", e)
            }
        }
    }

    override fun onPictureInPictureModeChanged(isInPictureInPictureMode: Boolean, newConfig: Configuration) {
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig)
        Video.pip = isInPictureInPictureMode
    }

    override fun onPause() {
        super.onPause()
        weg = System.currentTimeMillis()
    }

    private val vorne = kotlinx.coroutines.MainScope()

    override fun onResume() {
        super.onResume()
        Live.rev++
        // Wieder nach vorne geholt: nach Updates sehen (höchstens alle 15 Minuten)
        vorne.launch {
            try {
                UpdateStand.pruefen()
            } catch (_: Exception) {
            }
        }
        vorschauSchuetzen()
        if (Einst.sperreAn && entsperrt && weg > 0 && System.currentTimeMillis() - weg > Einst.sperreZeit * 1000L) {
            entsperrt = false
        }
    }

    /** Bei aktiver Sperre: keine Inhalts-Vorschau in der App-Übersicht. */
    private fun vorschauSchuetzen() {
        if (Build.VERSION.SDK_INT >= 33) setRecentsScreenshotEnabled(!Einst.sperreAn)
    }

    fun entsperren() {
        val auth = BiometricManager.Authenticators.BIOMETRIC_WEAK or BiometricManager.Authenticators.DEVICE_CREDENTIAL
        if (BiometricManager.from(this).canAuthenticate(auth) != BiometricManager.BIOMETRIC_SUCCESS) {
            DevLog.log("E600", "Keine Displaysperre/Fingerabdruck eingerichtet – App-Sperre übersprungen")
            entsperrt = true
            return
        }
        val prompt = BiometricPrompt(
            this, ContextCompat.getMainExecutor(this),
            object : BiometricPrompt.AuthenticationCallback() {
                override fun onAuthenticationSucceeded(result: BiometricPrompt.AuthenticationResult) {
                    entsperrt = true
                }

                override fun onAuthenticationError(errorCode: Int, errString: CharSequence) {
                    DevLog.log("E601", "Entsperren abgebrochen ($errorCode): $errString")
                }
            }
        )
        prompt.authenticate(
            BiometricPrompt.PromptInfo.Builder()
                .setTitle("AI Snip entsperren")
                .setAllowedAuthenticators(auth)
                .build()
        )
    }
}

@Composable
fun AppRoot(schnell: Boolean, schnellErledigt: () -> Unit, startTab: String?, startTabErledigt: () -> Unit) {
    if (!Einst.einrichtungFertig) {
        Assistent { }
        return
    }
    if (!Einst.zugestimmt) {
        ZustimmungScreen()
        return
    }
    var seite by rememberSaveable { mutableStateOf("tabs") }
    var tab by rememberSaveable { mutableStateOf(AssistentErgebnis.zielTab ?: "chats") }
    var artikelUrl by rememberSaveable { mutableStateOf("") }
    var scanId by rememberSaveable { mutableStateOf(0L) }
    // Verlauf der geöffneten Seiten: Zurück führt immer dorthin, woher man kam
    var stapel by rememberSaveable { mutableStateOf(listOf<String>()) }

    LaunchedEffect(schnell) {
        if (schnell) {
            seite = "tabs"
            stapel = emptyList()
            tab = "chats"
        }
    }
    LaunchedEffect(startTab) {
        if (startTab != null) {
            seite = "tabs"
            stapel = emptyList()
            tab = startTab
            startTabErledigt()
        }
    }

    val oeffne: (String) -> Unit = {
        if (it != seite) {
            stapel = stapel + seite
            seite = it
        }
    }
    // Seite ersetzen statt stapeln (z. B. Kamera → Zuschneiden → fertiger Scan)
    val ersetze: (String) -> Unit = { seite = it }
    val zeigeScan: (Long) -> Unit = {
        scanId = it
        oeffne("scan")
    }
    val zeigeArtikel: (String) -> Unit = {
        if (it.startsWith("video:")) {
            artikelUrl = it.removePrefix("video:")
            oeffne("video")
        } else {
            artikelUrl = it
            oeffne("artikel")
        }
    }
    val oeffneVideo: () -> Unit = {
        artikelUrl = Sprecher.videoSeite
        oeffne("video")
    }
    LaunchedEffect(Unit) { UpdateStand.pruefen() }
    // Aus einer Benachrichtigung (Stichwort-Alarm / Eilmeldung): direkt zum Artikel mit Zusammenfassung
    val startArtikel = Start.artikel
    val startKontext = LocalContext.current
    LaunchedEffect(startArtikel) {
        if (startArtikel != null) {
            Db.get(startKontext).gelesen(startArtikel)
            zeigeArtikel(startArtikel)
            Start.artikel = null
        }
    }
    val startSeite = Start.seite
    LaunchedEffect(startSeite) {
        if (startSeite != null) {
            oeffne(startSeite)
            Start.seite = null
        }
    }
    // Nach einem Absturz: Bericht zum Kopieren anbieten
    var absturz by remember { mutableStateOf(Absturz.bericht(startKontext)) }
    val ab = absturz
    if (ab != null) {
        val clip = androidx.compose.ui.platform.LocalClipboardManager.current
        androidx.compose.material3.AlertDialog(
            onDismissRequest = { Absturz.vergessen(startKontext); absturz = null },
            title = { Text("AI Snip wurde unerwartet beendet") },
            text = { Text("Kopiere den Bericht und schick ihn an den Entwickler – so lässt sich der Fehler beheben. Er enthält keine API-Keys und keine Nachrichten.") },
            confirmButton = {
                androidx.compose.material3.Button(onClick = {
                    clip.setText(androidx.compose.ui.text.AnnotatedString(ab + "\n\n" + DevLog.bericht(startKontext)))
                    Absturz.vergessen(startKontext)
                    absturz = null
                }) { Text("Bericht kopieren") }
            },
            dismissButton = {
                androidx.compose.material3.TextButton(onClick = { Absturz.vergessen(startKontext); absturz = null }) { Text("Ignorieren") }
            }
        )
    }
    val zurueck: () -> Unit = {
        seite = stapel.lastOrNull() ?: "tabs"
        stapel = stapel.dropLast(1)
    }
    BackHandler(enabled = seite != "tabs" || tab != "chats") {
        if (seite != "tabs") zurueck() else tab = "chats"
    }

    // Scrollpositionen bleiben erhalten, solange die App läuft
    val chatsState = rememberLazyListState()
    val newsState = rememberLazyGridState()
    val gemerktState = rememberLazyListState()
    val verlaufState = rememberLazyListState()
    val scansState = rememberLazyListState()
    val scrolls = remember { mutableMapOf<String, ScrollState>() }
    fun sc(k: String): ScrollState = scrolls.getOrPut(k) { ScrollState(0) }
    val scope = rememberCoroutineScope()

    val aufTabs = seite == "tabs"
    val breit = istBreit()
    Box(Modifier.fillMaxSize().wischenErkennen()) {
        when (seite) {
            "einstellungen" -> EinstellungenScreen(onBack = zurueck, oeffne = oeffne, scroll = sc("einst"))
            "profile" -> ProfileScreen(onBack = zurueck, scroll = sc("profile"))
            "apps" -> AppsScreen(onBack = zurueck, scroll = sc("apps"))
            "aussehen" -> AussehenScreen(onBack = zurueck, scroll = sc("aussehen"))
            "entwickler" -> EntwicklerScreen(onBack = zurueck, scroll = sc("entwickler"))
            "ueber" -> UeberScreen(onBack = zurueck, scroll = sc("ueber"))
            "hilfe" -> HilfeScreen(onBack = zurueck, scroll = sc("hilfe"))
            "quellen" -> QuellenScreen(onBack = zurueck, scroll = sc("quellen"))
            "artikel" -> ArtikelAnsicht(url = artikelUrl, text = null, imFenster = false, onSchliessen = zurueck)
            "video" -> VideoAnsicht(seite = artikelUrl, onBack = zurueck, oeffneEinst = { oeffne("videoeinst") })
            "videoeinst" -> Seite("🎬 Video-Player", zurueck, sc("videoeinst")) { VideoPlayerKarte() }
            "suche" -> SucheScreen(onBack = zurueck, zeigeArtikel = zeigeArtikel)
            "briefing" -> BriefingScreen(onBack = zurueck, scroll = sc("briefing"))
            "scannen" -> ScanNeuScreen(onBack = zurueck, onFertig = { id -> scanId = id; ersetze("scan") })
            "scankamera" -> ScanKameraStart(onBack = zurueck, weiter = { ersetze("scannen") })
            "scan" -> ScanAnsicht(scanId, onBack = zurueck, zeigeArtikel = zeigeArtikel)
            else -> {
                val reiter = listOf(
                    Triple("chats", "Chats", Icons.Default.Email),
                    Triple("news", "News", Icons.AutoMirrored.Filled.List),
                    Triple("scans", "Scans", KameraSymbol),
                    Triple("gemerkt", "Gemerkt", Icons.Default.Star),
                    Triple("verlauf", "Verlauf", Icons.Default.DateRange)
                )
                // Zähler ungelesener Chat-Nachrichten für das Symbol „Chats“
                val appCtx = LocalContext.current
                val neuChats = remember(Live.rev, Gelesen.rev) { Gelesen.anzahl(appCtx, Db.get(appCtx).nachrichten(limit = 300)) }
                val zaehler = mapOf("chats" to neuChats)
                val antippen: (String) -> Unit = { k ->
                    if (tab == k) {
                        scope.launch {
                            when (k) {
                                "news" -> newsState.animateScrollToItem(0)
                                "gemerkt" -> gemerktState.animateScrollToItem(0)
                                "verlauf" -> verlaufState.animateScrollToItem(0)
                                "scans" -> scansState.animateScrollToItem(0)
                                else -> chatsState.animateScrollToItem(0)
                            }
                        }
                    } else {
                        tab = k
                    }
                }
                val inhalt: @Composable () -> Unit = {
                    when (tab) {
                        "news" -> NewsScreen(oeffne, zeigeArtikel, newsState)
                        "gemerkt" -> GemerktScreen(oeffne, zeigeArtikel, gemerktState)
                        "verlauf" -> VerlaufScreen(oeffne, verlaufState)
                        "scans" -> ScansScreen(oeffne, zeigeScan, scansState)
                        else -> StartScreen(schnell, schnellErledigt, oeffne, chatsState)
                    }
                }
                // Tastatur offen: Inhalt endet über der Tastatur, die Reiter-Leiste macht Platz
                val tastaturOffen = androidx.compose.foundation.layout.WindowInsets.ime.getBottom(LocalDensity.current) > 0
                if (istBreit()) {
                    // Querformat: schmale Leiste rechts, nur Symbole – mehr Platz für den Inhalt
                    Row(Modifier.fillMaxSize().imePadding()) {
                        Box(
                            Modifier
                                .weight(1f)
                                .fillMaxHeight()
                                .windowInsetsPadding(WindowInsets.displayCutout.only(WindowInsetsSides.Start))
                        ) { inhalt() }
                        SchmaleLeiste(reiter, tab, antippen, oeffne, zaehler)
                    }
                } else {
                    Column(Modifier.fillMaxSize().imePadding()) {
                        Box(Modifier.weight(1f)) { inhalt() }
                        if (!tastaturOffen) NavigationBar(containerColor = MaterialTheme.colorScheme.surface.copy(alpha = 0.94f)) {
                            reiter.forEach { (k, name, icon) ->
                                NavigationBarItem(
                                    selected = tab == k,
                                    onClick = { antippen(k) },
                                    icon = { SymbolMitZaehler(icon, name, zaehler[k] ?: 0) },
                                    label = { Text(name) }
                                )
                            }
                        }
                    }
                }
            }
        }
        // Video-Seite hat die Steuerung auf dem Bild; anderswo erscheint der Mini-Player
        val leisteZeigen = Sprecher.textId != null && !Sprecher.schliesst && !Video.pip && seite != "video" && seite != "videoeinst"
        val mini = Sprecher.modus == Modus.VIDEO && Einst.videoMini
        androidx.compose.animation.AnimatedVisibility(
            visible = leisteZeigen,
            enter = androidx.compose.animation.slideInVertically(androidx.compose.animation.core.tween(300)) { it } +
                androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(300)),
            exit = androidx.compose.animation.slideOutVertically(androidx.compose.animation.core.tween(300)) { it } +
                androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(300)),
            modifier = Modifier
                .align(Alignment.BottomCenter)
                .then(if (aufTabs && !breit) Modifier.padding(bottom = 80.dp) else Modifier)
                .navigationBarsPadding()
        ) {
            if (mini) {
                MiniPlayer(Modifier) { oeffneVideo() }
            } else {
                VorleseLeiste(
                    Modifier,
                    oeffneVideo = if (seite != "video" && Sprecher.modus == Modus.VIDEO) oeffneVideo else null
                )
            }
        }
    }
}

/** Schmale Navigationsleiste rechts (Querformat). Ist die News-Leiste ausgeblendet, sitzen ✏️ ⟳ ⚙ hier. */
@Composable
fun SchmaleLeiste(
    reiter: List<Triple<String, String, ImageVector>>,
    aktiv: String,
    antippen: (String) -> Unit,
    oeffne: (String) -> Unit,
    zaehler: Map<String, Int> = emptyMap()
) {
    Surface(color = MaterialTheme.colorScheme.surface.copy(alpha = 0.94f), modifier = Modifier.fillMaxHeight()) {
        Column(
            Modifier
                .navigationBarsPadding()
                .statusBarsPadding()
                .width(56.dp)
                .padding(vertical = 8.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            reiter.forEach { (k, name, icon) ->
                val gewaehlt = aktiv == k
                IconButton(
                    onClick = { antippen(k) },
                    modifier = Modifier
                        .size(44.dp)
                        .background(if (gewaehlt) MaterialTheme.colorScheme.secondaryContainer else Color.Transparent, CircleShape)
                ) {
                    SymbolMitZaehler(
                        icon, name, zaehler[k] ?: 0,
                        tint = if (gewaehlt) MaterialTheme.colorScheme.onSecondaryContainer else MaterialTheme.colorScheme.onSurface
                    )
                }
            }
            if (aktiv == "news" && FeedLeiste.versteckt) {
                Spacer(Modifier.weight(1f))
                HorizontalDivider(Modifier.width(28.dp))
                IconButton(onClick = { oeffne("quellen") }) { Icon(Icons.Default.Edit, contentDescription = "Quellen") }
                IconButton(onClick = { FeedLeiste.neuLaden?.invoke() }) { Icon(Icons.Default.Refresh, contentDescription = "Aktualisieren") }
                IconButton(onClick = { oeffne("einstellungen") }) { Icon(Icons.Default.Settings, contentDescription = "Einstellungen") }
            }
        }
    }
}

/** Symbol mit rotem Zähler (z. B. ungelesene Chat-Nachrichten). */
@OptIn(androidx.compose.material3.ExperimentalMaterial3Api::class)
@Composable
fun SymbolMitZaehler(icon: ImageVector, name: String, anzahl: Int, tint: Color = androidx.compose.material3.LocalContentColor.current) {
    if (anzahl > 0) {
        androidx.compose.material3.BadgedBox(badge = {
            androidx.compose.material3.Badge { Text(if (anzahl > 99) "99+" else anzahl.toString()) }
        }) { Icon(icon, contentDescription = "$name ($anzahl neu)", tint = tint) }
    } else {
        Icon(icon, contentDescription = name, tint = tint)
    }
}

/** Ziel, mit dem die App geöffnet wurde (z. B. Artikel aus einer Benachrichtigung). */
object Start {
    var artikel by mutableStateOf<String?>(null)
    /** Seite aus einer Benachrichtigung (z. B. „briefing“) und ob gleich vorgelesen wird. */
    var seite by mutableStateOf<String?>(null)
    var vorlesen = false
}

/** Kamera-Symbol für den Reiter „Scans“ (Material „photo_camera“). */
val KameraSymbol: ImageVector by lazy {
    ImageVector.Builder("Kamera", 24.dp, 24.dp, 24f, 24f)
        .addPath(
            pathData = androidx.compose.ui.graphics.vector.addPathNodes("M12 15.2a3.2 3.2 0 1 0 0-6.4 3.2 3.2 0 0 0 0 6.4z"),
            fill = androidx.compose.ui.graphics.SolidColor(Color.Black)
        )
        .addPath(
            pathData = androidx.compose.ui.graphics.vector.addPathNodes(
                "M9 2L7.17 4H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2h-3.17L15 2H9zm3 15c-2.76 0-5-2.24-5-5s2.24-5 5-5 5 2.24 5 5-2.24 5-5 5z"
            ),
            fill = androidx.compose.ui.graphics.SolidColor(Color.Black)
        )
        .build()
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Markdown.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Markdown.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalFoundationApi::class)

package com.mishkarockheart.aisnip

import android.graphics.Typeface
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.RelativeSizeSpan
import android.text.style.StyleSpan
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.relocation.BringIntoViewRequester
import androidx.compose.foundation.relocation.bringIntoViewRequester
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.em
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.offset

/** Ein Textabschnitt: h = Überschrift, p = Absatz, li = Aufzählung, ol = nummeriert. */
data class Block(
    val typ: String,
    val text: AnnotatedString,
    val start: Int,
    val gruppe: String,
    val marke: String = "",
    val verweise: List<Int> = emptyList()
)

object Md {
    private val LI = Regex("^[-*•]\\s+")
    private val OL = Regex("^(\\d+)[.)]\\s+")
    private val FETT = Regex("\\*\\*(.+?)\\*\\*")
    private val VERWEIS = Regex("\\s*\\[(\\d+(?:\\s*,\\s*\\d+)*)]\\s*$")

    /** Entfernt Nummern-Verweise wie „[3, 12]“ hinter Überschriften. */
    fun ohneVerweise(roh: String): String = roh.lines().joinToString("\n") { z ->
        if (z.trimStart().startsWith("#")) z.replace(VERWEIS, "") else z
    }

    fun bloecke(roh: String): List<Block> {
        val out = mutableListOf<Block>()
        var pos = 0
        var gruppe = "normal"
        for (zeile in roh.replace("\r", "").lines()) {
            val z = zeile.trim()
            if (z.isEmpty()) continue
            var typ = "p"
            var inhalt = z
            var marke = ""
            val nummer = OL.find(z)
            when {
                z.startsWith("> ") -> {
                    typ = "lead"
                    inhalt = z.removePrefix("> ").trim()
                }
                z.startsWith("#") -> {
                    typ = "h"
                    inhalt = z.trimStart('#').trim()
                }
                LI.containsMatchIn(z) -> {
                    typ = "li"
                    inhalt = z.replaceFirst(LI, "")
                }
                nummer != null -> {
                    typ = "ol"
                    marke = nummer.groupValues[1] + "."
                    inhalt = z.replaceFirst(OL, "")
                }
                z.length > 4 && z.startsWith("**") && z.trimEnd(':').endsWith("**") &&
                    !z.trimEnd(':').removeSurrounding("**").contains("**") -> {
                    typ = "h"
                    inhalt = z.trimEnd(':').removeSurrounding("**").trimEnd(':')
                }
            }
            var verweise = emptyList<Int>()
            if (typ == "h") {
                VERWEIS.find(inhalt)?.let { m ->
                    verweise = m.groupValues[1].split(",").mapNotNull { it.trim().toIntOrNull() }
                    inhalt = inhalt.substring(0, m.range.first).trim()
                }
                val l = inhalt.lowercase()
                gruppe = when {
                    l.startsWith("auf einen blick") || l.startsWith("kurz gesagt") || l.startsWith("kernaussage") -> "blick"
                    l.startsWith("fazit") -> "fazit"
                    else -> "normal"
                }
            }
            val a = inline(inhalt)
            out += Block(typ, a, pos, gruppe, marke, verweise)
            pos += a.text.length + 1
        }
        return out
    }

    fun inline(s: String): AnnotatedString = buildAnnotatedString {
        var letzte = 0
        for (m in FETT.findAll(s)) {
            append(s.substring(letzte, m.range.first).replace("*", ""))
            withStyle(SpanStyle(fontWeight = FontWeight.Bold)) { append(m.groupValues[1].replace("*", "")) }
            letzte = m.range.last + 1
        }
        append(s.substring(letzte).replace("*", ""))
        // Zitate („…“) kursiv, damit Aussagen auffallen
        val fertig = toAnnotatedString().text
        for (m in ZITAT.findAll(fertig)) addStyle(SpanStyle(fontStyle = FontStyle.Italic), m.range.first, m.range.last + 1)
    }

    private val ZITAT = Regex("„[^“„]{2,400}“|»[^«»]{2,400}«")

    /** Macht aus dem rohen Originaltext gut lesbares Markdown: Vorspann, Zwischenüberschriften, Absätze. */
    fun ausOriginal(roh: String): String {
        val absaetze = roh.replace("\r", "")
            .split(Regex("\n+"))
            .map { it.replace(Regex("^\\s*[-*#>]+\\s*"), "").trim() }
            .filter { it.isNotEmpty() }
        val out = mutableListOf<String>()
        absaetze.forEachIndexed { i, p ->
            val woerter = p.split(Regex("\\s+")).size
            val ueberschrift = i > 0 && p.length <= 80 && woerter <= 10 && !p.last().let { it in ".,;:!?\"“”)…'" }
            out += when {
                i == 0 && p.length >= 60 -> "> $p"
                ueberschrift -> "## $p"
                else -> p
            }
        }
        return out.joinToString("\n")
    }

    /** Reiner Text, exakt passend zu den Blöcken (für Vorlesen und Markierung). */
    fun klartext(b: List<Block>): String = b.joinToString("\n") { it.text.text }

    fun klartext(roh: String): String = klartext(bloecke(roh))

    /** Position hinter einem „Auf einen Blick“-Teil am Anfang (0, wenn es keinen gibt). */
    fun nachBlick(b: List<Block>): Int {
        val i = b.indexOfFirst { it.gruppe == "blick" }
        if (i < 0 || b.take(i).any { it.typ != "h" }) return 0
        return b.drop(i).firstOrNull { it.gruppe != "blick" }?.start ?: 0
    }

    /** Für WhatsApp: *fett*, • Aufzählungen, Überschriften fett. */
    fun whatsapp(roh: String): String = bloecke(roh).joinToString("\n") { b ->
        val t = buildString {
            var i = 0
            val txt = b.text.text
            val fett = b.text.spanStyles.filter { it.item.fontWeight == FontWeight.Bold }.sortedBy { it.start }
            for (f in fett) {
                if (f.start < i) continue
                append(txt.substring(i, f.start))
                append("*").append(txt.substring(f.start, f.end).trim()).append("*")
                i = f.end
            }
            append(txt.substring(i))
        }
        when (b.typ) {
            "h" -> "\n*${b.text.text}*"
            "li" -> "• $t"
            "ol" -> "${b.marke} $t"
            else -> t
        }
    }.trim()

    /** Für die Teilen-Karte: formatierter Text mit Fettdruck. */
    fun spanned(roh: String): CharSequence {
        val sb = SpannableStringBuilder()
        bloecke(roh).forEachIndexed { i, b ->
            if (i > 0) sb.append(if (b.typ == "h") "\n\n" else "\n")
            val vorsatz = when (b.typ) {
                "li" -> "•  "
                "ol" -> "${b.marke} "
                else -> ""
            }
            sb.append(vorsatz)
            val start = sb.length
            sb.append(b.text.text)
            if (b.typ == "h") {
                sb.setSpan(StyleSpan(Typeface.BOLD), start, sb.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                sb.setSpan(RelativeSizeSpan(1.08f), start, sb.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
            } else {
                b.text.spanStyles.filter { it.item.fontWeight == FontWeight.Bold }.forEach {
                    sb.setSpan(StyleSpan(Typeface.BOLD), start + it.start, start + it.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                }
            }
        }
        return sb
    }

    fun lesezeit(roh: String): String {
        val woerter = klartext(roh).split(Regex("\\s+")).count { it.isNotBlank() }
        val min = maxOf(1, Math.round(woerter / 200.0).toInt())
        return "≈ $min Min. Lesezeit"
    }
}

fun textId(text: String): String = "t" + text.hashCode()

/** Formatierte Darstellung mit Vorlese-Markierung und Antippen zum Springen. */
@Composable
fun Formatiert(
    text: String,
    id: String = textId(text),
    modifier: Modifier = Modifier,
    abstand: Dp = 10.dp,
    nachUeberschrift: (@Composable (List<Int>) -> Unit)? = null
) {
    val bloecke = remember(text) { Md.bloecke(text) }
    val gruppen = remember(bloecke) {
        val out = mutableListOf<Pair<String, List<Block>>>()
        for (b in bloecke) {
            val letzte = out.lastOrNull()
            if (letzte != null && b.gruppe != "normal" && letzte.first == b.gruppe) {
                out[out.lastIndex] = letzte.first to (letzte.second + b)
            } else {
                out += b.gruppe to listOf(b)
            }
        }
        out
    }
    val aktiv = Sprecher.textId == id
    val satz = if (aktiv) Sprecher.bereich() else null
    // Erster Fließtext-Absatz bekommt die Initiale
    val ersterAbsatz = bloecke.firstOrNull { it.typ != "h" && it.typ != "li" && it.typ != "ol" }
    Column(modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(abstand)) {
        for ((g, liste) in gruppen) {
            if (g == "fazit") ZierTrenner()
            when (g) {
                "blick" -> Card(
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.primaryContainer),
                    modifier = Modifier.fillMaxWidth().zierEcken(MaterialTheme.colorScheme.primary)
                ) {
                    Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        liste.forEach { BlockText(it, satz, aktiv, MaterialTheme.colorScheme.onPrimaryContainer, it === ersterAbsatz) }
                    }
                }
                "fazit" -> Card(
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.secondaryContainer),
                    modifier = Modifier.fillMaxWidth().zierEcken(MaterialTheme.colorScheme.primary)
                ) {
                    Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        liste.forEach { BlockText(it, satz, aktiv, MaterialTheme.colorScheme.onSecondaryContainer, it === ersterAbsatz) }
                    }
                }
                else -> liste.forEach { b ->
                    BlockText(b, satz, aktiv, null, b === ersterAbsatz)
                    if (b.typ == "h" && b.verweise.isNotEmpty() && nachUeberschrift != null) nachUeberschrift(b.verweise)
                }
            }
        }
    }
}

@Composable
private fun BlockText(b: Block, satz: IntRange?, aktiv: Boolean, ueberschriftFarbe: Color?, initiale: Boolean = false) {
    val ctx = LocalContext.current
    val hl = MaterialTheme.colorScheme.tertiary.copy(alpha = 0.35f)
    val ende = b.start + b.text.length
    val trifft = satz != null && satz.first <= ende && satz.last >= b.start
    val anzeige = if (trifft && satz != null) {
        buildAnnotatedString {
            append(b.text)
            val s = (satz.first - b.start).coerceIn(0, b.text.length)
            val e = (satz.last + 1 - b.start).coerceIn(0, b.text.length)
            if (e > s) addStyle(SpanStyle(background = hl), s, e)
        }
    } else {
        b.text
    }.let { t ->
        // Initiale: erster Buchstabe groß und verziert, wie im Buch
        if (initiale && Einst.dekoInitiale && t.text.isNotEmpty() && t.text.first().isLetter()) {
            buildAnnotatedString {
                append(t)
                addStyle(
                    SpanStyle(
                        fontSize = 2.2.em, color = MaterialTheme.colorScheme.primary,
                        fontFamily = androidx.compose.ui.text.font.FontFamily.Serif, fontWeight = FontWeight.Bold
                    ), 0, 1
                )
            }
        } else t
    }
    var layout by remember { mutableStateOf<TextLayoutResult?>(null) }
    val bringer = remember { BringIntoViewRequester() }
    val enthaelt = satz != null && satz.first >= b.start && satz.first <= ende
    LaunchedEffect(enthaelt, satz?.first, Sprecher.folgen) {
        if (enthaelt && Sprecher.folgen) {
            try {
                bringer.bringIntoView()
            } catch (_: Exception) {
            }
        }
    }
    val mod = Modifier
        .bringIntoViewRequester(bringer)
        .pointerInput(aktiv, b.start) {
            if (aktiv) {
                detectTapGestures { p ->
                    val l = layout
                    if (l != null) Sprecher.springeZuOffset(ctx, b.start + l.getOffsetForPosition(p))
                }
            }
        }
    val schrift = if (Einst.buchSchrift) androidx.compose.ui.text.font.FontFamily.Serif else androidx.compose.ui.text.font.FontFamily.Default
    val absatz = MaterialTheme.typography.bodyLarge.copy(lineHeight = 1.5.em, fontFamily = schrift)
    // Ganzer Absatz ist ein Zitat → mit Schmuck-Anführungszeichen hervorheben
    val roh = b.text.text.trim()
    val istZitat = Einst.dekoZitat && b.typ !in setOf("h", "li", "ol") && roh.length in 20..400 &&
        (roh.first() in "„\"»“" && roh.last() in "“\"«”")
    when (b.typ) {
        "h" -> Text(
            anzeige,
            style = MaterialTheme.typography.titleMedium.copy(fontWeight = FontWeight.Bold),
            color = ueberschriftFarbe ?: MaterialTheme.colorScheme.primary,
            onTextLayout = { layout = it },
            modifier = mod.padding(top = 4.dp)
        )
        "lead" -> Text(
            anzeige,
            style = MaterialTheme.typography.bodyLarge.copy(fontSize = 18.sp, lineHeight = 1.5.em, fontWeight = FontWeight.SemiBold, fontFamily = schrift),
            onTextLayout = { layout = it },
            modifier = mod
        )
        "li", "ol" -> Row {
            Text(
                if (b.typ == "li") "•" else b.marke,
                style = absatz.copy(fontWeight = FontWeight.Bold),
                color = MaterialTheme.colorScheme.primary
            )
            Spacer(Modifier.width(10.dp))
            Text(anzeige, style = absatz, onTextLayout = { layout = it }, modifier = mod.weight(1f))
        }
        else -> if (istZitat) {
            Box(
                Modifier.fillMaxWidth()
                    .background(MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.55f), androidx.compose.foundation.shape.RoundedCornerShape(12.dp))
                    .padding(start = 34.dp, end = 12.dp, top = 10.dp, bottom = 10.dp)
            ) {
                Text(
                    "“", fontSize = 44.sp, color = MaterialTheme.colorScheme.primary.copy(alpha = 0.7f),
                    fontFamily = androidx.compose.ui.text.font.FontFamily.Serif,
                    modifier = Modifier.offset(x = (-28).dp, y = (-12).dp)
                )
                Text(anzeige, style = absatz.copy(fontStyle = FontStyle.Italic), onTextLayout = { layout = it }, modifier = mod)
            }
        } else Text(anzeige, style = absatz, onTextLayout = { layout = it }, modifier = mod)
    }
}

@Suppress("unused")
private val leer = TextStyle()
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Net.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Net.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.net.Uri
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.nio.charset.Charset

object Net {
    const val UA =
        "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Mobile Safari/537.36"

    /** Lädt eine Seite. Gibt (endgültige Adresse, Inhalt) zurück. Langsame Seiten bekommen einen zweiten Versuch mit mehr Zeit. */
    fun get(url: String, fehlerCode: String, geduldig: Boolean = true): Pair<String, String> = try {
        if (geduldig) getEinmal(url, fehlerCode, 15_000, 30_000) else getEinmal(url, fehlerCode, 8_000, 15_000)
    } catch (e: AiFehler) {
        if (e.code != "E301" || !geduldig) throw e
        DevLog.log("E301", "Zeitüberschreitung bei ${Uri.parse(url).host} – zweiter Versuch mit mehr Zeit")
        getEinmal(url, fehlerCode, 30_000, 60_000)
    }

    private fun getEinmal(url: String, fehlerCode: String, verbinden: Int, lesen: Int): Pair<String, String> {
        var adresse = url
        repeat(6) {
            val c = try {
                URL(adresse).openConnection() as HttpURLConnection
            } catch (e: Exception) {
                throw AiFehler(fehlerCode, "Ungültige Adresse: $adresse")
            }
            try {
                c.instanceFollowRedirects = false
                c.connectTimeout = verbinden
                c.readTimeout = lesen
                browserKopf(c)
                val status = c.responseCode
                if (status in 300..399) {
                    val ziel = c.getHeaderField("Location") ?: throw AiFehler(fehlerCode, "Weiterleitung ohne Ziel")
                    adresse = URL(URL(adresse), ziel).toString()
                    return@repeat
                }
                if (status !in 200..299) throw AiFehler(fehlerCode, "Seite nicht ladbar (HTTP $status)")
                val bytes = c.inputStream.use { it.readBytes() }
                return adresse to String(bytes, zeichensatz(c.contentType, bytes))
            } catch (e: AiFehler) {
                throw e
            } catch (e: java.net.SocketTimeoutException) {
                throw AiFehler("E301", "Seite antwortet nicht rechtzeitig (Zeitüberschreitung)")
            } catch (e: IOException) {
                throw AiFehler("E300", "Keine Verbindung (${e.javaClass.simpleName})")
            } finally {
                c.disconnect()
            }
        }
        throw AiFehler(fehlerCode, "Zu viele Weiterleitungen")
    }

    /** Typische Kopfzeilen eines mobilen Browsers – manche Seiten blocken sonst (HTTP 403). */
    private fun browserKopf(c: HttpURLConnection) {
        c.setRequestProperty("User-Agent", UA)
        c.setRequestProperty("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,application/rss+xml,*/*;q=0.8")
        c.setRequestProperty("Accept-Language", "de-DE,de;q=0.9,en;q=0.5")
        c.setRequestProperty("Upgrade-Insecure-Requests", "1")
        c.setRequestProperty("Sec-Fetch-Dest", "document")
        c.setRequestProperty("Sec-Fetch-Mode", "navigate")
        c.setRequestProperty("Sec-Fetch-Site", "none")
        c.setRequestProperty("Cache-Control", "no-cache")
    }

    private val SPERRE = setOf(401, 403, 429, 503)

    /** Seiten, die einfache Abrufe sperren (403/401/429/503) – Bilder kommen dann über den unsichtbaren Browser. */
    val gesperrt: MutableSet<String> = java.util.concurrent.ConcurrentHashMap.newKeySet()

    /** Lädt nur den Anfang einer Seite (für Vorschaubilder). */
    fun kopf(url: String, maxBytes: Int = 80_000): String? {
        var adresse = url
        repeat(5) {
            val c = try {
                URL(adresse).openConnection() as HttpURLConnection
            } catch (_: Exception) {
                return null
            }
            try {
                c.instanceFollowRedirects = false
                c.connectTimeout = 10_000
                c.readTimeout = 15_000
                browserKopf(c)
                val status = c.responseCode
                if (status in 300..399) {
                    val ziel = c.getHeaderField("Location") ?: return null
                    adresse = URL(URL(adresse), ziel).toString()
                    return@repeat
                }
                if (status in SPERRE) {
                    URL(adresse).host?.let { gesperrt.add(it.removePrefix("www.")) }
                }
                if (status !in 200..299) return null
                val puffer = ByteArray(maxBytes)
                var n = 0
                c.inputStream.use { ein ->
                    while (n < maxBytes) {
                        val r = ein.read(puffer, n, maxBytes - n)
                        if (r < 0) break
                        n += r
                    }
                }
                return String(puffer, 0, n, Charsets.UTF_8)
            } catch (_: Exception) {
                return null
            } finally {
                c.disconnect()
            }
        }
        return null
    }

    private fun zeichensatz(contentType: String?, bytes: ByteArray): Charset {
        val kopf = String(bytes, 0, minOf(bytes.size, 2000), Charsets.ISO_8859_1)
        val name = Regex("charset=([\\w-]+)", RegexOption.IGNORE_CASE).find(contentType ?: "")?.groupValues?.get(1)
            ?: Regex("(?:encoding|charset)=[\"']?([\\w-]+)", RegexOption.IGNORE_CASE).find(kopf)?.groupValues?.get(1)
        return try {
            if (name != null) Charset.forName(name) else Charsets.UTF_8
        } catch (_: Exception) {
            Charsets.UTF_8
        }
    }
}

/** Läuft das Gerät gerade im WLAN (oder per Kabel)? */
fun imWlan(ctx: android.content.Context): Boolean {
    val cm = ctx.getSystemService(android.content.Context.CONNECTIVITY_SERVICE) as android.net.ConnectivityManager
    val caps = cm.getNetworkCapabilities(cm.activeNetwork) ?: return false
    return caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_WIFI) ||
        caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_ETHERNET)
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Offline.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Offline.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Semaphore
import kotlinx.coroutines.sync.withPermit
import org.json.JSONObject

/** Offline-Lesen: Gemerkte Artikel werden samt Text gespeichert und sind ohne Netz lesbar. */
object Offline {
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val sperre = Semaphore(2)

    fun sichern(url: String) {
        if (!url.startsWith("http") || url.contains("news.google.")) return
        bereich.launch {
            sperre.withPermit {
                try {
                    val db = Db.get(App.ctx)
                    if (db.merkText(url).isNotEmpty()) return@withPermit
                    val a = ArtikelLeser.ladeOnline(url)
                    if (a.text.isBlank()) return@withPermit
                    val j = JSONObject()
                        .put("titel", a.titel).put("quelle", a.quelle).put("url", a.url)
                        .put("text", a.text).put("paywall", a.paywall).put("bild", a.bild)
                    db.setMerkText(url, j.toString())
                } catch (e: Exception) {
                    DevLog.log("E455", "Offline-Kopie nicht möglich: ${e.message}")
                    // Seite liefert keinen Text (nicht nur kein Netz): nicht bei jedem Start erneut versuchen
                    if (e is AiFehler && e.code !in setOf("E300", "E301")) {
                        try {
                            Db.get(App.ctx).setMerkText(url, "-")
                        } catch (_: Exception) {
                        }
                    }
                }
            }
        }
    }

    /** Fehlende Kopien nachholen (z. B. nach dem Update auf 2.5). */
    fun nachholen() {
        bereich.launch {
            try {
                Db.get(App.ctx).merkOhneText().take(30).forEach { sichern(it) }
            } catch (_: Exception) {
            }
        }
    }

    fun kopie(url: String): ArtikelText? = try {
        val roh = Db.get(App.ctx).merkText(url)
        if (roh.isBlank() || roh == "-") null else {
            val j = JSONObject(roh)
            ArtikelText(
                j.optString("titel"), j.optString("quelle"), j.optString("url", url), j.optString("text"),
                j.optBoolean("paywall"), j.optString("bild"), offline = true
            )
        }
    } catch (_: Exception) {
        null
    }

}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Pakete.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Pakete.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.widget.Toast
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.FilledTonalButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Überblick-Pakete im Gemerkt-Reiter: erstellen (läuft auch weiter, wenn man den Reiter verlässt),
 * Gesamtüberblick über alle Pakete und Vorlesen – als Überblick oder Artikel für Artikel.
 */
object PaketBau {
    var laeuft by mutableStateOf(false)
    var stand by mutableStateOf("")
    var fehler by mutableStateOf<String?>(null)
    var gesamtLaeuft by mutableStateOf(false)
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    fun erstellen(ctx: Context) {
        if (laeuft) return
        val c = ctx.applicationContext
        laeuft = true
        fehler = null
        stand = "Artikel werden gelesen …"
        bereich.launch {
            try {
                Ai.paketErstellen(c) { t -> bereich.launch { stand = t } }
                Toast.makeText(c, "📚 Neues Paket fertig", Toast.LENGTH_SHORT).show()
            } catch (e: Exception) {
                fehler = fehlerText(e)
            } finally {
                laeuft = false
                stand = ""
            }
        }
    }

    // ---------- Gesamtüberblick (gemerkt, bis sich die Pakete ändern) ----------
    private fun sp(c: Context) = c.getSharedPreferences("pakete", Context.MODE_PRIVATE)
    private fun signatur(p: List<Paket>) = p.joinToString(",") { it.id.toString() }

    fun gesamtGespeichert(c: Context, p: List<Paket>): String? {
        val s = sp(c)
        return if (s.getString("sig", "") == signatur(p)) s.getString("text", null) else null
    }

    fun gesamtVorlesen(ctx: Context, pakete: List<Paket>) {
        val c = ctx.applicationContext
        val n = pakete.sumOf { it.artikel.size }
        gesamtGespeichert(c, pakete)?.let {
            vorlesen(c, "gesamt|" + signatur(pakete), "Gesamtüberblick · $n Artikel", it)
            return
        }
        if (gesamtLaeuft) return
        // Nur ein Paket: dessen Überblick ist schon der Gesamtüberblick
        if (pakete.size == 1) {
            vorlesen(c, "gesamt|" + signatur(pakete), "Gesamtüberblick · $n Artikel", pakete[0].text)
            return
        }
        gesamtLaeuft = true
        bereich.launch {
            try {
                val r = Ai.gesamtUeberblick(c, pakete)
                sp(c).edit().putString("sig", signatur(pakete)).putString("text", r.text).apply()
                vorlesen(c, "gesamt|" + signatur(pakete), "Gesamtüberblick · $n Artikel", r.text)
            } catch (e: Exception) {
                Toast.makeText(c, fehlerText(e), Toast.LENGTH_LONG).show()
            } finally {
                gesamtLaeuft = false
            }
        }
    }

    /** Ein Markdown-Text als ein Abschnitt. */
    fun vorlesen(c: Context, id: String, titel: String, markdown: String) {
        Sprecher.vorlesen(c, "paket|$id", titel, markdown)
    }

    /** Artikel für Artikel: kurze Ansage, dann die Kurz-Zusammenfassung. ⏩ springt zum nächsten Artikel. */
    fun einzelnVorlesen(ctx: Context, id: String, titel: String, artikel: List<PaketArtikel>) {
        val c = ctx.applicationContext
        if (artikel.isEmpty()) return
        val sb = StringBuilder()
        val starts = mutableListOf<Int>()
        artikel.forEachIndexed { i, a ->
            starts += sb.length
            sb.append("Artikel ${i + 1} von ${artikel.size}: ${a.titel.trim().trimEnd('.')}.")
            if (a.quelle.isNotBlank()) sb.append(" Quelle: ${a.quelle}.")
            sb.append("\n")
            val text = if (a.zf.isNotBlank()) Md.klartext(a.zf) else "Für diesen Artikel gibt es keine Zusammenfassung."
            sb.append(text.trim()).append("\n\n")
        }
        Sprecher.start(c, "paket|einzeln|$id", titel, sb.toString().trim(), abschnitte = starts)
    }

    /** Fehlende Kurz-Zusammenfassungen (z. B. nach Anfragelimit) beim Vorlesen nachholen. */
    fun einzelnMitNachholen(ctx: Context, id: String, titel: String, artikel: List<PaketArtikel>) {
        val c = ctx.applicationContext
        val fehlen = artikel.filter { it.zf.isBlank() }
        if (fehlen.isEmpty()) {
            einzelnVorlesen(c, id, titel, artikel)
            return
        }
        if (gesamtLaeuft) return
        gesamtLaeuft = true
        Toast.makeText(c, "${fehlen.size} Zusammenfassung(en) werden nachgeholt …", Toast.LENGTH_SHORT).show()
        bereich.launch {
            val neu = try {
                withContext(Dispatchers.IO) {
                    artikel.map { a ->
                        if (a.zf.isNotBlank()) a else try {
                            val t = ArtikelLeser.lade(a.url)
                            a.copy(zf = Ai.artikel(c, t, Einst.artikelProfil(), "kurz").text)
                        } catch (_: Exception) {
                            a
                        }
                    }
                }
            } finally {
                gesamtLaeuft = false
            }
            einzelnVorlesen(c, id, titel, neu)
        }
    }
}

private val DATUM = SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY)

/** Kopf-Karte im Gemerkt-Reiter: Paket erstellen, Gesamtüberblick und alles einzeln vorlesen. */
@Composable
fun PaketKopf(lose: Int, pakete: List<Paket>, leeren: () -> Unit) {
    val ctx = LocalContext.current
    Karte("📚 Überblick-Pakete") {
        Text(
            "Merke dir Artikel über den Tag. Ein Paket fasst bis zu 10 ungelesene davon zusammen – " +
                "sie gelten dann als gelesen und klappen mit dem Überblick in eine Karte.",
            style = MaterialTheme.typography.bodySmall
        )
        Button(
            onClick = { PaketBau.erstellen(ctx) },
            enabled = !PaketBau.laeuft && lose > 0,
            modifier = Modifier.fillMaxWidth()
        ) {
            Text(
                when {
                    PaketBau.laeuft -> PaketBau.stand.ifBlank { "Wird erstellt …" }
                    pakete.isEmpty() -> "Paket erstellen (${minOf(lose, 10)} von $lose)"
                    else -> "Weitere zusammenfassen (${minOf(lose, 10)} von $lose)"
                }
            )
        }
        if (pakete.isNotEmpty()) {
            val n = pakete.sumOf { it.artikel.size }
            Text("Alle ${pakete.size} Pakete · $n Artikel vorlesen:", style = MaterialTheme.typography.labelLarge)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                FilledTonalButton(
                    onClick = { PaketBau.gesamtVorlesen(ctx, pakete) },
                    enabled = !PaketBau.gesamtLaeuft,
                    modifier = Modifier.weight(1f)
                ) { Text(if (PaketBau.gesamtLaeuft) "Einen Moment …" else "▶ Gesamtüberblick", maxLines = 1) }
                FilledTonalButton(
                    onClick = { PaketBau.einzelnMitNachholen(ctx, "alle|" + pakete.joinToString(",") { it.id.toString() }, "Alle Artikel einzeln · $n", pakete.reversed().flatMap { it.artikel }) },
                    enabled = !PaketBau.gesamtLaeuft,
                    modifier = Modifier.weight(1f)
                ) { Text("▶ Einzeln", maxLines = 1) }
            }
        }
        if (lose > 0 && !PaketBau.laeuft) {
            TextButton(onClick = leeren) { Text("Ungelesene Liste leeren") }
        }
    }
}

/** Eine Paket-Karte: zugeklappt Kopf + Vorlese-Knöpfe, aufgeklappt Überblick und die Artikel. */
@Composable
fun PaketKarte(p: Paket, nr: Int, offen: Boolean, umschalten: () -> Unit, zeigeArtikel: (String) -> Unit) {
    val ctx = LocalContext.current
    val db = Db.get(ctx)
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier.fillMaxWidth().clickable { umschalten() }
            ) {
                Column(Modifier.weight(1f)) {
                    Text("📚 Überblick $nr", style = titelStil(), fontWeight = FontWeight.Bold)
                    Text("${DATUM.format(Date(p.ts))} · ${p.artikel.size} Artikel", style = MaterialTheme.typography.labelMedium)
                }
                Klappknopf(offen)
            }
            Aufklappen(!offen) {
                Text(
                    p.artikel.joinToString(" · ") { it.titel }, maxLines = 2, overflow = TextOverflow.Ellipsis,
                    style = MaterialTheme.typography.bodySmall
                )
            }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                FilledTonalButton(
                    onClick = { PaketBau.vorlesen(ctx, "p${p.id}", "Überblick $nr · ${p.artikel.size} Artikel", p.text) },
                    modifier = Modifier.weight(1f)
                ) { Text("▶ Überblick", maxLines = 1) }
                FilledTonalButton(
                    onClick = { PaketBau.einzelnMitNachholen(ctx, "p${p.id}", "Überblick $nr · einzeln", p.artikel) },
                    enabled = !PaketBau.gesamtLaeuft,
                    modifier = Modifier.weight(1f)
                ) { Text("▶ Einzeln", maxLines = 1) }
            }
            Aufklappen(offen) {
                Formatiert(p.text)
                TextAktionen(p.text, "Überblick $nr")
                Text("Die Artikel", style = MaterialTheme.typography.labelLarge, modifier = Modifier.padding(top = 4.dp))
                p.artikel.forEachIndexed { i, a ->
                    Column(Modifier.fillMaxWidth().clickable { zeigeArtikel(a.url) }.padding(vertical = 4.dp)) {
                        Text("${i + 1}. ${a.titel}", style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Medium)
                        Text(a.quelle + if (a.zf.isBlank()) " · noch ohne Zusammenfassung" else "", style = MaterialTheme.typography.labelSmall)
                    }
                }
                TextButton(onClick = { db.paketAufloesen(p.id) }) { Text("↩ Zurück in die Liste (wieder ungelesen)") }
            }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Region.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Region.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.PackageManager
import android.location.Geocoder
import android.location.Location
import android.location.LocationManager
import android.os.Build
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.content.ContextCompat
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import kotlinx.coroutines.withTimeoutOrNull
import org.json.JSONArray
import org.json.JSONObject
import java.net.URLEncoder
import java.util.Locale
import kotlin.coroutines.resume

/** Eine Region für den Regional-Feed mit eigenen Interessen. */
data class Region(
    val id: String,
    val name: String,
    val interessen: List<String> = emptyList(),
    val nurInteressen: Boolean = false
)

object Regionen {
    /** Vorschläge für Interessen (Assistent und Optionen). */
    val VORSCHLAEGE = listOf(
        "Verkehr", "Polizei", "Feuerwehr", "Veranstaltungen", "Politik", "Wirtschaft",
        "Sport", "Wetter", "Wohnen", "Schule", "Kultur", "Gesundheit"
    )

    private val SYMBOLE = mapOf(
        "verkehr" to "🚗", "polizei" to "🚓", "feuerwehr" to "🚒", "veranstaltung" to "🎉", "politik" to "🏛",
        "wirtschaft" to "💼", "sport" to "⚽", "wetter" to "🌦", "wohn" to "🏠", "schule" to "🏫",
        "kultur" to "🎭", "gesundheit" to "🩺", "bau" to "🏗", "job" to "💼"
    )

    fun symbol(interesse: String): String =
        SYMBOLE.entries.firstOrNull { interesse.lowercase().contains(it.key) }?.value ?: "🏷"

    fun alle(): List<Region> = try {
        val a = JSONArray(Einst.regionen.ifBlank { "[]" })
        (0 until a.length()).map { i ->
            val o = a.getJSONObject(i)
            val ia = o.optJSONArray("interessen") ?: JSONArray()
            Region(
                o.getString("id"), o.getString("name"),
                (0 until ia.length()).map { ia.getString(it) },
                o.optBoolean("nur", false)
            )
        }
    } catch (_: Exception) {
        emptyList()
    }

    private fun speichern(liste: List<Region>) {
        val a = JSONArray()
        liste.forEach { r ->
            a.put(
                JSONObject().put("id", r.id).put("name", r.name)
                    .put("interessen", JSONArray(r.interessen)).put("nur", r.nurInteressen)
            )
        }
        Einst.regionen = a.toString()
    }

    fun get(id: String): Region? = alle().firstOrNull { it.id == id }

    fun hinzufuegen(name: String, interessen: List<String> = emptyList()): Region {
        val sauber = name.trim()
        alle().firstOrNull { it.name.equals(sauber, ignoreCase = true) }?.let { return it }
        val r = Region("r" + System.currentTimeMillis().toString(36), sauber, interessen)
        speichern(alle() + r)
        return r
    }

    fun aendern(r: Region) = speichern(alle().map { if (it.id == r.id) r else it })

    fun loeschen(ctx: Context, id: String) {
        speichern(alle().filter { it.id != id })
        Db.get(ctx).regionLoeschen(id)
        if (Einst.feedWahl == id) Einst.feedWahl = ""
    }

    fun verschieben(id: String, richtung: Int) {
        val l = alle().toMutableList()
        val i = l.indexOfFirst { it.id == id }
        val j = i + richtung
        if (i < 0 || j !in l.indices) return
        val x = l[i]
        l[i] = l[j]
        l[j] = x
        speichern(l)
    }

    /** Google-News-Suchen für eine Region: allgemein + je Interesse. (Adresse, Interesse) */
    fun suchen(r: Region): List<Pair<String, String>> {
        fun url(q: String) = "https://news.google.com/rss/search?q=" + URLEncoder.encode("$q when:3d", "UTF-8") + "&hl=de&gl=DE&ceid=DE:de"
        val ort = "\"${r.name}\""
        val allgemein = if (r.nurInteressen && r.interessen.isNotEmpty()) emptyList() else listOf(url(ort) to "")
        return allgemein + r.interessen.map { url("$ort $it") to it }
    }

    /** Welches Interesse passt zu einem Artikel (Text enthält das Wort)? */
    fun interesseIn(r: Region, a: FeedArtikel): String =
        a.interesse.ifBlank { r.interessen.firstOrNull { (a.titel + " " + a.beschreibung).contains(it, ignoreCase = true) } ?: "" }

    fun hatStandortRecht(ctx: Context) =
        ContextCompat.checkSelfPermission(ctx, Manifest.permission.ACCESS_COARSE_LOCATION) == PackageManager.PERMISSION_GRANTED

    /** Ort des Handys (Stadt, sonst Kreis/Bundesland). Braucht die Standort-Erlaubnis. */
    @SuppressLint("MissingPermission")
    suspend fun ortVomStandort(ctx: Context): String? {
        if (!hatStandortRecht(ctx)) return null
        val lm = ctx.getSystemService(Context.LOCATION_SERVICE) as LocationManager
        val ort: Location? = withContext(Dispatchers.Main) {
            val bekannt = listOf(LocationManager.NETWORK_PROVIDER, LocationManager.PASSIVE_PROVIDER, LocationManager.GPS_PROVIDER)
                .mapNotNull { p -> try { lm.getLastKnownLocation(p) } catch (_: Exception) { null } }
                .maxByOrNull { it.time }
            bekannt ?: withTimeoutOrNull(15_000) {
                suspendCancellableCoroutine<Location?> { fort ->
                    try {
                        lm.getCurrentLocation(LocationManager.NETWORK_PROVIDER, null, ContextCompat.getMainExecutor(ctx)) { l ->
                            if (fort.isActive) fort.resume(l)
                        }
                    } catch (_: Exception) {
                        if (fort.isActive) fort.resume(null)
                    }
                }
            }
        }
        if (ort == null) return null
        return withContext(Dispatchers.IO) {
            try {
                @Suppress("DEPRECATION")
                val a = Geocoder(ctx, Locale.GERMANY).getFromLocation(ort.latitude, ort.longitude, 1)?.firstOrNull()
                a?.locality ?: a?.subAdminArea ?: a?.adminArea
            } catch (e: Exception) {
                DevLog.log("E470", "Ort konnte nicht bestimmt werden", e)
                null
            }
        }
    }
}

/** Live-Fortschritt beim Aktualisieren des Feeds. */
object FeedStand {
    var laeuft by mutableStateOf(false)
    var fertig by mutableIntStateOf(0)
    var gesamt by mutableIntStateOf(0)
    var neu by mutableIntStateOf(0)
    var fehler by mutableStateOf(listOf<String>())
    /** Zeitpunkt des Endes (für die kurze Erfolgsmeldung). */
    var ende by mutableLongStateOf(0L)
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/ScanWerk.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/ScanWerk.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.ColorMatrix
import android.graphics.ColorMatrixColorFilter
import android.graphics.ImageDecoder
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.PointF
import android.graphics.RectF
import android.net.Uri
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.latin.TextRecognizerOptions
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import java.io.File
import java.net.URLEncoder
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException

/** Eine erkannte Textzeile mit Rahmen (Bild-Koordinaten). */
data class ScanZeile(val text: String, val rahmen: RectF)

/** Eine Seite im Zuschnitt: Bild, Ecken (oben links, oben rechts, unten rechts, unten links) und Kontrast. */
class ScanSeite(var bild: Bitmap) {
    var ecken by mutableStateOf(ganz(bild))
    var kontrast by mutableStateOf(false)
    var version by mutableStateOf(0)

    companion object {
        fun ganz(b: Bitmap) = listOf(
            PointF(0f, 0f), PointF(b.width.toFloat(), 0f),
            PointF(b.width.toFloat(), b.height.toFloat()), PointF(0f, b.height.toFloat())
        )
    }
}

/**
 * Scans: Fotos annehmen, Texterkennung auf dem Handy (ML Kit), Artikel automatisch finden, zuschneiden/entzerren,
 * speichern und von der KI auswerten lassen. Läuft im eigenen Bereich weiter, auch wenn man die Seite verlässt.
 */
object ScanWerk {
    /** Eingehende Fotos (Dateipfade im Cache) – vom Teilen, der Kamera oder der Galerie. */
    var eingang by mutableStateOf<List<String>>(emptyList())
    var laeuft by mutableStateOf(false)
    var stand by mutableStateOf("")
    var fehler by mutableStateOf<String?>(null)
    /** Fertig ausgewerteter Scan (zum Öffnen). */
    var fertig by mutableStateOf<Long?>(null)
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    fun eingangOrdner(ctx: Context) = File(ctx.cacheDir, "scan").apply { mkdirs() }
    private fun ablage(ctx: Context) = File(ctx.filesDir, "scans").apply { mkdirs() }

    /** Geteilte/ausgewählte Bilder sofort in den Cache kopieren (die Leserechte gelten nur kurz). */
    fun kopieren(ctx: Context, uris: List<Uri>): List<String> {
        val ordner = eingangOrdner(ctx)
        return uris.mapIndexedNotNull { i, u ->
            try {
                val f = File(ordner, "eingang_${System.currentTimeMillis()}_$i.jpg")
                ctx.contentResolver.openInputStream(u)?.use { ein -> f.outputStream().use { ein.copyTo(it) } }
                if (f.length() > 0) f.absolutePath else null
            } catch (e: Exception) {
                DevLog.log("E720", "Foto konnte nicht übernommen werden", e)
                null
            }
        }
    }

    /** Bild laden – verkleinert auf höchstens [max] px, richtig gedreht (EXIF), als normales Bitmap. */
    fun laden(pfad: String, max: Int = 2400): Bitmap? = try {
        val quelle = ImageDecoder.createSource(File(pfad))
        ImageDecoder.decodeBitmap(quelle) { dec, info, _ ->
            dec.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
            val w = info.size.width
            val h = info.size.height
            val faktor = maxOf(w, h).toFloat() / max
            if (faktor > 1f) dec.setTargetSize((w / faktor).toInt().coerceAtLeast(1), (h / faktor).toInt().coerceAtLeast(1))
        }
    } catch (e: Exception) {
        DevLog.log("E720", "Foto nicht lesbar", e)
        null
    }

    fun drehen(b: Bitmap): Bitmap = Bitmap.createBitmap(b, 0, 0, b.width, b.height, Matrix().apply { postRotate(90f) }, true)

    // ---------- Texterkennung ----------
    private suspend fun erkennen(b: Bitmap): com.google.mlkit.vision.text.Text = suspendCancellableCoroutine { k ->
        val erkenner = TextRecognition.getClient(TextRecognizerOptions.DEFAULT_OPTIONS)
        erkenner.process(InputImage.fromBitmap(b, 0))
            .addOnSuccessListener { k.resume(it) }
            .addOnFailureListener { k.resumeWithException(it) }
            .addOnCompleteListener { erkenner.close() }
    }

    suspend fun zeilen(b: Bitmap): List<ScanZeile> = try {
        erkennen(b).textBlocks.flatMap { bl ->
            bl.lines.mapNotNull { l -> l.boundingBox?.let { ScanZeile(l.text, RectF(it)) } }
        }
    } catch (e: Exception) {
        DevLog.log("E721", "Texterkennung fehlgeschlagen (Google-Play-Dienste aktuell?)", e)
        emptyList()
    }

    /** Fließtext in Lesereihenfolge: Zeilen eines Blocks verbinden, Trennstriche am Zeilenende auflösen. */
    suspend fun text(b: Bitmap): String = try {
        erkennen(b).textBlocks.joinToString("\n\n") { bl ->
            val sb = StringBuilder()
            bl.lines.forEach { l ->
                val t = l.text.trim()
                if (sb.endsWith("-") && t.firstOrNull()?.isLowerCase() == true) {
                    sb.setLength(sb.length - 1)
                    sb.append(t)
                } else {
                    if (sb.isNotEmpty()) sb.append(' ')
                    sb.append(t)
                }
            }
            sb.toString()
        }
    } catch (e: Exception) {
        DevLog.log("E721", "Texterkennung fehlgeschlagen", e)
        ""
    }

    /**
     * Findet den Artikel im Bild: die größte Schrift (Überschrift) und alle Zeilen darüber/darunter in derselben Spalte,
     * bis eine große Lücke oder eine neue Überschrift kommt. Menüs, Werbung und Nachbarartikel bleiben draußen.
     */
    fun artikelRahmen(z: List<ScanZeile>, bw: Int, bh: Int): RectF? {
        val zeilen = z.filter { it.text.trim().length >= 2 && it.rahmen.height() > 4 }
        if (zeilen.size < 3) return null
        val hoehen = zeilen.map { it.rahmen.height() }.sorted()
        val median = hoehen[hoehen.size / 2]
        val titel = zeilen.filter { it.text.trim().length >= 8 }.maxByOrNull { it.rahmen.height() } ?: return null
        val titelH = titel.rahmen.height()
        val r = RectF(titel.rahmen)
        val drin = mutableSetOf(titel)
        var koerper = 0
        fun ueberlappt(a: RectF): Boolean {
            val ol = minOf(a.right, r.right) - maxOf(a.left, r.left)
            return ol > 0.3f * minOf(a.width(), r.width())
        }
        // Zeilen derselben Überschrift (mehrzeilige Titel) und nahe Zeilen in Lesereihenfolge
        var geaendert = true
        while (geaendert) {
            geaendert = false
            for (l in zeilen.sortedBy { it.rahmen.top }) {
                if (l in drin) continue
                val q = l.rahmen
                val unten = q.top - r.bottom
                val oben = r.top - q.bottom
                val passt = when {
                    // darunter: Lücke bis 4,5 Zeilen
                    q.top >= r.bottom - median && unten <= 4.5f * median && ueberlappt(q) -> {
                        // neue Überschrift nach Fließtext = nächster Artikel
                        !(koerper >= 3 && q.height() >= 0.8f * titelH && titelH > 1.6f * median)
                    }
                    // darüber: Dachzeile/Rubrik bis 2,5 Zeilen
                    q.bottom <= r.top + median && oben <= 2.5f * median && ueberlappt(q) && drin.size <= 3 -> true
                    else -> false
                }
                if (passt) {
                    drin += l
                    r.union(q)
                    if (q.height() < 1.3f * median) koerper++
                    geaendert = true
                }
            }
        }
        if (drin.size < 3) return null
        val rand = median * 0.8f
        return RectF(
            (r.left - rand).coerceAtLeast(0f), (r.top - rand).coerceAtLeast(0f),
            (r.right + rand).coerceAtMost(bw.toFloat()), (r.bottom + rand).coerceAtMost(bh.toFloat())
        )
    }

    /** Typ-Vorschlag aus dem erkannten Text. */
    fun typVorschlag(z: List<ScanZeile>): String {
        val t = z.joinToString(" ") { it.text }
        val dok = Regex(
            "sehr geehrte|mit freundlichen grüßen|rechnung|aktenzeichen|kundennummer|iban|bescheid|mahnung|vertragsnummer|zahlbar bis|steuer-?id",
            RegexOption.IGNORE_CASE
        )
        return if (dok.findAll(t).count() >= 2) "dokument" else "artikel"
    }

    /** Zuschnitt: rechteckig ausschneiden oder schräge Ecken gerade entzerren; optional lesbarer (Kontrast). */
    fun zuschneiden(s: ScanSeite): Bitmap {
        val b = s.bild
        val e = s.ecken
        val gerade = kotlin.math.abs(e[0].y - e[1].y) < 4 && kotlin.math.abs(e[3].y - e[2].y) < 4 &&
            kotlin.math.abs(e[0].x - e[3].x) < 4 && kotlin.math.abs(e[1].x - e[2].x) < 4
        val aus = if (gerade) {
            val l = minOf(e[0].x, e[3].x).toInt().coerceIn(0, b.width - 1)
            val t = minOf(e[0].y, e[1].y).toInt().coerceIn(0, b.height - 1)
            val rr = maxOf(e[1].x, e[2].x).toInt().coerceIn(l + 1, b.width)
            val bb = maxOf(e[3].y, e[2].y).toInt().coerceIn(t + 1, b.height)
            Bitmap.createBitmap(b, l, t, rr - l, bb - t)
        } else {
            fun d(a: PointF, c: PointF) = kotlin.math.hypot((a.x - c.x).toDouble(), (a.y - c.y).toDouble()).toFloat()
            val w = ((d(e[0], e[1]) + d(e[3], e[2])) / 2).toInt().coerceAtLeast(10)
            val h = ((d(e[0], e[3]) + d(e[1], e[2])) / 2).toInt().coerceAtLeast(10)
            val m = Matrix()
            m.setPolyToPoly(
                floatArrayOf(e[0].x, e[0].y, e[1].x, e[1].y, e[2].x, e[2].y, e[3].x, e[3].y), 0,
                floatArrayOf(0f, 0f, w.toFloat(), 0f, w.toFloat(), h.toFloat(), 0f, h.toFloat()), 0, 4
            )
            val ziel = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
            Canvas(ziel).drawBitmap(b, m, Paint(Paint.FILTER_BITMAP_FLAG or Paint.ANTI_ALIAS_FLAG))
            ziel
        }
        if (!s.kontrast) return aus
        // Lesbarer: mehr Kontrast, Papier heller
        val k = 1.35f
        val v = (-0.5f * k + 0.5f) * 255f + 18f
        val cm = ColorMatrix(floatArrayOf(k, 0f, 0f, 0f, v, 0f, k, 0f, 0f, v, 0f, 0f, k, 0f, v, 0f, 0f, 0f, 1f, 0f))
        val hell = Bitmap.createBitmap(aus.width, aus.height, Bitmap.Config.ARGB_8888)
        Canvas(hell).drawBitmap(aus, 0f, 0f, Paint().apply { colorFilter = ColorMatrixColorFilter(cm) })
        return hell
    }

    /** Alles fertig: zuschneiden, speichern, Text erkennen, auswerten. Ergebnis landet in [fertig]. */
    fun auswerten(ctx: Context, seiten: List<ScanSeite>, typ: String) {
        if (laeuft) return
        val c = ctx.applicationContext
        laeuft = true
        fehler = null
        fertig = null
        stand = "Fotos werden zugeschnitten …"
        bereich.launch {
            try {
                val ts = System.currentTimeMillis()
                val pfade = mutableListOf<String>()
                val texte = mutableListOf<String>()
                seiten.forEachIndexed { i, s ->
                    stand = if (seiten.size > 1) "Seite ${i + 1} von ${seiten.size}: Text wird erkannt …" else "Text wird erkannt …"
                    val bmp = withContext(Dispatchers.Default) { zuschneiden(s) }
                    val datei = File(ablage(c), "scan_${ts}_$i.jpg")
                    withContext(Dispatchers.IO) {
                        // gespeichert wird verkleinert (spart Platz), erkannt wird in voller Schärfe
                        val faktor = maxOf(bmp.width, bmp.height) / 1800f
                        val klein = if (faktor > 1f) Bitmap.createScaledBitmap(bmp, (bmp.width / faktor).toInt(), (bmp.height / faktor).toInt(), true) else bmp
                        datei.outputStream().use { klein.compress(Bitmap.CompressFormat.JPEG, 85, it) }
                    }
                    pfade += datei.absolutePath
                    texte += text(bmp)
                }
                val text = texte.joinToString("\n\n").trim()
                if (text.length < 40) {
                    pfade.forEach { File(it).delete() }
                    throw AiFehler("E722", "Kaum Text erkannt – Foto gerader, näher und bei gutem Licht aufnehmen.")
                }
                stand = "KI fasst zusammen …"
                val a = Ai.scanAuswerten(text, typ)
                val id = Db.get(c).scanSpeichern(
                    Scan(0, ts, a.typ, a.titel, a.quelle, a.datum, text, a.zf, pfade, emptyList(), a.fristen)
                )
                eingang = emptyList()
                eingangOrdner(c).listFiles()?.forEach { it.delete() }
                fertig = id
            } catch (e: Exception) {
                fehler = fehlerText(e)
                DevLog.log(if (e is AiFehler) e.code else "E723", "Scan-Auswertung fehlgeschlagen", e)
            } finally {
                laeuft = false
                stand = ""
            }
        }
    }

    /** Google News nach dem Titel durchsuchen (kostenlos, ohne KI) – bis zu 3 Funde. */
    suspend fun onlineSuchen(titel: String, quelle: String): List<ScanFund> = withContext(Dispatchers.IO) {
        val worte = titel.replace(Regex("[\"„“”«»]"), " ").trim().take(140)
        val q = URLEncoder.encode(worte, "UTF-8")
        val (_, xml) = Net.get("https://news.google.com/rss/search?q=$q&hl=de&gl=DE&ceid=DE:de", "E724", geduldig = false)
        val liste = Feeds.parse(xml, "Google News").second
        // Gleiche Quelle wie auf dem Foto zuerst
        liste.sortedByDescending { quelle.isNotBlank() && (it.herkunft + it.titel).contains(quelle, ignoreCase = true) }
            .take(3)
            .map { ScanFund(it.titel, it.link, it.herkunft.ifBlank { it.quelle }, it.ts) }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/SendeHelfer.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/SendeHelfer.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.accessibilityservice.AccessibilityService
import android.content.ComponentName
import android.content.Context
import android.os.Bundle
import android.provider.ContactsContract
import android.provider.Settings
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo
import org.json.JSONObject

/** Auftrag für den Sende-Helfer: in [pkg] Text einsetzen und ggf. senden. */
class SendeAuftrag(val pkg: String, val text: String, val senden: Boolean, val bis: Long, val schonImFeld: Boolean = false)

/**
 * Bedienungshilfe „AI Snip Sende-Helfer“: setzt deinen Text im Messenger ins Eingabefeld und drückt auf Wunsch Senden.
 * Arbeitet nur, wenn du in AI Snip gerade auf Senden getippt hast (Auftrag, 15 Sekunden gültig).
 */
class SendeHelfer : AccessibilityService() {

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        val a = auftrag ?: return
        if (System.currentTimeMillis() > a.bis) {
            auftrag = null
            return
        }
        if (event?.packageName?.toString() != a.pkg) return
        val wurzel = rootInActiveWindow ?: return
        try {
            val feld = finde(wurzel) { it.isEditable && it.isVisibleToUser } ?: return
            if (!a.schonImFeld) {
                val daten = Bundle().apply { putCharSequence(AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE, a.text) }
                if (!feld.performAction(AccessibilityNodeInfo.ACTION_SET_TEXT, daten)) return
            } else if ((feld.text?.toString() ?: "").isBlank()) {
                return // wa.me hat den Text noch nicht eingesetzt
            }
            if (a.senden) {
                val knopf = finde(wurzel) { n ->
                    n.isVisibleToUser && (n.isClickable || n.parent?.isClickable == true) && istSenden(n)
                } ?: return // Senden-Knopf erscheint oft erst nach dem Einsetzen – nächstes Ereignis abwarten
                val ziel = if (knopf.isClickable) knopf else knopf.parent
                if (ziel?.performAction(AccessibilityNodeInfo.ACTION_CLICK) == true) auftrag = null
            } else {
                auftrag = null
            }
        } catch (e: Exception) {
            DevLog.log("E122", "Sende-Helfer: Fehler", e)
        }
    }

    override fun onInterrupt() {}

    private fun istSenden(n: AccessibilityNodeInfo): Boolean {
        val id = n.viewIdResourceName ?: ""
        val text = (n.contentDescription ?: n.text ?: "").toString().trim().lowercase()
        return id.endsWith(":id/send") || id.endsWith(":id/send_button") || id.endsWith(":id/chat_send") ||
            text == "senden" || text == "send" || text == "nachricht senden" || text == "send message" || text == "sende"
    }

    private fun finde(n: AccessibilityNodeInfo?, passt: (AccessibilityNodeInfo) -> Boolean): AccessibilityNodeInfo? {
        if (n == null) return null
        if (passt(n)) return n
        for (i in 0 until n.childCount) {
            val treffer = finde(n.getChild(i), passt)
            if (treffer != null) return treffer
        }
        return null
    }

    companion object {
        @Volatile
        var auftrag: SendeAuftrag? = null

        /** Stufen je App: "aus", "einfuegen", "senden". */
        fun stufe(pkg: String): String = try {
            JSONObject(Einst.autoSenden.ifBlank { "{}" }).optString(pkg, "aus")
        } catch (_: Exception) {
            "aus"
        }

        fun setzeStufe(pkg: String, wert: String) {
            val j = try {
                JSONObject(Einst.autoSenden.ifBlank { "{}" })
            } catch (_: Exception) {
                JSONObject()
            }
            j.put(pkg, wert)
            Einst.autoSenden = j.toString()
        }

        /** Ist die Bedienungshilfe in den Android-Einstellungen eingeschaltet? */
        fun aktiv(ctx: Context): Boolean {
            val liste = Settings.Secure.getString(ctx.contentResolver, Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES) ?: return false
            val ich = ComponentName(ctx, SendeHelfer::class.java)
            return liste.split(':').any { ComponentName.unflattenFromString(it) == ich }
        }
    }
}

/** Telefonnummer aus den Kontakten (für WhatsApp mit Text im Eingabefeld). Braucht die Kontakte-Erlaubnis. */
fun nummerAusKontakten(ctx: Context, name: String): String? = try {
    ctx.contentResolver.query(
        ContactsContract.CommonDataKinds.Phone.CONTENT_URI,
        arrayOf(ContactsContract.CommonDataKinds.Phone.NUMBER),
        "${ContactsContract.CommonDataKinds.Phone.DISPLAY_NAME} = ?",
        arrayOf(name), null
    )?.use { c -> if (c.moveToFirst()) c.getString(0) else null }
} catch (_: Exception) {
    null
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/SnipKarte.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/SnipKarte.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.Shader
import android.graphics.Typeface
import android.text.StaticLayout
import android.text.TextPaint
import android.text.TextUtils
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Erzeugt die gestaltete „Snip-Karte“ als Bild. */
object SnipKarte {

    fun bereinigen(text: String): String = text
        .replace("**", "")
        .replace(Regex("(?m)^#+\\s*"), "")
        .replace(Regex("(?m)^\\s*[-*]\\s+"), "• ")
        .replace(Regex("\n{3,}"), "\n\n")
        .trim()

    private fun layout(text: CharSequence, paint: TextPaint, breite: Int, maxZeilen: Int, abstand: Float): StaticLayout =
        StaticLayout.Builder.obtain(text, 0, text.length, paint, breite)
            .setLineSpacing(0f, abstand)
            .setMaxLines(maxZeilen.coerceAtLeast(1))
            .setEllipsize(TextUtils.TruncateAt.END)
            .build()

    /** Ganzer Text ohne Kürzung. */
    private fun layoutGanz(text: CharSequence, paint: TextPaint, breite: Int, abstand: Float): StaticLayout =
        StaticLayout.Builder.obtain(text, 0, text.length, paint, breite)
            .setLineSpacing(0f, abstand)
            .build()

    private fun zeichneZugeschnitten(c: Canvas, b: Bitmap, ziel: Rect) {
        val sr = b.width.toFloat() / b.height
        val zr = ziel.width().toFloat() / ziel.height()
        val src = if (sr > zr) {
            val nw = (b.height * zr).toInt()
            val x = (b.width - nw) / 2
            Rect(x, 0, x + nw, b.height)
        } else {
            val nh = (b.width / zr).toInt()
            val y = (b.height - nh) / 2
            Rect(0, y, b.width, y + nh)
        }
        c.drawBitmap(b, src, ziel, Paint(Paint.FILTER_BITMAP_FLAG))
    }

    suspend fun erstelle(
        titel: String,
        quelle: String,
        text: String,
        foto: Bitmap?,
        format: String,
        stil: String
    ): Bitmap = withContext(Dispatchers.Default) {
        val w = 1080
        val grundH = if (format == "status") 1920 else 1350
        val akzent = AKZENTE[Einst.akzent.coerceIn(AKZENTE.indices)].toArgb()
        val (hg, schrift, neben) = when (stil) {
            "hell" -> Triple(0xFFFAFAFA.toInt(), 0xFF111111.toInt(), 0xFF555555.toInt())
            "akzent" -> Triple(akzent, 0xFFFFFFFF.toInt(), 0xDDFFFFFF.toInt())
            else -> Triple(0xFF121212.toInt(), 0xFFFFFFFF.toInt(), 0xFFB0B0B0.toInt())
        }
        val hervor = if (stil == "akzent") 0xFFFFFFFF.toInt() else akzent
        val rand = 64
        val breite = w - 2 * rand
        val abstand = 1.22f
        val inhalt = Md.spanned(text)

        val tp = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
            color = schrift; textSize = 62f; typeface = Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
        }
        val tl = layout(titel, tp, breite, 4, 1.08f)
        val sp = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { color = schrift; textSize = 39f }

        // Der ganze Text soll auf die Karte: erst Schrift etwas kleiner, dann Foto kleiner, zuletzt wird die Karte länger
        var bildAnteil = if (format == "status") 0.36f else 0.38f
        var sl = layoutGanz(inhalt, sp, breite, abstand)
        fun benoetigt(bildH: Int) = bildH + 56f + 30f + tl.height + 34f + 44f + sl.height + 130f
        while (benoetigt((grundH * bildAnteil).toInt()) > grundH) {
            when {
                sp.textSize > 32f -> sp.textSize -= 1.5f
                bildAnteil > 0.22f -> bildAnteil -= 0.03f
                else -> break
            }
            sl = layoutGanz(inhalt, sp, breite, abstand)
        }
        val bildH = (grundH * bildAnteil).toInt()
        val h = maxOf(grundH, kotlin.math.ceil(benoetigt(bildH)).toInt())

        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        c.drawColor(hg)

        // Bildbereich
        val bildRect = Rect(0, 0, w, bildH)
        if (foto != null) {
            zeichneZugeschnitten(c, foto, bildRect)
        } else {
            val f = quellFarbe(quelle).toArgb()
            val p = Paint().apply {
                shader = LinearGradient(0f, 0f, w.toFloat(), bildH.toFloat(), f, 0xFF101010.toInt(), Shader.TileMode.CLAMP)
            }
            c.drawRect(bildRect, p)
            val emoji = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { textSize = 190f; textAlign = Paint.Align.CENTER }
            c.drawText(themenSymbol(titel), w / 2f, bildH / 2f + 65f, emoji)
        }

        var y = bildH + 56f

        // Quelle + Datum
        val kopf = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
            color = hervor; textSize = 34f; typeface = Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
            letterSpacing = 0.06f
        }
        val datum = SimpleDateFormat("dd.MM.yyyy", Locale.GERMANY).format(Date())
        val kopfText = (if (quelle.isNotBlank()) quelle.uppercase() + "  ·  " else "") + datum
        c.drawText(kopfText, rand.toFloat(), y, kopf)
        y += 30f

        // Überschrift
        c.save(); c.translate(rand.toFloat(), y); tl.draw(c); c.restore()
        y += tl.height + 34f

        // Trennlinie
        c.drawRect(rand.toFloat(), y, rand + 140f, y + 7f, Paint().apply { color = hervor })
        y += 44f

        // Zusammenfassung (vollständig)
        c.save(); c.translate(rand.toFloat(), y); sl.draw(c); c.restore()

        // Fußzeile
        val fuss = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { color = neben; textSize = 30f }
        c.drawText("✂  Zusammengefasst mit AI Snip", rand.toFloat(), h - 60f, fuss)

        bmp
    }
}

/** Dialog mit Vorschau: Format, Stil, Foto an/aus – dann teilen. */
@Composable
fun KartenDialog(titel: String, quelle: String, url: String, bildUrl: String, text: String, onClose: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var format by remember { mutableStateOf(Einst.kartenFormat) }
    var stil by remember { mutableStateOf(Einst.kartenStil) }
    var mitFoto by remember { mutableStateOf(Einst.kartenFoto) }
    var vorschau by remember { mutableStateOf<Bitmap?>(null) }
    var foto by remember { mutableStateOf<Bitmap?>(null) }
    var fotoGeladen by remember { mutableStateOf(false) }
    val fotoMoeglich = bildUrl.startsWith("http")

    LaunchedEffect(format, stil, mitFoto) {
        vorschau = null
        if (mitFoto && fotoMoeglich && !fotoGeladen) {
            foto = ladeBitmap(ctx, bildUrl)
            fotoGeladen = true
        }
        vorschau = try {
            SnipKarte.erstelle(titel, quelle, text, if (mitFoto) foto else null, format, stil)
        } catch (e: Exception) {
            DevLog.log("E490", "Karte konnte nicht erstellt werden", e)
            null
        }
    }

    AlertDialog(
        onDismissRequest = onClose,
        title = { Text("Als Karte teilen") },
        text = {
            Column(Modifier.verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Chips(listOf("chat" to "Chat (4:5)", "status" to "Status (9:16)"), format) {
                    format = it
                    Einst.kartenFormat = it
                }
                Chips(listOf("dunkel" to "Dunkel", "hell" to "Hell", "akzent" to "Akzentfarbe"), stil) {
                    stil = it
                    Einst.kartenStil = it
                }
                if (fotoMoeglich) {
                    Schalter("Mit Foto", mitFoto) {
                        mitFoto = it
                        Einst.kartenFoto = it
                    }
                }
                val v = vorschau
                if (v != null) {
                    Image(
                        bitmap = v.asImageBitmap(), contentDescription = "Vorschau",
                        contentScale = ContentScale.Fit,
                        modifier = Modifier.fillMaxWidth().aspectRatio(v.width.toFloat() / v.height)
                    )
                    if (v.height > (if (format == "status") 1920 else 1350)) {
                        Text("Langer Text: Die Karte ist länger als das Format, damit alles draufpasst.", style = MaterialTheme.typography.bodySmall)
                    }
                } else {
                    Box(Modifier.fillMaxWidth().height(120.dp), contentAlignment = Alignment.Center) {
                        CircularProgressIndicator()
                    }
                }
                Text("Mit dem Bild wird die Überschrift und der Link zum Artikel gesendet.", style = MaterialTheme.typography.bodySmall)
            }
        },
        confirmButton = {
            Button(onClick = {
                val v = vorschau
                if (v != null) {
                    scope.launch {
                        teileBild(ctx, v, if (url.isNotBlank()) "$titel\n$url" else titel, png = true)
                        onClose()
                    }
                }
            }, enabled = vorschau != null) { Text("Teilen") }
        },
        dismissButton = { TextButton(onClick = onClose) { Text("Abbrechen") } }
    )
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/SnipTile.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/SnipTile.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.PendingIntent
import android.content.Intent
import android.os.Build
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService

class SnipTile : TileService() {

    override fun onStartListening() {
        qsTile?.let {
            it.state = Tile.STATE_INACTIVE
            it.label = "AI Snip"
            it.updateTile()
        }
    }

    override fun onClick() {
        val i = Intent(this, MainActivity::class.java)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
            .putExtra("schnell", true)
        try {
            if (Build.VERSION.SDK_INT >= 34) {
                val pi = PendingIntent.getActivity(this, 1, i, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
                startActivityAndCollapse(pi)
            } else {
                @Suppress("DEPRECATION")
                startActivityAndCollapse(i)
            }
        } catch (e: Exception) {
            DevLog.log("E800", "Schnellkachel konnte die App nicht öffnen", e)
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Sprecher.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Sprecher.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.Manifest
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.IntentFilter
import android.graphics.Bitmap
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.MediaPlayer
import android.net.Uri
import android.support.v4.media.MediaMetadataCompat
import android.support.v4.media.session.MediaSessionCompat
import android.support.v4.media.session.PlaybackStateCompat
import android.view.Surface
import android.widget.Toast
import androidx.media.app.NotificationCompat.MediaStyle as MedienStil
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import android.speech.tts.Voice
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.app.ServiceCompat
import androidx.core.content.ContextCompat
import java.util.Locale
import androidx.media3.common.C
import androidx.media3.common.MediaItem
import androidx.media3.common.MimeTypes
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.common.TrackSelectionOverride
import androidx.media3.common.Tracks
import androidx.media3.common.VideoSize
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.DefaultHttpDataSource
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory

/** Was gerade abgespielt wird: Handy-Stimme, KI-Stimme oder ein Video. */
enum class Modus { GERAET, KI, VIDEO }

/**
 * Vorlesen und Video-Wiedergabe mit einer gemeinsamen Steuerung:
 * Satz-Markierung, Springen, Tempo, Stimme, Hintergrund, Sperrbildschirm und Kopfhörer.
 */
@androidx.annotation.OptIn(UnstableApi::class)
object Sprecher {
    private var tts: TextToSpeech? = null
    private var bereit = false
    private var wartend: ((TextToSpeech) -> Unit)? = null
    private var app: Context? = null
    private var klar = ""

    var textId by mutableStateOf<String?>(null)
    var titel = ""
    var saetze by mutableStateOf<List<IntRange>>(emptyList())
    var index by mutableIntStateOf(0)
    var spricht by mutableStateOf(false)
    /** Text scrollt mit, bis der Nutzer selbst scrollt. */
    var folgen by mutableStateOf(true)
    var bild: Bitmap? = null
    var modus by mutableStateOf(Modus.GERAET)
    /** KI-Stimme wird erzeugt bzw. Video puffert. */
    var laedt by mutableStateOf(false)

    // ---------- Video ----------
    var videoSeite by mutableStateOf("")
    var videoBreite by mutableIntStateOf(16)
    var videoHoehe by mutableIntStateOf(9)
    var videoFehler by mutableStateOf<String?>(null)
    var posMs by mutableLongStateOf(0L)
    var dauerMs by mutableLongStateOf(0L)
    /** Im Vollbild ausgeblendete Steuerleiste. */
    var leisteAus by mutableStateOf(false)
    private var flaecheAktuell: Surface? = null
    /** Verfügbare Auflösungen (Zeilen, absteigend) und gewählte Stufe (0 = Auto). */
    var qualitaeten by mutableStateOf<List<Int>>(emptyList())
    var qualitaet by mutableIntStateOf(0)
    /** Tatsächlich laufende Auflösung (Zeilen). */
    var aktuelleP by mutableIntStateOf(0)
    /** ✕ gedrückt: Leiste gleitet weg, Ton klingt aus. */
    var schliesst by mutableStateOf(false)
    private var standardGesetzt = false
    private var exo: ExoPlayer? = null

    private var player: MediaPlayer? = null
    private var probePlayer: MediaPlayer? = null
    private var bloecke: List<IntRange> = emptyList()
    private var blockNr = -1
    private var pausiertBei = -1
    private var generation = 0
    private var tickJob: Job? = null
    private var erzeugJob: Job? = null

    private var session: MediaSessionCompat? = null
    private var fokus: AudioFocusRequest? = null
    private var laermAktiv = false
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    private val laerm = object : BroadcastReceiver() {
        override fun onReceive(c: Context, i: Intent) {
            if (i.action == AudioManager.ACTION_AUDIO_BECOMING_NOISY) pause()
        }
    }

    fun bereich(): IntRange? = if (modus == Modus.VIDEO) null else saetze.getOrNull(index)

    private fun teile(s: String): List<IntRange> {
        val out = mutableListOf<IntRange>()
        var start = 0
        for (m in Regex("[.!?…:](?=\\s)|\\n").findAll(s)) {
            val ende = if (s[m.range.first] == '\n') m.range.first else m.range.first + 1
            if (ende > start && s.substring(start, ende).isNotBlank()) out += start until ende
            start = m.range.last + 1
        }
        if (start < s.length && s.substring(start).isNotBlank()) out += start until s.length
        return out.map { r ->
            var a = r.first
            while (a <= r.last && s[a].isWhitespace()) a++
            a..r.last
        }.filter { it.first <= it.last }
    }

    private fun mitTts(ctx: Context, aktion: (TextToSpeech) -> Unit) {
        app = ctx.applicationContext
        val t = tts
        if (t != null && bereit) {
            aktion(t)
            return
        }
        wartend = aktion
        if (t != null) return
        tts = TextToSpeech(ctx.applicationContext) { status ->
            bereit = status == TextToSpeech.SUCCESS
            val neu = tts
            if (bereit && neu != null) {
                neu.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                    override fun onStart(utteranceId: String?) {
                        if (modus != Modus.GERAET) return
                        utteranceId?.toIntOrNull()?.let {
                            index = it
                            bereich.launch {
                                sitzungAktualisieren()
                                app?.let { c -> VorleseService.aktualisieren(c) }
                            }
                        }
                    }

                    override fun onDone(utteranceId: String?) {
                        if (modus != Modus.GERAET) return
                        if (utteranceId?.toIntOrNull() == saetze.lastIndex) {
                            spricht = false
                            index = 0
                            bereich.launch {
                                audioAus()
                                sitzungAktualisieren()
                                app?.let { VorleseService.aktualisieren(it) }
                            }
                        }
                    }

                    @Deprecated("Deprecated in Java")
                    override fun onError(utteranceId: String?) {
                        spricht = false
                        DevLog.log("E470", "Fehler der Sprachausgabe")
                    }
                })
                wartend?.invoke(neu)
                wartend = null
            } else {
                DevLog.log("E470", "Sprachausgabe nicht verfügbar (Status $status) – ist eine Sprachausgabe installiert?")
                tts = null
            }
        }
    }

    /** Erst Stimme/Sprache setzen, dann das Tempo – manche Engines setzen das Tempo beim Stimmwechsel zurück. */
    private fun einstellen(t: TextToSpeech) {
        val gewuenscht = Einst.stimme
        val v = if (gewuenscht.isNotEmpty()) t.voices?.firstOrNull { it.name == gewuenscht } else null
        if (v != null) {
            if (t.voice?.name != v.name) t.voice = v
        } else {
            t.language = if (Einst.sprache.startsWith("Deutsch", ignoreCase = true)) Locale.GERMAN else Locale.getDefault()
        }
        t.setSpeechRate(Einst.tempo)
        t.setPitch(1f)
    }

    /** Startet oder setzt fort (bei gleichem Text an der aktuellen Stelle). */
    /** Satznummern, an denen ein neuer Abschnitt beginnt (⏩/⏪ springen dann abschnittsweise). */
    private var abschnittSaetze: List<Int> = emptyList()

    /** Markdown vorlesen – lässt „Auf einen Blick“ auf Wunsch aus (Hervorhebung bleibt passend). */
    fun vorlesen(ctx: Context, id: String, titel: String, markdown: String, bildUrl: String = "") {
        val bl = Md.bloecke(markdown)
        val ab = if (Einst.blickUeberspringen) Md.nachBlick(bl) else 0
        start(ctx, id, titel, Md.klartext(bl), bildUrl, abOffset = ab)
    }

    fun start(
        ctx: Context, id: String, titel: String, klartext: String, bildUrl: String = "",
        abschnitte: List<Int> = emptyList(), abOffset: Int = 0
    ) {
        if (textId != id) {
            allesStoppen()
            textId = id
            this.titel = titel
            klar = klartext
            saetze = teile(klartext)
            abschnittSaetze = abschnitte.map { off -> saetze.indexOfFirst { off <= it.last }.let { if (it < 0) saetze.lastIndex else it } }
                .filter { it >= 0 }.distinct().sorted()
            index = if (abOffset > 0) saetze.indexOfFirst { abOffset <= it.last }.coerceAtLeast(0) else 0
            pausiertBei = -1
            bild = null
            modus = if (KiStimme.aktiv()) Modus.KI else Modus.GERAET
            bloecke = if (modus == Modus.KI) KiStimme.bloecke(saetze) else emptyList()
            bildLaden(ctx, bildUrl)
        }
        folgen = Einst.mitscrollen
        if (modus == Modus.KI && pausiertBei == index && player != null) weiter(ctx) else abspielen(ctx, index)
    }

    private fun bildLaden(ctx: Context, bildUrl: String) {
        if (!bildUrl.startsWith("http")) return
        val app = ctx.applicationContext
        bereich.launch {
            bild = ladeBitmap(app, bildUrl)
            sitzungAktualisieren()
            VorleseService.aktualisieren(app)
        }
    }

    fun abspielen(ctx: Context, ab: Int) {
        when (modus) {
            Modus.VIDEO -> weiter(ctx)
            Modus.KI -> kiAbspielen(ctx, ab)
            Modus.GERAET -> geraetAbspielen(ctx, ab)
        }
    }

    private fun geraetAbspielen(ctx: Context, ab: Int) {
        if (saetze.isEmpty()) return
        val start = ab.coerceIn(0, saetze.lastIndex)
        index = start
        spricht = true
        audioAn(ctx)
        mitTts(ctx) { t ->
            t.stop()
            einstellen(t)
            t.setAudioAttributes(
                AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build()
            )
            for (i in start..saetze.lastIndex) {
                t.speak(
                    klar.substring(saetze[i].first, saetze[i].last + 1),
                    if (i == start) TextToSpeech.QUEUE_FLUSH else TextToSpeech.QUEUE_ADD, null, i.toString()
                )
            }
        }
        sitzungAktualisieren()
        VorleseService.start(ctx)
    }

    // ---------- KI-Stimme ----------

    private fun blockText(b: Int): String {
        val blk = bloecke[b]
        return klar.substring(saetze[blk.first].first, saetze[blk.last].last + 1)
    }

    private fun kiAbspielen(ctx: Context, ab: Int) {
        if (saetze.isEmpty() || bloecke.isEmpty()) return
        val c = ctx.applicationContext
        val start = ab.coerceIn(0, saetze.lastIndex)
        val b = bloecke.indexOfFirst { start in it }.coerceAtLeast(0)
        index = start
        spricht = true
        audioAn(c)
        playerFreigeben()
        val gen = ++generation
        laedt = true
        erzeugJob?.cancel()
        erzeugJob = bereich.launch {
            val datei = try {
                withContext(Dispatchers.IO) { KiStimme.datei(c, blockText(b)) }
            } catch (e: Exception) {
                if (gen == generation) {
                    laedt = false
                    val text = if (e is AiFehler) "${e.code}: ${e.message}" else "E486: ${e.javaClass.simpleName}"
                    DevLog.log("E486", "KI-Stimme ausgefallen – Handy-Stimme übernimmt ($text)")
                    Toast.makeText(c, "KI-Stimme nicht verfügbar ($text) – die Handy-Stimme liest weiter", Toast.LENGTH_LONG).show()
                    modus = Modus.GERAET
                    if (spricht) geraetAbspielen(c, index)
                }
                return@launch
            }
            if (gen != generation) return@launch
            laedt = false
            if (!spricht) return@launch
            try {
                val mp = MediaPlayer()
                mp.setAudioAttributes(
                    AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build()
                )
                mp.setDataSource(datei.absolutePath)
                mp.prepare()
                val blk = bloecke[b]
                val von = saetze[blk.first].first
                val bis = saetze[blk.last].last
                if (index > blk.first && bis > von && mp.duration > 0) {
                    val anteil = (saetze[index].first - von).toFloat() / (bis - von)
                    mp.seekTo((anteil * mp.duration).toInt())
                }
                mp.setOnCompletionListener {
                    if (gen == generation) naechsterBlock(c, b)
                }
                mp.setOnErrorListener { _, _, _ ->
                    DevLog.log("E486", "KI-Audio nicht abspielbar")
                    true
                }
                player = mp
                blockNr = b
                mp.start()
                tempoAnwenden(mp)
                tick(gen)
            } catch (e: Exception) {
                DevLog.log("E486", "KI-Audio nicht abspielbar", e)
                modus = Modus.GERAET
                geraetAbspielen(c, index)
                return@launch
            }
            // Nächsten Abschnitt schon im Hintergrund erzeugen
            if (b + 1 < bloecke.size) {
                launch(Dispatchers.IO) {
                    try {
                        KiStimme.datei(c, blockText(b + 1))
                    } catch (_: Exception) {
                    }
                }
            }
        }
        sitzungAktualisieren()
        VorleseService.start(c)
    }

    private fun naechsterBlock(c: Context, b: Int) {
        if (b + 1 < bloecke.size) {
            kiAbspielen(c, bloecke[b + 1].first)
        } else {
            playerFreigeben()
            spricht = false
            index = 0
            pausiertBei = -1
            audioAus()
            sitzungAktualisieren()
            VorleseService.aktualisieren(c)
        }
    }

    /** Markierung folgt der KI-Stimme: Position im Audio ≈ Position im Text. */
    private fun kiIndexNachfuehren(p: MediaPlayer) {
        val blk = bloecke.getOrNull(blockNr) ?: return
        val d = p.duration
        if (d <= 0) return
        val von = saetze[blk.first].first
        val bis = saetze[blk.last].last
        val stelle = von + (p.currentPosition.toFloat() / d * (bis - von)).toInt()
        val neu = (blk.first..blk.last).firstOrNull { saetze[it].last >= stelle } ?: blk.last
        if (neu != index) {
            index = neu
            sitzungAktualisieren()
            app?.let { VorleseService.aktualisieren(it) }
        }
    }

    fun probeKi(ctx: Context, fertig: (String?) -> Unit) {
        val c = ctx.applicationContext
        bereich.launch {
            try {
                val f = withContext(Dispatchers.IO) { KiStimme.datei(c, "Hallo, so klinge ich beim Vorlesen in AI Snip.") }
                probePlayer?.release()
                val mp = MediaPlayer()
                mp.setDataSource(f.absolutePath)
                mp.prepare()
                mp.setOnCompletionListener {
                    it.release()
                    if (probePlayer === it) probePlayer = null
                }
                probePlayer = mp
                mp.start()
                fertig(null)
            } catch (e: AiFehler) {
                fertig("${e.code}: ${e.message}")
            } catch (e: Exception) {
                fertig("E486: ${e.javaClass.simpleName}")
            }
        }
    }

    // ---------- Video ----------

    private fun posSpeicher(c: Context) = c.getSharedPreferences("videopos", Context.MODE_PRIVATE)

    private fun posMerken() {
        val c = app ?: return
        if (modus != Modus.VIDEO || videoSeite.isEmpty() || !Einst.videoMerken) return
        val p = posMs
        val nahEnde = dauerMs > 0 && p > dauerMs - 15_000
        val k = videoSeite.hashCode().toString()
        posSpeicher(c).edit().apply {
            if (p < 5_000 || nahEnde) {
                remove(k)
                remove("d$k")
            } else {
                putLong(k, p)
                if (dauerMs > 0) putLong("d$k", dauerMs)
            }
        }.apply()
    }

    /** Startet ein Video (oder macht mit dem laufenden weiter). */
    fun videoStart(ctx: Context, seite: String, quelle: String, titel: String, bildUrl: String = "") {
        val c = ctx.applicationContext
        app = c
        if (modus == Modus.VIDEO && videoSeite == seite && exo != null) {
            if (!spricht) weiter(c)
            return
        }
        allesStoppen()
        modus = Modus.VIDEO
        textId = "video:$seite"
        this.titel = titel
        klar = ""
        saetze = emptyList()
        index = 0
        bild = null
        videoSeite = seite
        videoFehler = null
        posMs = if (Einst.videoMerken) posSpeicher(c).getLong(seite.hashCode().toString(), 0L) else 0L
        dauerMs = 0L
        videoBreite = 16
        videoHoehe = 9
        leisteAus = false
        bildLaden(c, bildUrl)
        val gen = ++generation
        laedt = true
        spricht = true
        audioAn(c)
        qualitaeten = emptyList()
        qualitaet = 0
        aktuelleP = 0
        standardGesetzt = false
        schliesst = false
        try {
            val http = DefaultHttpDataSource.Factory()
                .setUserAgent(Net.UA)
                .setAllowCrossProtocolRedirects(true)
                .setDefaultRequestProperties(mapOf("Referer" to seite))
            val p = ExoPlayer.Builder(c)
                .setMediaSourceFactory(DefaultMediaSourceFactory(http))
                .build()
            p.setAudioAttributes(
                androidx.media3.common.AudioAttributes.Builder().setUsage(C.USAGE_MEDIA)
                    .setContentType(C.AUDIO_CONTENT_TYPE_MOVIE).build(),
                false
            )
            p.addListener(object : Player.Listener {
                override fun onPlaybackStateChanged(state: Int) {
                    if (gen != generation) return
                    when (state) {
                        Player.STATE_BUFFERING -> laedt = true
                        Player.STATE_READY -> {
                            laedt = false
                            val d = p.duration
                            if (d > 0 && d != C.TIME_UNSET) dauerMs = d
                            sitzungAktualisieren()
                            VorleseService.aktualisieren(c)
                        }
                        Player.STATE_ENDED -> {
                            laedt = false
                            spricht = false
                            p.playWhenReady = false
                            posMs = 0L
                            posSpeicher(c).edit().remove(videoSeite.hashCode().toString()).apply()
                            audioAus()
                            sitzungAktualisieren()
                            VorleseService.aktualisieren(c)
                        }
                        else -> {}
                    }
                }

                override fun onVideoSizeChanged(videoSize: VideoSize) {
                    if (videoSize.width > 0 && videoSize.height > 0) {
                        videoBreite = videoSize.width
                        videoHoehe = videoSize.height
                        aktuelleP = minOf(videoSize.width, videoSize.height)
                    }
                }

                override fun onTracksChanged(tracks: Tracks) {
                    if (gen != generation) return
                    qualitaeten = stufen(tracks).map { it.first }.distinct().sortedDescending()
                    if (!standardGesetzt && qualitaeten.isNotEmpty()) {
                        standardGesetzt = true
                        val wunsch = if (imWlan(c)) Einst.videoQualiWlan else Einst.videoQualiMobil
                        if (wunsch > 0 && qualitaeten.size > 1) {
                            qualitaetSetzen(qualitaeten.filter { it <= wunsch }.maxOrNull() ?: qualitaeten.last())
                        }
                    }
                }

                override fun onPlayerError(error: PlaybackException) {
                    if (gen != generation) return
                    laedt = false
                    spricht = false
                    videoFehler = "Das Video lässt sich hier nicht abspielen (${error.errorCodeName})."
                    DevLog.log("E488", "Video-Wiedergabe fehlgeschlagen (${error.errorCodeName})", error)
                    audioAus()
                }
            })
            val item = MediaItem.Builder().setUri(Uri.parse(quelle))
            if (quelle.contains(".m3u8", true)) item.setMimeType(MimeTypes.APPLICATION_M3U8)
            p.setMediaItem(item.build())
            flaecheAktuell?.let { p.setVideoSurface(it) }
            val gemerkt = posMs
            if (gemerkt > 5_000) p.seekTo(gemerkt)
            p.setPlaybackSpeed(Einst.tempo)
            p.playWhenReady = true
            exo = p
            p.prepare()
            tick(gen)
        } catch (e: Exception) {
            laedt = false
            spricht = false
            videoFehler = "Das Video lässt sich hier nicht abspielen (${e.javaClass.simpleName})."
            DevLog.log("E488", "Video konnte nicht starten", e)
        }
        sitzungAktualisieren()
        // Steuerung in Benachrichtigung & Sperrbildschirm (hält auch den Ton im Hintergrund am Leben)
        if (Einst.videoBenachrichtigung) VorleseService.start(c)
    }

    private val flaechen = mutableListOf<Surface>()

    /** Eine Video-Fläche ist erschienen (die zuletzt erschienene zeigt das Bild). */
    fun flaecheDa(s: Surface) {
        flaechen.remove(s)
        flaechen.add(s)
        flaeche(s)
    }

    /**
     * Eine Video-Fläche ist verschwunden – Bild wandert ohne Lücke zur vorherigen.
     * Gibt es keine mehr, läuft nur der Ton weiter (ExoPlayer rendert dann unsichtbar weiter, ohne Ruckler).
     */
    fun flaecheWeg(s: Surface) {
        val warAktuell = flaecheAktuell == s
        flaechen.remove(s)
        if (!warAktuell) return
        val vorher = flaechen.lastOrNull()
        if (vorher != null) flaeche(vorher) else {
            flaecheAktuell = null
            try {
                exo?.clearVideoSurface(s)
            } catch (_: Exception) {
            }
        }
    }

    /** Bildfläche direkt umhängen – nie über „keine Fläche“, sonst stockt das Bild. */
    private fun flaeche(s: Surface) {
        flaecheAktuell = s
        if (modus != Modus.VIDEO) return
        try {
            exo?.setVideoSurface(s)
        } catch (_: Exception) {
        }
    }

    /** Video-Spuren als (Zeilen, Gruppe, Spur). */
    private fun stufen(tracks: Tracks): List<Triple<Int, Int, Int>> {
        val liste = mutableListOf<Triple<Int, Int, Int>>()
        tracks.groups.forEachIndexed { g, gruppe ->
            if (gruppe.type != C.TRACK_TYPE_VIDEO) return@forEachIndexed
            for (i in 0 until gruppe.length) {
                if (!gruppe.isTrackSupported(i)) continue
                val f = gruppe.getTrackFormat(i)
                val zeilen = minOf(f.width, f.height)
                if (zeilen > 0) liste.add(Triple(zeilen, g, i))
            }
        }
        return liste
    }

    /** Auflösung wechseln (0 = Auto) – an derselben Stelle, ohne Neustart. */
    fun qualitaetSetzen(zeilen: Int) {
        val p = exo ?: return
        qualitaet = zeilen
        try {
            val b = p.trackSelectionParameters.buildUpon().clearOverridesOfType(C.TRACK_TYPE_VIDEO)
            if (zeilen > 0) {
                val treffer = stufen(p.currentTracks).filter { it.first == zeilen }
                val g = treffer.firstOrNull()?.second
                if (g != null) {
                    val gruppe = p.currentTracks.groups[g].mediaTrackGroup
                    b.setOverrideForType(TrackSelectionOverride(gruppe, treffer.filter { it.second == g }.map { it.third }))
                }
            }
            p.trackSelectionParameters = b.build()
        } catch (e: Exception) {
            DevLog.log("E489", "Auflösung ließ sich nicht wechseln", e)
        }
    }

    fun suche(ms: Long) {
        val p = exo ?: return
        val ziel = if (dauerMs > 0) ms.coerceIn(0L, dauerMs - 500L) else ms.coerceAtLeast(0L)
        posMs = ziel
        try {
            p.seekTo(ziel)
        } catch (_: Exception) {
        }
        sitzungAktualisieren()
    }

    /** ✕: Leiste gleitet weg, Ton klingt in ~0,3 s aus, dann ist Schluss. */
    fun ausklingen(ctx: Context) {
        val c = ctx.applicationContext
        if (schliesst) return
        schliesst = true
        val gen = generation
        bereich.launch {
            for (i in 9 downTo 0) {
                val v = i / 10f
                try {
                    exo?.volume = v
                    if (modus == Modus.KI) player?.setVolume(v, v)
                } catch (_: Exception) {
                }
                delay(30)
            }
            if (gen == generation) beenden(c)
            schliesst = false
        }
    }

    // ---------- Gemeinsame Steuerung ----------

    private fun tempoAnwenden(p: MediaPlayer) {
        try {
            if (p.isPlaying) p.playbackParams = p.playbackParams.setSpeed(Einst.tempo)
        } catch (_: Exception) {
        }
    }

    private fun tick(gen: Int) {
        tickJob?.cancel()
        tickJob = bereich.launch {
            var n = 0
            while (gen == generation) {
                val e = exo
                if (modus == Modus.VIDEO && e != null) {
                    if (e.isPlaying) posMs = e.currentPosition
                    if (++n % 20 == 0) {
                        posMerken()
                        sitzungAktualisieren()
                    }
                }
                val p = player
                if (p != null) {
                    try {
                        if (modus == Modus.KI && p.isPlaying) {
                            kiIndexNachfuehren(p)
                        }
                    } catch (_: IllegalStateException) {
                    }
                }
                delay(250)
            }
        }
    }

    fun pause() {
        when (modus) {
            Modus.GERAET -> tts?.stop()
            Modus.VIDEO -> exo?.let {
                it.playWhenReady = false
                posMs = it.currentPosition
            }
            else -> try {
                if (player?.isPlaying == true) player?.pause()
            } catch (_: Exception) {
            }
        }
        pausiertBei = index
        if (modus == Modus.VIDEO) posMerken()
        spricht = false
        audioAus()
        sitzungAktualisieren()
        app?.let { VorleseService.aktualisieren(it) }
    }

    fun weiter(ctx: Context) {
        when (modus) {
            Modus.GERAET -> geraetAbspielen(ctx, index)
            Modus.KI -> {
                val p = player
                val blk = bloecke.getOrNull(blockNr)
                if (p != null && blk != null && index == pausiertBei && index in blk) {
                    spricht = true
                    audioAn(ctx)
                    try {
                        p.start()
                        tempoAnwenden(p)
                    } catch (_: Exception) {
                        kiAbspielen(ctx, index)
                        return
                    }
                    sitzungAktualisieren()
                    VorleseService.start(ctx)
                } else {
                    kiAbspielen(ctx, index)
                }
            }
            Modus.VIDEO -> {
                val p = exo ?: return
                if (videoFehler != null) return
                spricht = true
                audioAn(ctx)
                if (p.playbackState == Player.STATE_ENDED) p.seekTo(0L)
                p.volume = 1f
                p.setPlaybackSpeed(Einst.tempo)
                p.playWhenReady = true
                sitzungAktualisieren()
                VorleseService.start(ctx)
            }
        }
    }

    fun vor(ctx: Context) = when {
        modus == Modus.VIDEO -> suche(posMs + 10_000)
        abschnittSaetze.isNotEmpty() -> springe(ctx, abschnittSaetze.firstOrNull { it > index } ?: index + 1)
        else -> springe(ctx, index + 1)
    }

    fun zurueck(ctx: Context) = when {
        modus == Modus.VIDEO -> suche(posMs - 10_000)
        // Mitten im Abschnitt: an seinen Anfang, sonst zum vorherigen
        abschnittSaetze.isNotEmpty() -> springe(ctx, abschnittSaetze.lastOrNull { it < index } ?: 0)
        else -> springe(ctx, index - 1)
    }

    fun springe(ctx: Context, i: Int) {
        if (modus == Modus.VIDEO) return
        index = i.coerceIn(0, (saetze.size - 1).coerceAtLeast(0))
        if (spricht) abspielen(ctx, index)
    }

    fun springeZuOffset(ctx: Context, offset: Int) {
        if (saetze.isEmpty() || modus == Modus.VIDEO) return
        val i = saetze.indexOfFirst { offset <= it.last }.let { if (it < 0) saetze.lastIndex else it }
        abspielen(ctx, i)
    }

    val TEMPI = listOf(0.75f, 1f, 1.25f, 1.5f, 1.75f, 2f)

    /** Nächste Tempostufe (0,75 → 1 → 1,25 → 1,5 → 1,75 → 2 → 0,75 …). */
    fun naechstesTempo(): Float {
        val i = TEMPI.indexOfFirst { kotlin.math.abs(it - Einst.tempo) < 0.05f }
        return TEMPI[if (i < 0) 1 else (i + 1) % TEMPI.size]
    }

    fun tempoSetzen(ctx: Context, wert: Float) {
        Einst.tempo = wert
        when (modus) {
            Modus.GERAET -> {
                tts?.setSpeechRate(wert)
                if (spricht) geraetAbspielen(ctx, index)
            }
            Modus.VIDEO -> exo?.setPlaybackSpeed(wert)
            else -> player?.let { tempoAnwenden(it) }
        }
        sitzungAktualisieren()
    }

    /** Zeile für Benachrichtigung und Sperrbildschirm. */
    fun status(): String = when {
        modus == Modus.VIDEO -> (if (spricht) "Video läuft" else "Video pausiert") +
            (if (dauerMs > 0) " · ${zeit(posMs)} / ${zeit(dauerMs)}" else "")
        else -> (if (spricht) (if (modus == Modus.KI) "KI-Stimme liest vor" else "AI Snip liest vor") else "Pausiert") +
            (if (saetze.isNotEmpty()) " · Satz ${index + 1}/${saetze.size}" else "")
    }

    fun zeit(ms: Long): String {
        val s = (ms / 1000).coerceAtLeast(0)
        return if (s >= 3600) "%d:%02d:%02d".format(s / 3600, s / 60 % 60, s % 60) else "%d:%02d".format(s / 60, s % 60)
    }

    // ---------- Audio-Fokus, Kopfhörer, Medien-Sitzung ----------

    private fun audioAn(ctx: Context) {
        val c = ctx.applicationContext
        app = c
        val am = c.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        if (fokus == null) {
            val req = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
                .setAudioAttributes(
                    AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build()
                )
                .setOnAudioFocusChangeListener { aenderung ->
                    if (aenderung == AudioManager.AUDIOFOCUS_LOSS || aenderung == AudioManager.AUDIOFOCUS_LOSS_TRANSIENT) pause()
                }
                .build()
            fokus = req
            am.requestAudioFocus(req)
        }
        if (!laermAktiv) {
            try {
                ContextCompat.registerReceiver(
                    c, laerm, IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY), ContextCompat.RECEIVER_NOT_EXPORTED
                )
                laermAktiv = true
            } catch (_: Exception) {
            }
        }
        sitzung(c)
    }

    private fun audioAus() {
        val c = app ?: return
        fokus?.let { (c.getSystemService(Context.AUDIO_SERVICE) as AudioManager).abandonAudioFocusRequest(it) }
        fokus = null
        if (laermAktiv) {
            try {
                c.unregisterReceiver(laerm)
            } catch (_: Exception) {
            }
            laermAktiv = false
        }
    }

    fun sitzung(ctx: Context): MediaSessionCompat {
        val vorhanden = session
        if (vorhanden != null) return vorhanden
        val c = ctx.applicationContext
        val s = MediaSessionCompat(c, "AISnip")
        s.setCallback(object : MediaSessionCompat.Callback() {
            override fun onPlay() = weiter(c)
            override fun onPause() = pause()
            override fun onSkipToNext() = vor(c)
            override fun onSkipToPrevious() = zurueck(c)
            override fun onFastForward() = vor(c)
            override fun onRewind() = zurueck(c)
            override fun onSeekTo(pos: Long) {
                if (modus == Modus.VIDEO) suche(pos)
            }
            override fun onStop() = beenden(c)
        })
        s.isActive = true
        session = s
        return s
    }

    private fun sitzungAktualisieren() {
        val s = session ?: return
        val video = modus == Modus.VIDEO
        var aktionen = PlaybackStateCompat.ACTION_PLAY or PlaybackStateCompat.ACTION_PAUSE or
            PlaybackStateCompat.ACTION_PLAY_PAUSE or PlaybackStateCompat.ACTION_SKIP_TO_NEXT or
            PlaybackStateCompat.ACTION_SKIP_TO_PREVIOUS or PlaybackStateCompat.ACTION_STOP
        if (video) aktionen = aktionen or PlaybackStateCompat.ACTION_SEEK_TO or
            PlaybackStateCompat.ACTION_FAST_FORWARD or PlaybackStateCompat.ACTION_REWIND
        s.setPlaybackState(
            PlaybackStateCompat.Builder()
                .setActions(aktionen)
                .setState(
                    if (spricht) PlaybackStateCompat.STATE_PLAYING else PlaybackStateCompat.STATE_PAUSED,
                    if (video) posMs else index.toLong() * 1000L,
                    if (spricht && video) Einst.tempo else if (spricht) 1f else 0f
                )
                .build()
        )
        val meta = MediaMetadataCompat.Builder()
            .putString(MediaMetadataCompat.METADATA_KEY_TITLE, titel.ifBlank { if (video) "Video" else "Zusammenfassung" })
            .putString(MediaMetadataCompat.METADATA_KEY_ARTIST, "AI Snip · " + status())
        if (video && dauerMs > 0) meta.putLong(MediaMetadataCompat.METADATA_KEY_DURATION, dauerMs)
        bild?.let { meta.putBitmap(MediaMetadataCompat.METADATA_KEY_ALBUM_ART, it) }
        s.setMetadata(meta.build())
    }

    private fun playerFreigeben() {
        tickJob?.cancel()
        tickJob = null
        erzeugJob?.cancel()
        erzeugJob = null
        player?.let {
            try {
                it.setOnCompletionListener(null)
                it.stop()
            } catch (_: Exception) {
            }
            it.release()
        }
        player = null
        exo?.let {
            try {
                it.stop()
            } catch (_: Exception) {
            }
            it.release()
        }
        exo = null
        qualitaeten = emptyList()
        aktuelleP = 0
        blockNr = -1
        laedt = false
    }

    /** Hält alles an, was gerade läuft (vor einem neuen Text oder Video). */
    private fun allesStoppen() {
        if (modus == Modus.VIDEO) posMerken()
        generation++
        tts?.stop()
        playerFreigeben()
        spricht = false
        videoSeite = ""
        videoFehler = null
        posMs = 0L
        dauerMs = 0L
        leisteAus = false
        pausiertBei = -1
    }

    fun beenden(ctx: Context) {
        allesStoppen()
        audioAus()
        modus = Modus.GERAET
        textId = null
        saetze = emptyList()
        index = 0
        bild = null
        session?.let {
            it.isActive = false
            it.release()
        }
        session = null
        VorleseService.stop(ctx)
    }

    /** Grundname einer Stimme ohne -local / -network (Google führt viele Stimmen doppelt). */
    fun grundname(v: Voice): String = v.name.replace(Regex("[-_](local|network|embedded)$", RegexOption.IGNORE_CASE), "")

    /** Installierte Stimmen der eingestellten Sprache – ohne Doppelte, Gerätestimmen bevorzugt. */
    fun stimmen(ctx: Context, fertig: (List<Voice>) -> Unit) {
        mitTts(ctx) { t ->
            val sprache = if (Einst.sprache.startsWith("Deutsch", ignoreCase = true)) "de" else Locale.getDefault().language
            val alle = (t.voices ?: emptySet()).filter { it.locale.language == sprache && !it.features.contains("notInstalled") }
            val eindeutig = alle.groupBy { grundname(it) + "|" + it.locale.country }.values.map { gruppe ->
                gruppe.firstOrNull { !it.isNetworkConnectionRequired } ?: gruppe.first()
            }
            fertig(eindeutig.sortedWith(compareBy({ it.locale.country != "DE" }, { -it.quality }, { it.isNetworkConnectionRequired }, { it.name })))
        }
    }

    fun probe(ctx: Context, v: Voice) {
        mitTts(ctx) { t ->
            t.stop()
            t.voice = v
            t.setSpeechRate(Einst.tempo)
            t.speak("Hallo, so klinge ich beim Vorlesen in AI Snip.", TextToSpeech.QUEUE_FLUSH, null, "probe")
        }
    }
}

/** Hält das Vorlesen im Hintergrund am Leben und zeigt eine Steuer-Benachrichtigung. */
class VorleseService : Service() {

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        try {
            val typ = if (Build.VERSION.SDK_INT >= 29) ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK else 0
            ServiceCompat.startForeground(this, ID, baue(this), typ)
        } catch (e: Exception) {
            DevLog.log("E475", "Vorlese-Dienst konnte nicht starten", e)
            stopSelf()
            return START_NOT_STICKY
        }
        when (intent?.action) {
            "pause" -> Sprecher.pause()
            "weiter" -> Sprecher.weiter(this)
            "vor" -> Sprecher.vor(this)
            "zurueck" -> Sprecher.zurueck(this)
            "stopp" -> {
                Sprecher.beenden(this)
                return START_NOT_STICKY
            }
        }
        aktualisieren(this)
        return START_NOT_STICKY
    }

    companion object {
        private const val ID = 1002
        private const val KANAL = "vorlesen"
        private var laeuft = false

        fun start(ctx: Context) {
            try {
                ContextCompat.startForegroundService(ctx, Intent(ctx, VorleseService::class.java))
                laeuft = true
            } catch (e: Exception) {
                DevLog.log("E475", "Vorlese-Dienst nicht startbar", e)
            }
        }

        fun stop(ctx: Context) {
            laeuft = false
            try {
                ctx.stopService(Intent(ctx, VorleseService::class.java))
            } catch (_: Exception) {
            }
        }

        fun aktualisieren(ctx: Context) {
            if (!laeuft) return
            if (Build.VERSION.SDK_INT >= 33 &&
                ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
            ) return
            try {
                NotificationManagerCompat.from(ctx).notify(ID, baue(ctx))
            } catch (_: SecurityException) {
            }
        }

        private fun aktion(ctx: Context, name: String, code: Int): PendingIntent =
            PendingIntent.getService(
                ctx, code, Intent(ctx, VorleseService::class.java).setAction(name),
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

        fun baue(ctx: Context): android.app.Notification {
            NotificationManagerCompat.from(ctx).createNotificationChannel(
                NotificationChannelCompat.Builder(KANAL, NotificationManagerCompat.IMPORTANCE_LOW).setName("Vorlesen & Videos").build()
            )
            val oeffnen = PendingIntent.getActivity(
                ctx, 3, Intent(ctx, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP),
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )
            val video = Sprecher.modus == Modus.VIDEO
            val sitzung = Sprecher.sitzung(ctx)
            return NotificationCompat.Builder(ctx, KANAL)
                .setSmallIcon(R.drawable.ic_tile)
                .setContentTitle(Sprecher.titel.ifBlank { if (video) "Video" else "Zusammenfassung" })
                .setContentText(Sprecher.status())
                .setLargeIcon(Sprecher.bild)
                .setContentIntent(oeffnen)
                .setOngoing(Sprecher.spricht)
                .setSilent(true)
                .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
                .addAction(if (video) android.R.drawable.ic_media_rew else android.R.drawable.ic_media_previous, if (video) "−10 s" else "Zurück", aktion(ctx, "zurueck", 12))
                .addAction(
                    if (Sprecher.spricht) android.R.drawable.ic_media_pause else android.R.drawable.ic_media_play,
                    if (Sprecher.spricht) "Pause" else "Weiter",
                    aktion(ctx, if (Sprecher.spricht) "pause" else "weiter", 10)
                )
                .addAction(if (video) android.R.drawable.ic_media_ff else android.R.drawable.ic_media_next, if (video) "+10 s" else "Vor", aktion(ctx, "vor", 13))
                .addAction(android.R.drawable.ic_menu_close_clear_cancel, "Stopp", aktion(ctx, "stopp", 11))
                .setStyle(
                    MedienStil()
                        .setMediaSession(sitzung.sessionToken)
                        .setShowActionsInCompactView(0, 1, 2)
                )
                .build()
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Stil.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Stil.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.withFrameMillis
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.rotate
import androidx.compose.ui.graphics.drawscope.translate
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import java.util.Calendar
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sin
import kotlin.random.Random

/** Farbstile: Rosé, Salbei, Lavendel, Mokka – je hell und dunkel; „jahreszeit“ wechselt automatisch. */
object Stil {
    class Farben(
        val akzent: Long, val akzentD: Long,
        val hg: Long, val hgD: Long,
        val karte: Long, val karteD: Long,
        val text: Long, val textD: Long,
        val pastell: Long, val pastellD: Long,
        val aufPastell: Long, val aufPastellD: Long
    )

    val FARBEN = mapOf(
        "rose" to Farben(0xFFB9667B, 0xFFD98FA2, 0xFFFBF4F1, 0xFF24181C, 0xFFFFFFFF, 0xFF332227, 0xFF3D2A2F, 0xFFF7E6EB, 0xFFF4DDE3, 0xFF4A2D36, 0xFF7A3B4C, 0xFFF3D3DC),
        "salbei" to Farben(0xFF6E8F70, 0xFF8DB38F, 0xFFF5F3EC, 0xFF18201A, 0xFFFFFEFA, 0xFF223025, 0xFF2E3A2F, 0xFFEAF2E8, 0xFFE1EADF, 0xFF2F4432, 0xFF3F5741, 0xFFD7E8D6),
        "lavendel" to Farben(0xFF8574BF, 0xFFA898DC, 0xFFF5F4F8, 0xFF1C1A28, 0xFFFFFFFF, 0xFF27233A, 0xFF2F2A40, 0xFFEEEBFA, 0xFFE7E2F5, 0xFF363050, 0xFF4A3F73, 0xFFE2DCF7),
        "mokka" to Farben(0xFFA86A53, 0xFFD99A86, 0xFFF6F0EA, 0xFF221C19, 0xFFFFFDFB, 0xFF352C28, 0xFF3A2C26, 0xFFF3E9E4, 0xFFEFDCD2, 0xFF45372F, 0xFF6B4434, 0xFFF0D5CA)
    )

    val NAMEN = listOf("jahreszeit" to "🍃 Jahreszeit", "rose" to "🌸 Rosé", "salbei" to "🌿 Salbei", "lavendel" to "💜 Lavendel", "mokka" to "☕ Mokka", "klassik" to "Klassik")

    fun saison(): String {
        val m = Calendar.getInstance().get(Calendar.MONTH) + 1
        return when (m) {
            3, 4, 5 -> "fruehling"
            6, 7, 8 -> "sommer"
            9, 10, 11 -> "herbst"
            else -> "winter"
        }
    }

    fun advent(): Boolean {
        val c = Calendar.getInstance()
        val m = c.get(Calendar.MONTH)
        val d = c.get(Calendar.DAY_OF_MONTH)
        return (m == Calendar.NOVEMBER && d >= 27) || (m == Calendar.DECEMBER && d <= 26)
    }

    /** Der gerade gültige Farbstil (bei „Jahreszeit“ nach Datum). */
    fun aktuell(): String = when (val s = Einst.farbStil) {
        "jahreszeit" -> when (saison()) {
            "fruehling" -> Einst.stilFruehling
            "sommer" -> Einst.stilSommer
            "herbst" -> Einst.stilHerbst
            else -> Einst.stilWinter
        }
        else -> s
    }

    /** Farbschema eines Stils – baut auf dem abgestimmten Schema auf und setzt warme Flächen. */
    fun schema(stil: String, dunkel: Boolean): ColorScheme? {
        val f = FARBEN[stil] ?: return null
        val a = Color(if (dunkel) f.akzentD else f.akzent)
        val b = abgestimmt(a, dunkel)
        val hg = Color(if (dunkel) f.hgD else f.hg)
        val karte = Color(if (dunkel) f.karteD else f.karte)
        val text = Color(if (dunkel) f.textD else f.text)
        val pastell = Color(if (dunkel) f.pastellD else f.pastell)
        val aufPastell = Color(if (dunkel) f.aufPastellD else f.aufPastell)
        val etwas = if (dunkel) Color.White.copy(alpha = 0.04f) else Color.Black.copy(alpha = 0.03f)
        return b.copy(
            primary = a, onPrimary = if (dunkel) hg else Color.White,
            primaryContainer = pastell, onPrimaryContainer = aufPastell,
            secondaryContainer = pastell, onSecondaryContainer = aufPastell,
            tertiaryContainer = pastell, onTertiaryContainer = aufPastell,
            background = hg, onBackground = text, surface = hg, onSurface = text,
            surfaceVariant = pastell, onSurfaceVariant = text.copy(alpha = 0.75f),
            surfaceContainerLowest = karte, surfaceContainerLow = karte,
            surfaceContainer = karte, surfaceContainerHigh = mische(etwas, karte),
            surfaceContainerHighest = karte,
            outlineVariant = pastell
        )
    }

    private fun mische(oben: Color, unten: Color): Color {
        val a = oben.alpha
        return Color(
            red = oben.red * a + unten.red * (1 - a), green = oben.green * a + unten.green * (1 - a),
            blue = oben.blue * a + unten.blue * (1 - a), alpha = 1f
        )
    }

    fun trennZeichen(): String = when (aktuell()) {
        "salbei" -> "❧  ✿  ☙"
        "lavendel" -> "✧  ❀  ✧"
        "mokka" -> "✦  ✧  ✦"
        else -> "✦  ❦  ✦"
    }

    fun gruss(): String {
        val h = Calendar.getInstance().get(Calendar.HOUR_OF_DAY)
        val g = when (h) {
            in 5..10 -> "Guten Morgen"
            in 11..16 -> "Hallo"
            in 17..21 -> "Guten Abend"
            else -> "Gute Nacht"
        }
        val name = Einst.nutzerName.trim()
        return if (name.isEmpty()) g else "$g, $name"
    }
}

// ======================= Hintergründe mit Tiefe =======================

/** Muster über der Hintergrundfarbe: Wellen, Lichtpunkte, Hügel, weiche Kreise oder schlicht. Bewegt sich leicht beim Scrollen. */
@Composable
fun StilMuster(scheme: ColorScheme, dunkel: Boolean) {
    val muster = Einst.hgMuster
    if (muster == "schlicht") return
    val a = scheme.primary
    val b = scheme.tertiary
    val punkte: List<FloatArray> = remember { Random(7).let { r -> List(18) { floatArrayOf(r.nextFloat(), r.nextFloat(), 0.02f + r.nextFloat() * 0.10f, r.nextFloat()) } } }
    Canvas(Modifier.fillMaxSize()) {
        val y = if (Einst.bewegterHg) Parallax.y else 0f
        val w = size.width
        val h = size.height
        val st = if (dunkel) 1.6f else 1f
        when (muster) {
            "wellen" -> for (i in 0..2) {
                val basis = h * (0.60f + 0.12f * i) + sin(y / 1600f + i) * 14f * (i + 1)
                val p = Path().apply {
                    moveTo(0f, basis)
                    cubicTo(w * 0.25f, basis - h * 0.06f, w * 0.55f, basis + h * 0.06f, w, basis - h * 0.02f)
                    lineTo(w, h)
                    lineTo(0f, h)
                    close()
                }
                drawPath(p, a.copy(alpha = (0.05f + 0.03f * i) * st))
            }
            "lichter" -> punkte.forEachIndexed { i, q ->
                val tiefe = 0.3f + q[3]
                var py = (q[1] * h - y * 0.06f * tiefe) % h
                if (py < 0) py += h
                drawCircle(
                    (if (i % 3 == 0) b else a).copy(alpha = (0.04f + 0.08f * q[3]) * st),
                    radius = w * q[2], center = Offset(q[0] * w, py)
                )
            }
            "huegel" -> {
                drawCircle(a.copy(alpha = 0.10f * st), radius = w * 0.08f, center = Offset(w * 0.80f, h * 0.14f - y * 0.01f))
                for (i in 0..2) {
                    val basis = h * (0.58f + 0.13f * i) - y * 0.015f * (3 - i)
                    val p = Path().apply {
                        moveTo(0f, basis)
                        lineTo(w * 0.22f, basis - h * 0.06f)
                        lineTo(w * 0.47f, basis + h * 0.01f)
                        lineTo(w * 0.72f, basis - h * 0.07f)
                        lineTo(w, basis - h * 0.02f)
                        lineTo(w, h)
                        lineTo(0f, h)
                        close()
                    }
                    drawPath(p, a.copy(alpha = (0.05f + 0.035f * i) * st))
                }
            }
            else -> {
                drawCircle(a.copy(alpha = 0.10f * st), radius = w * 0.75f,
                    center = Offset(w * (0.15f + 0.10f * sin(y / 2600f)), h * (0.18f + 0.12f * sin(y / 1700f))))
                drawCircle(b.copy(alpha = 0.08f * st), radius = w * 0.65f,
                    center = Offset(w * (0.90f - 0.12f * cos(y / 2100f)), h * (0.78f - 0.14f * sin(y / 1900f))))
            }
        }
    }
}

/** Jahreszeiten-Deko: Blüten, Sonne, Blätter, Schneeflocken (im Advent zusätzlich Sterne). */
@Composable
fun JahreszeitDeko(scheme: ColorScheme) {
    if (!Einst.dekoJahreszeit) return
    val saison = Stil.saison()
    val advent = Stil.advent()
    val teile: List<FloatArray> = remember { Random(11).let { r -> List(14) { floatArrayOf(r.nextFloat(), r.nextFloat() * 0.75f, 0.6f + r.nextFloat() * 0.8f, r.nextFloat() * 360f) } } }
    val text = scheme.onBackground
    val akzent = scheme.primary
    Canvas(Modifier.fillMaxSize()) {
        val y = if (Einst.bewegterHg) Parallax.y else 0f
        val w = size.width
        val h = size.height
        val e = 7.dp.toPx()
        if (saison == "sommer") {
            val m = Offset(w * 0.92f, h * 0.06f)
            drawCircle(Color(0xFFF2C46D).copy(alpha = 0.18f), radius = e * 3.5f, center = m)
            for (i in 0 until 10) {
                val wi = (i / 10f) * 2f * PI.toFloat() + y / 4000f
                drawLine(Color(0xFFF2C46D).copy(alpha = 0.16f), m + Offset(cos(wi) * e * 5, sin(wi) * e * 5), m + Offset(cos(wi) * e * 9, sin(wi) * e * 9), strokeWidth = 2f)
            }
            return@Canvas
        }
        teile.forEachIndexed { i, q ->
            var py = (q[1] * h - y * 0.05f * q[2]) % (h * 0.8f)
            if (py < 0) py += h * 0.8f
            val c = Offset(q[0] * w, py)
            val g = e * q[2]
            when {
                advent && i % 3 == 0 -> stern(c, g * 1.1f, Color(0xFFE8C77A).copy(alpha = 0.55f))
                saison == "winter" -> flocke(c, g, text.copy(alpha = 0.22f))
                saison == "fruehling" -> bluete(c, g, akzent.copy(alpha = 0.25f))
                saison == "herbst" -> rotate(q[3] + y / 30f, pivot = c) {
                    drawOval(Color(0xFFD08A4E).copy(alpha = 0.28f), topLeft = c - Offset(g, g * 0.5f), size = Size(g * 2, g))
                }
            }
        }
    }
}

private fun DrawScope.stern(c: Offset, r: Float, farbe: Color) {
    val p = Path()
    for (i in 0 until 8) {
        val wi = i * PI.toFloat() / 4f - PI.toFloat() / 2f
        val rr = if (i % 2 == 0) r else r * 0.38f
        val x = c.x + cos(wi) * rr
        val yy = c.y + sin(wi) * rr
        if (i == 0) p.moveTo(x, yy) else p.lineTo(x, yy)
    }
    p.close()
    drawPath(p, farbe)
}

private fun DrawScope.flocke(c: Offset, r: Float, farbe: Color) {
    for (i in 0 until 3) {
        val wi = i * PI.toFloat() / 3f
        drawLine(farbe, c - Offset(cos(wi) * r, sin(wi) * r), c + Offset(cos(wi) * r, sin(wi) * r), strokeWidth = 1.5f)
    }
}

private fun DrawScope.bluete(c: Offset, r: Float, farbe: Color) {
    for (i in 0 until 5) {
        val wi = i * 2f * PI.toFloat() / 5f
        drawCircle(farbe, radius = r * 0.45f, center = c + Offset(cos(wi) * r * 0.5f, sin(wi) * r * 0.5f))
    }
    drawCircle(Color(0xFFF2C46D).copy(alpha = 0.4f), radius = r * 0.25f, center = c)
}

// ======================= Verzierungen =======================

/** Feines Linien-Ornament je Stil: Rosenzweig, Blätterranke, Lavendelzweig, Sterne. */
@Composable
fun ZierZweig(modifier: Modifier = Modifier) {
    if (!Einst.dekoZweig) return
    val stil = Stil.aktuell()
    val a = MaterialTheme.colorScheme.primary
    val pastell = MaterialTheme.colorScheme.primaryContainer
    Canvas(modifier.width(160.dp).height(24.dp)) {
        val w = size.width
        val m = size.height / 2
        val strich = Stroke(width = 1.2.dp.toPx())
        when (stil) {
            "salbei" -> {
                drawLine(a.copy(alpha = 0.7f), Offset(w * 0.06f, m), Offset(w * 0.94f, m), strokeWidth = 1.2.dp.toPx())
                listOf(0.22f to -1f, 0.34f to 1f, 0.66f to -1f, 0.78f to 1f).forEach { (x, s) ->
                    val p = Path().apply {
                        moveTo(w * x, m)
                        quadraticTo(w * x - 2.dp.toPx(), m + s * 9.dp.toPx(), w * x + 7.dp.toPx(), m + s * 7.dp.toPx())
                        quadraticTo(w * x + 6.dp.toPx(), m + s * 1.dp.toPx(), w * x, m)
                    }
                    drawPath(p, pastell)
                    drawPath(p, a.copy(alpha = 0.8f), style = strich)
                }
                drawCircle(a, radius = 2.5.dp.toPx(), center = Offset(w / 2, m))
            }
            "lavendel" -> {
                drawLine(a.copy(alpha = 0.6f), Offset(w * 0.08f, m), Offset(w * 0.92f, m), strokeWidth = 1.dp.toPx())
                for (i in -3..3) {
                    val x = w / 2 + i * 7.dp.toPx()
                    val g = (4 - kotlin.math.abs(i)) * 0.9f
                    drawOval(a.copy(alpha = 0.55f), topLeft = Offset(x - 2.dp.toPx(), m - (4 + g).dp.toPx()), size = Size(4.dp.toPx(), 5.dp.toPx()))
                    drawOval(a.copy(alpha = 0.55f), topLeft = Offset(x - 2.dp.toPx(), m + (g - 1).dp.toPx()), size = Size(4.dp.toPx(), 5.dp.toPx()))
                }
            }
            "mokka" -> {
                drawLine(a.copy(alpha = 0.6f), Offset(w * 0.06f, m), Offset(w * 0.40f, m), strokeWidth = 1.dp.toPx())
                drawLine(a.copy(alpha = 0.6f), Offset(w * 0.60f, m), Offset(w * 0.94f, m), strokeWidth = 1.dp.toPx())
                stern(Offset(w / 2, m), 7.dp.toPx(), a)
                drawCircle(a.copy(alpha = 0.6f), radius = 1.8.dp.toPx(), center = Offset(w * 0.44f, m))
                drawCircle(a.copy(alpha = 0.6f), radius = 1.8.dp.toPx(), center = Offset(w * 0.56f, m))
            }
            else -> {
                val p = Path().apply {
                    moveTo(w * 0.06f, m)
                    cubicTo(w * 0.27f, m, w * 0.33f, m - 5.dp.toPx(), w / 2, m)
                    cubicTo(w * 0.67f, m + 5.dp.toPx(), w * 0.73f, m, w * 0.94f, m)
                }
                drawPath(p, a.copy(alpha = 0.75f), style = strich)
                listOf(0.28f to -1f, 0.72f to 1f).forEach { (x, s) ->
                    val blatt = Path().apply {
                        moveTo(w * x, m)
                        quadraticTo(w * x - 3.dp.toPx(), m + s * 8.dp.toPx(), w * x + 5.dp.toPx(), m + s * 8.dp.toPx())
                        quadraticTo(w * x + 4.dp.toPx(), m + s * 2.dp.toPx(), w * x, m)
                    }
                    drawPath(blatt, a.copy(alpha = 0.75f), style = strich)
                }
                drawCircle(a, radius = 4.dp.toPx(), center = Offset(w / 2, m), style = strich)
                drawCircle(a, radius = 1.6.dp.toPx(), center = Offset(w / 2, m))
            }
        }
    }
}

/** Zier-Trennlinie: ─── ✦ ❦ ✦ ─── (optional mit Text in der Mitte). */
@Composable
fun ZierTrenner(text: String? = null, modifier: Modifier = Modifier) {
    val a = MaterialTheme.colorScheme.primary
    Row(modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        Box(Modifier.weight(1f).height(1.dp).drawWithContent { drawRect(a.copy(alpha = 0.3f)) })
        Text(
            if (Einst.dekoTrenner) (if (text != null) "✦  $text  ✦" else Stil.trennZeichen()) else (text ?: ""),
            color = a, style = MaterialTheme.typography.labelMedium, modifier = Modifier.padding(horizontal = 10.dp)
        )
        Box(Modifier.weight(1f).height(1.dp).drawWithContent { drawRect(a.copy(alpha = 0.3f)) })
    }
}

/** Zarte Eckverzierung oben links und unten rechts (z. B. „Auf einen Blick“). */
fun Modifier.zierEcken(farbe: Color): Modifier = drawWithContent {
    drawContent()
    if (!Einst.dekoEcken) return@drawWithContent
    val g = 22.dp.toPx()
    val r = 6.dp.toPx()
    val s = Stroke(width = 1.1.dp.toPx())
    fun ecke() {
        val p = Path().apply {
            moveTo(r, r + g)
            cubicTo(r, r + g * 0.4f, r + g * 0.4f, r, r + g, r)
        }
        drawPath(p, farbe.copy(alpha = 0.7f), style = s)
        drawCircle(farbe.copy(alpha = 0.7f), radius = 1.6.dp.toPx(), center = Offset(r + g, r))
    }
    ecke()
    rotate(180f) { ecke() }
}

/** Begrüßung je nach Tageszeit, darunter das Zweig-Ornament. */
@Composable
fun Begruessung(modifier: Modifier = Modifier) {
    if (!Einst.begruessung) return
    Column(modifier.fillMaxWidth().padding(top = 4.dp, bottom = 2.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        Text(
            Stil.gruss(), fontFamily = if (Einst.buchSchrift) FontFamily.Serif else FontFamily.Default,
            fontSize = 21.sp, color = textFarbe(), textAlign = TextAlign.Center
        )
        ZierZweig(Modifier.padding(top = 2.dp))
    }
}

/** Freundliche leere Seite mit Ornament. */
@Composable
fun LeerHinweis(titel: String, text: String) {
    Column(
        Modifier.fillMaxWidth().padding(vertical = 28.dp, horizontal = 12.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        ZierZweig()
        Text(
            titel, fontFamily = if (Einst.buchSchrift) FontFamily.Serif else FontFamily.Default,
            fontSize = 20.sp, color = textFarbe(), textAlign = TextAlign.Center
        )
        Text(text, style = MaterialTheme.typography.bodyMedium, color = textFarbe().copy(alpha = 0.75f), textAlign = TextAlign.Center)
    }
}

/** Kleine Belohnung: Blütenblätter bzw. Sterne rieseln, dazu „Alles gelesen ✨“. [ausloeser] > 0 startet. */
@Composable
fun Belohnung(ausloeser: Int) {
    if (!Einst.dekoBelohnung) return
    var t by remember { mutableFloatStateOf(-1f) }
    val teile: List<FloatArray> = remember { Random(3).let { r -> List(28) { floatArrayOf(r.nextFloat(), r.nextFloat() * 0.4f, 0.6f + r.nextFloat() * 0.8f, r.nextFloat() * 6f) } } }
    LaunchedEffect(ausloeser) {
        if (ausloeser <= 0) return@LaunchedEffect
        val start = withFrameMillis { it }
        while (true) {
            val jetzt = withFrameMillis { it }
            t = (jetzt - start) / 2600f
            if (t >= 1f) break
        }
        t = -1f
    }
    if (t < 0f) return
    val saison = Stil.saison()
    val a = MaterialTheme.colorScheme.primary
    Box(Modifier.fillMaxSize()) {
        Canvas(Modifier.fillMaxSize()) {
            val w = size.width
            val h = size.height
            val e = 6.dp.toPx()
            teile.forEach { q ->
                val y = (q[1] - 0.4f + t * 1.4f * q[2]) * h
                val x = q[0] * w + sin(t * 6f + q[3]) * 18.dp.toPx()
                val c = Offset(x, y)
                val alpha = (1f - t).coerceIn(0f, 1f)
                when (saison) {
                    "winter" -> stern(c, e * q[2], Color(0xFFE8C77A).copy(alpha = 0.8f * alpha))
                    "herbst" -> rotate(t * 360f * q[2], pivot = c) {
                        drawOval(Color(0xFFD08A4E).copy(alpha = 0.7f * alpha), topLeft = c - Offset(e, e * 0.5f), size = Size(e * 2, e))
                    }
                    else -> rotate(t * 300f * q[2], pivot = c) {
                        drawOval(a.copy(alpha = 0.6f * alpha), topLeft = c - Offset(e * 0.6f, e), size = Size(e * 1.2f, e * 2f))
                    }
                }
            }
        }
        Surface(
            color = MaterialTheme.colorScheme.primaryContainer, contentColor = MaterialTheme.colorScheme.onPrimaryContainer,
            shape = RoundedCornerShape(24.dp), modifier = Modifier.align(Alignment.TopCenter).padding(top = 120.dp)
        ) {
            Text(
                "Alles gelesen ✨", fontFamily = if (Einst.buchSchrift) FontFamily.Serif else FontFamily.Default,
                fontSize = 18.sp, modifier = Modifier.padding(horizontal = 18.dp, vertical = 8.dp)
            )
        }
    }
}

/** Live-Vorschau für die Aussehen-Seite. */
@Composable
fun StilVorschau() {
    androidx.compose.material3.Card(Modifier.fillMaxWidth()) {
        Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Begruessung()
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                Abzeichen("Alle", MaterialTheme.colorScheme.primary, MaterialTheme.colorScheme.onPrimary)
                Abzeichen("🏛 Politik", MaterialTheme.colorScheme.secondaryContainer, MaterialTheme.colorScheme.onSecondaryContainer)
                Abzeichen("⚽ Sport", MaterialTheme.colorScheme.secondaryContainer, MaterialTheme.colorScheme.onSecondaryContainer)
            }
            Text("Neue Kita-Plätze in Dortmund geplant", style = titelStil())
            ZierTrenner()
            Box(Modifier.size(1.dp))
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Theme.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Theme.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.net.Uri
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.ScrollState
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.grid.LazyGridState
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.snapshotFlow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.TextStyle
import androidx.core.graphics.ColorUtils
import kotlin.math.cos
import kotlin.math.sin
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.ui.unit.Dp
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.statusBars
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.OutlinedButton
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Surface
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.height
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.content.ContextCompat
import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import androidx.compose.material3.TextButton
import androidx.compose.material.icons.filled.Close
import androidx.compose.foundation.layout.Spacer
import androidx.compose.ui.unit.sp
import kotlin.math.roundToInt
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarColors
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.blur
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.dp
import java.io.File
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.foundation.layout.imePadding
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.animation.animateContentSize

val AKZENTE = listOf(
    0xFF6750A4, 0xFF1E88E5, 0xFF00897B, 0xFF43A047, 0xFFF4511E, 0xFFE53935, 0xFFD81B60, 0xFF546E7A
).map { Color(it) }

val HG_FARBEN = listOf(
    0xFF1A1A2E, 0xFF0F3460, 0xFF2D4059, 0xFF1B4332, 0xFF3D0C11, 0xFF4A148C, 0xFFF5F0E1, 0xFFE3F2FD
).map { Color(it) }

@Composable
fun AiSnipTheme(mitHintergrund: Boolean = true, content: @Composable () -> Unit) {
    val rev = Einst.rev
    val ctx = LocalContext.current
    val dunkel = when (Einst.designModus) {
        "hell" -> false
        "dunkel" -> true
        else -> isSystemInDarkTheme()
    }
    val basis = if (Einst.dynamisch) {
        (if (dunkel) dynamicDarkColorScheme(ctx) else dynamicLightColorScheme(ctx)).primary
    } else {
        AKZENTE[Einst.akzent.coerceIn(AKZENTE.indices)]
    }
    // Farbstil (Rosé, Salbei, Lavendel, Mokka – oder automatisch nach Jahreszeit); „Klassik“ = bisherige Akzentfarbe
    val stil = Stil.aktuell()
    val scheme = remember(basis, dunkel, stil) { Stil.schema(stil, dunkel) ?: abgestimmt(basis, dunkel) }
    val formen = androidx.compose.material3.Shapes(
        extraSmall = androidx.compose.foundation.shape.RoundedCornerShape(8.dp),
        small = androidx.compose.foundation.shape.RoundedCornerShape(12.dp),
        medium = androidx.compose.foundation.shape.RoundedCornerShape(20.dp),
        large = androidx.compose.foundation.shape.RoundedCornerShape(24.dp),
        extraLarge = androidx.compose.foundation.shape.RoundedCornerShape(30.dp)
    )
    val d = LocalDensity.current
    CompositionLocalProvider(LocalDensity provides Density(d.density, d.fontScale * Einst.schrift)) {
        MaterialTheme(colorScheme = scheme, shapes = formen) {
            if (mitHintergrund) {
                Box(Modifier.fillMaxSize()) {
                    Hintergrund(scheme, rev)
                    JahreszeitDeko(scheme)
                    content()
                }
            } else {
                content()
            }
        }
    }
}

private fun hsl(c: Color): FloatArray {
    val a = FloatArray(3)
    ColorUtils.colorToHSL(c.toArgb(), a)
    return a
}

private fun ausHsl(h: Float, s: Float, l: Float): Color =
    Color(ColorUtils.HSLToColor(floatArrayOf((h + 360f) % 360f, s.coerceIn(0f, 1f), l.coerceIn(0f, 1f))))

/** Farbschema aus einer Akzentfarbe: dunkel = gedeckte Akzente, hell = kräftige Akzente. */
fun abgestimmt(akzent: Color, dunkel: Boolean): ColorScheme {
    val a = hsl(akzent)
    val h = a[0]
    val s = a[1].coerceAtLeast(0.35f)
    val h2 = h + 35f
    val h3 = h - 60f
    return if (dunkel) {
        darkColorScheme(
            // Kräftiger Akzent: hebt sich auch bei blassen Systemfarben (z. B. Samsung) klar von den Karten ab
            primary = ausHsl(h, (s * 0.8f).coerceIn(0.5f, 0.9f), 0.68f), onPrimary = ausHsl(h, 0.35f, 0.10f),
            primaryContainer = ausHsl(h, s * 0.45f, 0.21f), onPrimaryContainer = ausHsl(h, 0.45f, 0.88f),
            secondary = ausHsl(h2, s * 0.45f, 0.66f), onSecondary = ausHsl(h2, 0.35f, 0.12f),
            secondaryContainer = ausHsl(h2, s * 0.40f, 0.19f), onSecondaryContainer = ausHsl(h2, 0.40f, 0.88f),
            tertiary = ausHsl(h3, s * 0.50f, 0.68f), onTertiary = ausHsl(h3, 0.35f, 0.12f),
            tertiaryContainer = ausHsl(h3, s * 0.40f, 0.21f), onTertiaryContainer = ausHsl(h3, 0.40f, 0.88f),
            background = ausHsl(h, 0.14f, 0.06f), onBackground = Color(0xFFE7E5EE),
            surface = ausHsl(h, 0.14f, 0.07f), onSurface = Color(0xFFE7E5EE),
            surfaceVariant = ausHsl(h, 0.12f, 0.16f), onSurfaceVariant = Color(0xFFC7C4D0),
            surfaceContainerLowest = ausHsl(h, 0.14f, 0.05f), surfaceContainerLow = ausHsl(h, 0.13f, 0.09f),
            surfaceContainer = ausHsl(h, 0.13f, 0.11f), surfaceContainerHigh = ausHsl(h, 0.13f, 0.13f),
            surfaceContainerHighest = ausHsl(h, 0.13f, 0.155f),
            outline = ausHsl(h, 0.10f, 0.42f), outlineVariant = ausHsl(h, 0.10f, 0.25f)
        )
    } else {
        lightColorScheme(
            primary = ausHsl(h, maxOf(s, 0.75f), 0.47f), onPrimary = Color.White,
            primaryContainer = ausHsl(h, 0.95f, 0.90f), onPrimaryContainer = ausHsl(h, 0.80f, 0.17f),
            secondary = ausHsl(h2, 0.78f, 0.44f), onSecondary = Color.White,
            secondaryContainer = ausHsl(h2, 0.95f, 0.90f), onSecondaryContainer = ausHsl(h2, 0.80f, 0.17f),
            tertiary = ausHsl(h3, 0.82f, 0.48f), onTertiary = Color.White,
            tertiaryContainer = ausHsl(h3, 0.95f, 0.90f), onTertiaryContainer = ausHsl(h3, 0.80f, 0.18f),
            background = ausHsl(h, 0.60f, 0.985f), onBackground = Color(0xFF1B1A20),
            surface = ausHsl(h, 0.60f, 0.985f), onSurface = Color(0xFF1B1A20),
            surfaceVariant = ausHsl(h, 0.50f, 0.93f), onSurfaceVariant = Color(0xFF47454F),
            surfaceContainerLowest = Color.White, surfaceContainerLow = ausHsl(h, 0.60f, 0.97f),
            surfaceContainer = ausHsl(h, 0.60f, 0.96f), surfaceContainerHigh = ausHsl(h, 0.58f, 0.95f),
            surfaceContainerHighest = ausHsl(h, 0.55f, 0.935f),
            outline = ausHsl(h, 0.15f, 0.50f), outlineVariant = ausHsl(h, 0.30f, 0.82f)
        )
    }
}

/** Scrollposition für den bewegten Hintergrund. */
object Parallax {
    var y by mutableFloatStateOf(0f)
}

@Composable
fun ParallaxMelden(state: LazyGridState) {
    LaunchedEffect(state) {
        snapshotFlow { state.firstVisibleItemIndex * 500f + state.firstVisibleItemScrollOffset }.collect { Parallax.y = it }
    }
}

@Composable
fun ParallaxMelden(state: LazyListState) {
    LaunchedEffect(state) {
        snapshotFlow { state.firstVisibleItemIndex * 300f + state.firstVisibleItemScrollOffset }.collect { Parallax.y = it }
    }
}

@Composable
fun ParallaxMelden(state: ScrollState) {
    LaunchedEffect(state) { snapshotFlow { state.value.toFloat() }.collect { Parallax.y = it } }
}

/** Zwei weiche Farbflächen, die beim Scrollen langsam wandern. */
@Composable
private fun Wolken(a: Color, b: Color) {
    Canvas(Modifier.fillMaxSize()) {
        val y = if (Einst.bewegterHg) Parallax.y else 0f
        val w = size.width
        val h = size.height
        drawCircle(
            a.copy(alpha = 0.16f), radius = w * 0.75f,
            center = Offset(w * (0.15f + 0.10f * sin(y / 2600f)), h * (0.18f + 0.12f * sin(y / 1700f)))
        )
        drawCircle(
            b.copy(alpha = 0.12f), radius = w * 0.65f,
            center = Offset(w * (0.90f - 0.12f * cos(y / 2100f)), h * (0.78f - 0.14f * sin(y / 1900f)))
        )
    }
}

@Composable
private fun Hintergrund(scheme: ColorScheme, rev: Int) {
    val ctx = LocalContext.current
    val farbe = HG_FARBEN[Einst.hgFarbe.coerceIn(HG_FARBEN.indices)]
    val voll = Modifier.fillMaxSize()
    when (Einst.hgTyp) {
        "farbe" -> {
            Box(voll.background(farbe))
            Wolken(scheme.primary, scheme.tertiary)
        }
        "verlauf" -> {
            Box(voll.background(Brush.verticalGradient(listOf(farbe, scheme.background))))
            Wolken(scheme.primary, scheme.tertiary)
        }
        "foto" -> {
            val bmp = remember(Einst.fotoRev) { ladeFoto(ctx) }
            if (bmp != null) {
                Image(
                    bitmap = bmp, contentDescription = null, contentScale = ContentScale.Crop,
                    modifier = voll
                        .graphicsLayer {
                            val y = if (Einst.bewegterHg) Parallax.y else 0f
                            scaleX = 1.18f
                            scaleY = 1.18f
                            translationY = size.height * 0.07f * sin(y / 1800f)
                            translationX = size.width * 0.03f * cos(y / 2500f)
                        }
                        .blur(Einst.unschaerfe.dp)
                )
            } else {
                Box(voll.background(scheme.background))
            }
        }
        else -> {
            Box(voll.background(scheme.background))
            // Muster mit Tiefe: Wellen, Lichtpunkte, Hügel, Kreise oder schlicht
            StilMuster(scheme, scheme.background.luminance() < 0.3f)
        }
    }
    if (Einst.hgTyp != "standard") {
        Box(voll.background(Color.Black.copy(alpha = Einst.abdunkeln.coerceIn(0f, 0.9f))))
    }
}

/** Textfarbe, die auf dem gewählten Hintergrund lesbar ist. */
@Composable
fun textFarbe(): Color {
    val scheme = MaterialTheme.colorScheme
    return when (Einst.hgTyp) {
        "foto" -> if (Einst.abdunkeln >= 0.35f) Color.White else scheme.onBackground
        "farbe", "verlauf" -> {
            val f = HG_FARBEN[Einst.hgFarbe.coerceIn(HG_FARBEN.indices)]
            val dunkler = Color(
                red = f.red * (1 - Einst.abdunkeln), green = f.green * (1 - Einst.abdunkeln),
                blue = f.blue * (1 - Einst.abdunkeln)
            )
            if (dunkler.luminance() < 0.4f) Color.White else Color.Black
        }
        else -> scheme.onBackground
    }
}

@Composable
fun leisteFarben(): TopAppBarColors {
    val t = textFarbe()
    return TopAppBarDefaults.topAppBarColors(
        containerColor = Color.Transparent,
        scrolledContainerColor = Color.Transparent,
        titleContentColor = t,
        navigationIconContentColor = t,
        actionIconContentColor = t
    )
}

fun ladeFoto(ctx: Context): ImageBitmap? = try {
    val f = File(ctx.filesDir, "hintergrund.jpg")
    if (!f.exists()) {
        null
    } else {
        val o = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(f.path, o)
        var s = 1
        while (o.outWidth / s > 1440 || o.outHeight / s > 2560) s *= 2
        BitmapFactory.decodeFile(f.path, BitmapFactory.Options().apply { inSampleSize = s })?.asImageBitmap()
    }
} catch (e: Exception) {
    DevLog.log("E700", "Hintergrundbild nicht ladbar", e)
    null
}

// ---------- Gemeinsame Bausteine ----------

@Composable
fun Seite(
    titel: String,
    onBack: () -> Unit,
    scroll: ScrollState = rememberScrollState(),
    knopf: @Composable () -> Unit = {},
    inhalt: @Composable ColumnScope.() -> Unit
) {
    ParallaxMelden(scroll)
    Scaffold(
        containerColor = Color.Transparent,
        contentColor = textFarbe(),
        floatingActionButton = {
            Box(Modifier.padding(bottom = spielerPlatz(130.dp, 0.dp))) { knopf() }
        },
        topBar = {
            Column {
                TopAppBar(
                    title = { Text(titel) },
                    colors = leisteFarben(),
                    navigationIcon = {
                        IconButton(onClick = onBack) {
                            Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Zurück")
                        }
                    },
                    actions = { AnbieterChip() }
                )
                UpdateLeiste()
            }
        }
    ) { pad ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .imePadding()
                .verticalScroll(scroll)
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            inhalt()
            Spacer(Modifier.height(untenFrei()))
        }
    }
}

@Composable
fun Karte(titel: String? = null, inhalt: @Composable ColumnScope.() -> Unit) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.weichGroesse().padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            if (titel != null) Text(titel, style = MaterialTheme.typography.titleMedium)
            inhalt()
        }
    }
}

@Composable
fun Feld(
    label: String,
    start: String,
    typ: KeyboardType = KeyboardType.Text,
    passwort: Boolean = false,
    onSave: (String) -> Unit
) {
    var v by remember { mutableStateOf(start) }
    OutlinedTextField(
        value = v,
        onValueChange = {
            v = it
            onSave(it)
        },
        label = { Text(label) },
        singleLine = true,
        visualTransformation = if (passwort) PasswordVisualTransformation() else VisualTransformation.None,
        keyboardOptions = KeyboardOptions(keyboardType = typ),
        modifier = Modifier.fillMaxWidth()
    )
}

@Composable
fun Schalter(text: String, an: Boolean, onChange: (Boolean) -> Unit) {
    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        Text(text, modifier = Modifier.weight(1f))
        Switch(checked = an, onCheckedChange = onChange)
    }
}

@Composable
fun Chips(optionen: List<Pair<String, String>>, aktiv: String, onWahl: (String) -> Unit) {
    Umbruch {
        optionen.forEach { (k, l) ->
            FilterChip(selected = aktiv == k, onClick = { onWahl(k) }, label = { Text(l) })
        }
    }
}

@Composable
fun FarbReihe(farben: List<Color>, aktiv: Int, onWahl: (Int) -> Unit) {
    Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
        farben.forEachIndexed { i, c ->
            Box(
                Modifier
                    .size(40.dp)
                    .clip(CircleShape)
                    .background(c)
                    .border(
                        if (i == aktiv) 3.dp else 1.dp,
                        if (i == aktiv) MaterialTheme.colorScheme.primary else Color.Gray,
                        CircleShape
                    )
                    .clickable { onWahl(i) }
            )
        }
    }
}

@Composable
fun MenuPunkt(text: String, onClick: () -> Unit) {
    Text(
        text,
        style = MaterialTheme.typography.bodyLarge,
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onClick)
            .padding(vertical = 14.dp)
    )
}

fun teilen(ctx: Context, text: String) {
    val i = Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, text)
    ctx.startActivity(Intent.createChooser(i, "Teilen"))
}

fun oeffneUrl(ctx: Context, url: String) {
    try {
        ctx.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
    } catch (e: Exception) {
        DevLog.log("E801", "Link konnte nicht geöffnet werden: $url", e)
    }
}

/** Grundgerüst für die Reiter (ohne Zurück-Pfeil, mit Einstellungen oben rechts). */
@Composable
fun TabGeruest(
    titel: String,
    oeffneEinst: () -> Unit,
    aktionen: @Composable RowScope.() -> Unit = {},
    leisteZeigen: Boolean = true,
    hinweis: androidx.compose.material3.SnackbarHostState? = null,
    inhalt: @Composable (PaddingValues) -> Unit
) {
    Scaffold(
        snackbarHost = { if (hinweis != null) androidx.compose.material3.SnackbarHost(hinweis) },
        containerColor = Color.Transparent,
        contentColor = textFarbe(),
        contentWindowInsets = WindowInsets.statusBars
    ) { pad ->
        LeisteUeberInhalt(
            zeigen = leisteZeigen,
            leiste = {
                TopAppBar(
                    title = { Text(titel) },
                    colors = leisteFarben(),
                    actions = {
                        // Aktiver KI-Anbieter – antippen = schnell wechseln
                        AnbieterChip()
                        aktionen()
                        IconButton(onClick = oeffneEinst, modifier = Modifier.size(40.dp)) {
                            Icon(Icons.Default.Settings, contentDescription = "Einstellungen")
                        }
                    }
                )
                UpdateLeiste()
            }
        ) { inhalt(pad) }
    }
}

/** Platz, den die Titelleiste über der Liste braucht (ohne Statusleiste) – als contentPadding oben einrechnen. */
val LocalLeisteFrei = androidx.compose.runtime.compositionLocalOf { 0.dp }

/** Wie viel der Leiste gerade sichtbar ist (für schwebende Knöpfe unter der Leiste). */
val LocalLeisteJetzt = androidx.compose.runtime.compositionLocalOf { 0.dp }

/**
 * Titelleiste liegt ÜBER der Liste und gleitet beim Scrollen nur nach oben weg.
 * Die Liste darunter ändert dabei ihre Lage nicht – kein Ruckeln.
 */
@Composable
fun LeisteUeberInhalt(
    zeigen: Boolean,
    leiste: @Composable androidx.compose.foundation.layout.ColumnScope.() -> Unit,
    inhalt: @Composable () -> Unit
) {
    var hoehe by remember { mutableIntStateOf(0) }
    val anteil by androidx.compose.animation.core.animateFloatAsState(
        if (zeigen) 1f else 0f, androidx.compose.animation.core.tween(220), label = "leiste"
    )
    val dichte = LocalDensity.current
    val status = WindowInsets.statusBars.getTop(dichte)
    val frei = with(dichte) { (hoehe - status).coerceAtLeast(0).toDp() }
    Box(Modifier.fillMaxSize()) {
        androidx.compose.runtime.CompositionLocalProvider(
            LocalLeisteFrei provides frei,
            LocalLeisteJetzt provides frei * anteil
        ) { inhalt() }
        Column(
            Modifier.fillMaxWidth()
                .onSizeChanged { hoehe = it.height }
                .graphicsLayer {
                    translationY = -hoehe * (1f - anteil)
                    alpha = anteil
                },
            content = leiste
        )
    }
}

/** Lesezeit, Vorlesen, Kopieren und Teilen für einen Text. Die Vorlese-Leiste erscheint unten angeheftet. */
@Composable
fun TextAktionen(text: String, titel: String = "Zusammenfassung", id: String = textId(text), bildUrl: String = "") {
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    val aktiv = Sprecher.textId == id
    val erlaubnis = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { }
    Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(Md.lesezeit(text), style = MaterialTheme.typography.labelSmall)
        Umbruch {
            OutlinedButton(onClick = {
                if (Build.VERSION.SDK_INT >= 33 && !Einst.benachrichtigungGefragt &&
                    ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
                ) {
                    Einst.benachrichtigungGefragt = true
                    erlaubnis.launch(Manifest.permission.POST_NOTIFICATIONS)
                }
                Sprecher.vorlesen(ctx, id, titel, text, bildUrl)
            }, enabled = !aktiv) { Text(if (aktiv) "🔊 Wird vorgelesen" else "🔊 Vorlesen") }
            OutlinedButton(onClick = { clip.setText(AnnotatedString(Md.whatsapp(text))) }) { Text("Kopieren") }
            OutlinedButton(onClick = { teilen(ctx, Md.whatsapp(text)) }) { Text("Teilen") }
        }
    }
}

/** Platz unten, damit die angeheftete Vorlese-Leiste nichts verdeckt. */
@Composable
fun untenFrei(): Dp = spielerPlatz(150.dp, 24.dp)

/** Abstand, der weich mitwandert, wenn die Player-Leiste erscheint oder weggleitet. */
@Composable
fun spielerPlatz(an: Dp, aus: Dp): Dp {
    val da = Sprecher.textId != null && !Sprecher.schliesst
    return androidx.compose.animation.core.animateDpAsState(
        if (da) an else aus, androidx.compose.animation.core.tween(300), label = "spielerPlatz"
    ).value
}

/** Erkennt eigenes Scrollen/Wischen und pausiert dann das automatische Mitscrollen beim Vorlesen. */
fun Modifier.wischenErkennen(): Modifier = pointerInput(Unit) {
    awaitEachGesture {
        val runter = awaitFirstDown(requireUnconsumed = false, pass = PointerEventPass.Initial)
        var weg = 0f
        while (true) {
            val e = awaitPointerEvent(PointerEventPass.Initial)
            val c = e.changes.firstOrNull { it.id == runter.id } ?: break
            if (!c.pressed) break
            weg += (c.position - c.previousPosition).getDistance()
            if (weg > viewConfiguration.touchSlop) {
                if (Sprecher.textId != null) Sprecher.folgen = false
                break
            }
        }
    }
}

/** Dunkle Steuerleiste, unten angeheftet: Satz zurück/vor, Pause/Weiter, Position, Tempo, Zur Stelle, Beenden. */
@Composable
fun VorleseLeiste(modifier: Modifier = Modifier, oeffneVideo: (() -> Unit)? = null) {
    val ctx = LocalContext.current
    val n = Sprecher.saetze.size
    val video = Sprecher.modus == Modus.VIDEO
    val akzent = MaterialTheme.colorScheme.primary
    var warAktiv by remember { mutableStateOf(false) }
    var ziehMs by remember { mutableStateOf<Float?>(null) }
    Surface(
        color = Color(0xF214161C),
        contentColor = Color.White,
        shape = RoundedCornerShape(20.dp),
        shadowElevation = 8.dp,
        modifier = modifier
            .fillMaxWidth()
            .padding(horizontal = 10.dp, vertical = 6.dp)
    ) {
        Column(Modifier.padding(horizontal = 10.dp, vertical = 6.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    (if (video) "🎬 " else if (Sprecher.modus == Modus.KI) "🎙 " else "🔊 ") +
                        Sprecher.titel.ifBlank { if (video) "Video" else "Zusammenfassung" },
                    style = MaterialTheme.typography.labelMedium,
                    maxLines = 1, overflow = TextOverflow.Ellipsis,
                    modifier = Modifier
                        .weight(1f)
                        .then(if (video && oeffneVideo != null) Modifier.clickable { oeffneVideo() } else Modifier),
                    color = Color.White.copy(alpha = 0.85f)
                )
                if (!video && !Sprecher.folgen) {
                    TextButton(onClick = { Sprecher.folgen = true }) { Text("↧ Zur Stelle", color = akzent) }
                }
                if (video && oeffneVideo != null) {
                    TextButton(onClick = oeffneVideo) { Text("Bild", color = akzent) }
                }
                IconButton(onClick = { Sprecher.ausklingen(ctx) }) {
                    Icon(Icons.Default.Close, contentDescription = "Beenden", tint = Color.White)
                }
            }
            Row(verticalAlignment = Alignment.CenterVertically) {
                TextButton(onClick = { Sprecher.zurueck(ctx) }) {
                    Text(if (video) "⏪ 10" else "⏮", fontSize = if (video) 16.sp else 22.sp, color = Color.White)
                }
                Box(
                    Modifier
                        .size(48.dp)
                        .clip(CircleShape)
                        .background(akzent)
                        .clickable { if (Sprecher.spricht) Sprecher.pause() else Sprecher.weiter(ctx) },
                    contentAlignment = Alignment.Center
                ) {
                    WiedergabeSymbol(Sprecher.spricht, MaterialTheme.colorScheme.onPrimary)
                }
                TextButton(onClick = { Sprecher.vor(ctx) }) {
                    Text(if (video) "10 ⏩" else "⏭", fontSize = if (video) 16.sp else 22.sp, color = Color.White)
                }
                Spacer(Modifier.weight(1f))
                Text(
                    when {
                        Sprecher.laedt && video -> "Lädt …"
                        Sprecher.laedt -> "Stimme wird erzeugt …"
                        video -> Sprecher.zeit(ziehMs?.toLong() ?: Sprecher.posMs) + " / " + Sprecher.zeit(Sprecher.dauerMs)
                        else -> "${Sprecher.index + 1}/$n"
                    },
                    style = MaterialTheme.typography.labelMedium, color = Color.White.copy(alpha = 0.8f)
                )
                TextButton(onClick = { Sprecher.tempoSetzen(ctx, Sprecher.naechstesTempo()) }) {
                    Text(tempoText(Einst.tempo), color = Color.White)
                }
            }
            val farben = SliderDefaults.colors(
                thumbColor = akzent,
                activeTrackColor = akzent,
                inactiveTrackColor = Color.White.copy(alpha = 0.25f),
                activeTickColor = Color.Transparent,
                inactiveTickColor = Color.Transparent
            )
            if (video) {
                val dauer = Sprecher.dauerMs.toFloat()
                if (dauer > 0f) {
                    Slider(
                        value = (ziehMs ?: Sprecher.posMs.toFloat()).coerceIn(0f, dauer),
                        onValueChange = { ziehMs = it },
                        onValueChangeFinished = {
                            ziehMs?.let { Sprecher.suche(it.toLong()) }
                            ziehMs = null
                        },
                        valueRange = 0f..dauer,
                        colors = farben,
                        modifier = Modifier.height(28.dp)
                    )
                }
            } else if (n > 1) {
                Slider(
                    value = Sprecher.index.toFloat().coerceIn(0f, (n - 1).toFloat()),
                    onValueChange = {
                        Sprecher.folgen = false
                        if (Sprecher.spricht) {
                            warAktiv = true
                            Sprecher.pause()
                        }
                        Sprecher.index = it.roundToInt()
                    },
                    onValueChangeFinished = {
                        if (warAktiv) {
                            warAktiv = false
                            Sprecher.weiter(ctx)
                        }
                    },
                    valueRange = 0f..(n - 1).toFloat(),
                    steps = (n - 2).coerceIn(0, 200),
                    colors = farben,
                    modifier = Modifier.height(28.dp)
                )
            }
        }
    }
}

/** Einheitlicher, größerer Artikeltitel (ein Drittel größer als vorher). */
@Composable
fun titelStil(): TextStyle = MaterialTheme.typography.titleSmall.copy(
    fontSize = 19.sp, lineHeight = 25.sp, fontWeight = FontWeight.Bold,
    // Buchschrift für Titel (abschaltbar unter Aussehen)
    fontFamily = if (Einst.buchSchrift) androidx.compose.ui.text.font.FontFamily.Serif else androidx.compose.ui.text.font.FontFamily.Default
)

/** Kleines farbiges Abzeichen, z. B. „EIL“ oder „▶ Video“. */
@Composable
fun Abzeichen(text: String, farbe: Color, schrift: Color = Color.White) {
    Box(
        Modifier
            .clip(RoundedCornerShape(6.dp))
            .background(farbe)
            .padding(horizontal = 7.dp, vertical = 2.dp)
    ) {
        Text(text, color = schrift, style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.Bold)
    }
}

/** Knopfreihe, die bei Platzmangel automatisch in die nächste Zeile umbricht. */
@OptIn(ExperimentalLayoutApi::class)
@Composable
fun Umbruch(abstand: Dp = 8.dp, inhalt: @Composable () -> Unit) {
    FlowRow(
        horizontalArrangement = Arrangement.spacedBy(abstand),
        verticalArrangement = Arrangement.spacedBy(4.dp)
    ) { inhalt() }
}

fun tempoText(t: Float): String = when {
    kotlin.math.abs(t - 0.75f) < 0.05f -> "0,75×"
    kotlin.math.abs(t - 1.25f) < 0.05f -> "1,25×"
    kotlin.math.abs(t - 1.5f) < 0.05f -> "1,5×"
    kotlin.math.abs(t - 1.75f) < 0.05f -> "1,75×"
    kotlin.math.abs(t - 2f) < 0.05f -> "2×"
    else -> "1×"
}

/** Exakt mittiges Play-/Pause-Symbol (gezeichnet statt Schriftzeichen). */
@Composable
fun WiedergabeSymbol(pause: Boolean, farbe: Color, groesse: Dp = 22.dp) {
    Canvas(Modifier.size(groesse)) {
        val w = size.width
        val h = size.height
        if (pause) {
            val balken = w * 0.26f
            drawRect(farbe, topLeft = Offset(w * 0.18f, h * 0.12f), size = androidx.compose.ui.geometry.Size(balken, h * 0.76f))
            drawRect(farbe, topLeft = Offset(w * 0.56f, h * 0.12f), size = androidx.compose.ui.geometry.Size(balken, h * 0.76f))
        } else {
            // Dreieck optisch zentriert (Schwerpunkt in der Mitte)
            val pfad = androidx.compose.ui.graphics.Path().apply {
                moveTo(w * 0.28f, h * 0.12f)
                lineTo(w * 0.88f, h * 0.5f)
                lineTo(w * 0.28f, h * 0.88f)
                close()
            }
            drawPath(pfad, farbe)
        }
    }
}

/** Ist die Liste ganz oben? (Die Titelleiste ist nur dann zu sehen.) */
@Composable
fun ganzOben(state: androidx.compose.foundation.lazy.LazyListState): Boolean {
    val oben by remember(state) { derivedStateOf { state.firstVisibleItemIndex == 0 && state.firstVisibleItemScrollOffset == 0 } }
    return oben
}

// ---------- 3.3: weiches Auf- und Zuklappen ----------

/** Auf ~0,25 s (gleitet auf und blendet ein), zu ~0,2 s. Respektiert „Animationen entfernen“ von Android. */
@Composable
fun Aufklappen(
    offen: Boolean,
    abstand: Dp = 8.dp,
    modifier: Modifier = Modifier,
    inhalt: @Composable ColumnScope.() -> Unit
) {
    androidx.compose.animation.AnimatedVisibility(
        visible = offen,
        modifier = modifier,
        enter = androidx.compose.animation.expandVertically(
            androidx.compose.animation.core.tween(250, easing = androidx.compose.animation.core.FastOutSlowInEasing),
            expandFrom = Alignment.Top
        ) + androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(250)),
        exit = androidx.compose.animation.shrinkVertically(
            androidx.compose.animation.core.tween(200, easing = androidx.compose.animation.core.FastOutSlowInEasing),
            shrinkTowards = Alignment.Top
        ) + androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(150))
    ) {
        androidx.compose.foundation.layout.Column(verticalArrangement = Arrangement.spacedBy(abstand)) { inhalt() }
    }
}

/** Pfeil, der sich beim Auf- und Zuklappen weich dreht. */
@Composable
fun KlappPfeil(offen: Boolean, farbe: Color, groesse: Dp = 24.dp) {
    val winkel = androidx.compose.animation.core.animateFloatAsState(
        if (offen) 180f else 0f, androidx.compose.animation.core.tween(250), label = "pfeil"
    ).value
    Icon(
        androidx.compose.material.icons.Icons.Default.KeyboardArrowDown,
        contentDescription = if (offen) "Einklappen" else "Ausklappen",
        tint = farbe,
        modifier = Modifier.size(groesse).graphicsLayer { rotationZ = winkel }
    )
}

/** Größe ändert sich weich statt zu springen. */
fun Modifier.weichGroesse(): Modifier = this.animateContentSize(
    androidx.compose.animation.core.tween(250, easing = androidx.compose.animation.core.FastOutSlowInEasing)
)

/** Kleiner ▶/⏸-Knopf (z. B. neben dem Aufklapp-Pfeil) – liest auch zugeklappt vor. */
@Composable
fun VorleseKnopf(
    text: String,
    titel: String = "Zusammenfassung",
    id: String = textId(text),
    bildUrl: String = "",
    farbe: Color = androidx.compose.material3.LocalContentColor.current
) {
    val ctx = LocalContext.current
    val aktiv = Sprecher.textId == id
    val laeuft = aktiv && Sprecher.spricht
    IconButton(
        onClick = {
            when {
                laeuft -> Sprecher.pause()
                aktiv -> Sprecher.weiter(ctx)
                else -> Sprecher.vorlesen(ctx, id, titel, text, bildUrl)
            }
        },
        enabled = text.isNotBlank(),
        modifier = Modifier.size(40.dp)
    ) {
        Text(if (laeuft) "⏸" else "▶", color = farbe, fontSize = 20.sp)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Themen.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Themen.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import java.util.concurrent.atomic.AtomicBoolean

/**
 * Themen-Filter: Jeder Artikel bekommt ein Thema – zuerst aus der Rubrik der Seite (RSS „category“),
 * dann aus der Adresse (/sport/, /politik/ …), zuletzt per KI (50 Titel pro Anfrage, gespeichert).
 */
object Themen {
    const val SONST = "Sonstiges"
    val STANDARD = listOf("Politik", "Wirtschaft", "Sport", "Soziales", "Wissen & Technik", "Kultur", "Panorama", "Gesundheit")

    // Reihenfolge der Prüfung: genauere Themen zuerst (z. B. „Umwelt“ vor „Politik“)
    private val WOERTER: List<Pair<String, List<String>>> = listOf(
        "Gesundheit" to listOf("gesundheit", "medizin", "ernaehrung", "ernährung", "fitness", "health", "krankheit", "pflege", "corona", "ratgeber/gesundheit"),
        "Sport" to listOf("sport", "fussball", "fußball", "bundesliga", "formel", "tennis", "olympia", "handball", "motorsport", "basketball", "eishockey", "football"),
        "Wirtschaft" to listOf("wirtschaft", "finanzen", "boerse", "börse", "geld", "unternehmen", "business", "economy", "verbraucher", "immobilien", "konjunktur", "money", "markt"),
        "Wissen & Technik" to listOf("wissen", "wissenschaft", "technik", "technologie", "digital", "tech", "netzwelt", "computer", "internet", "forschung", "science", "umwelt", "klima", "auto", "mobilitaet", "mobilität", "raumfahrt", "games"),
        "Kultur" to listOf("kultur", "kino", "film", "musik", "buch", "buecher", "bücher", "literatur", "theater", "kunst", "medien", "fernsehen", "unterhaltung", "feuilleton", "serie", "streaming"),
        "Soziales" to listOf("gesellschaft", "soziales", "sozial", "familie", "bildung", "schule", "leben", "karriere", "rente", "arbeit", "migration", "religion", "kirche"),
        "Politik" to listOf("politik", "inland", "ausland", "bundestag", "wahl", "europa", "international", "politics", "world", "regierung", "krieg", "nahost", "ukraine", "usa", "meinung", "kommentar"),
        "Panorama" to listOf("panorama", "vermischtes", "regional", "lokal", "unglueck", "unglück", "kriminal", "polizei", "blaulicht", "promi", "stars", "people", "leute", "aus-aller-welt", "aus aller welt", "news/welt", "wetter", "reisen")
    )

    private val SYMBOLE = mapOf(
        "Politik" to "🏛", "Wirtschaft" to "💶", "Sport" to "⚽", "Soziales" to "🤝", "Wissen & Technik" to "🔬",
        "Kultur" to "🎭", "Panorama" to "🌍", "Gesundheit" to "🩺", SONST to "📰"
    )

    fun symbol(t: String): String = SYMBOLE[t] ?: "🏷"

    /** Alle Themen in deiner Reihenfolge (auch eigene, auch ausgeblendete). */
    fun reihe(): List<String> {
        val r = Einst.themenReihe.split("|").map { it.trim() }.filter { it.isNotEmpty() && it != SONST }
        return if (r.isEmpty()) STANDARD else r
    }

    fun ausgeblendet(): Set<String> = Einst.themenAus.split("|").filter { it.isNotBlank() }.toSet()

    /** Themen für die Chip-Leiste: sichtbare in deiner Reihenfolge, „Sonstiges“ am Ende. */
    fun sichtbar(): List<String> = reihe().filter { it !in ausgeblendet() } + SONST

    fun eigene(): List<String> = reihe().filter { it !in STANDARD }

    fun speichern(reihe: List<String>, aus: Set<String> = ausgeblendet()) {
        Einst.themenReihe = reihe.distinct().joinToString("|")
        Einst.themenAus = aus.filter { it in reihe }.joinToString("|")
    }

    fun verschieben(t: String, richtung: Int) {
        val r = reihe().toMutableList()
        val i = r.indexOf(t)
        val j = i + richtung
        if (i < 0 || j !in r.indices) return
        r[i] = r[j].also { r[j] = r[i] }
        speichern(r)
    }

    fun umschalten(t: String) {
        val aus = ausgeblendet()
        speichern(reihe(), if (t in aus) aus - t else aus + t)
    }

    fun hinzufuegen(ctx: Context, t: String) {
        val name = t.trim().replace("|", "")
        if (name.isEmpty() || name.equals(SONST, true) || reihe().any { it.equals(name, true) }) return
        speichern(reihe() + name)
        // Bisher „Sonstiges“ noch einmal einordnen – vielleicht passt das neue Thema
        Db.get(ctx).sonstigesNeu()
        imHintergrund(ctx)
        Live.rev++
    }

    fun entfernen(t: String) {
        if (t in STANDARD) return
        speichern(reihe() - t)
    }

    // Reine Fachseiten: die Seite selbst verrät das Thema (geht vor Rubrik und KI)
    private val SEITEN: List<Pair<String, List<String>>> = listOf(
        "Sport" to listOf(
            "galopp", "trabrenn", "pferdesport", "reitsport", "reiter", "kicker", "sportschau", "sport1", "sport.de", "spox", "ran.de",
            "transfermarkt", "fussball", "fußball", "bvb", "schwatzgelb", "reviersport", "11freunde", "motorsport", "formel1",
            "laola", "handball", "eishockey", "basketball", "tennis", "radsport", "leichtathletik", "sportbild"
        ),
        "Wissen & Technik" to listOf("heise", "golem", "t3n", "computerbase", "chip.de", "netzwelt", "spektrum", "scinexx", "wissenschaft"),
        "Wirtschaft" to listOf("finanzen.net", "boerse", "börse", "handelsblatt", "wiwo", "manager-magazin", "capital.de", "finanztip"),
        "Gesundheit" to listOf("aerzteblatt", "ärzteblatt", "apotheken-umschau", "gesundheit", "netdoktor")
    )

    private fun ausSeite(text: String): String? {
        val t = text.lowercase()
        if (t.isBlank()) return null
        for ((thema, woerter) in SEITEN) if (woerter.any { t.contains(it) }) return thema
        return null
    }

    /** Thema aus Seite, Rubrik und Adresse – leer, wenn nichts passt (dann entscheidet die KI). */
    fun ausQuelle(kategorie: String, link: String, seite: String = ""): String {
        val host = try {
            android.net.Uri.parse(link).host ?: ""
        } catch (_: Exception) {
            ""
        }
        if (!host.contains("news.google.")) ausSeite(host)?.let { return it }
        ausSeite(seite)?.let { return it }
        val k = kategorie.lowercase().trim()
        if (k.isNotEmpty()) suche(k, false)?.let { return it }
        val pfad = try {
            val segs = android.net.Uri.parse(link).pathSegments.orEmpty()
            // Letztes Stück ist meist der Artikelname – nur Rubrik-Teile davor
            segs.dropLast(1).take(3).filter { it.length in 2..30 && !it.any(Char::isDigit) }.joinToString("/").lowercase()
        } catch (_: Exception) {
            ""
        }
        if (pfad.isNotEmpty()) suche(pfad, true)?.let { return it }
        return ""
    }

    private fun suche(text: String, pfad: Boolean): String? {
        for (e in eigene()) if (text.contains(e.lowercase())) return e
        val teile = if (pfad) text.split('/', '-', '_') else emptyList()
        for ((thema, woerter) in WOERTER) {
            val treffer = if (pfad) woerter.any { w -> teile.any { it == w || (w.length >= 5 && it.startsWith(w)) } || text.contains(w) && w.contains('/') }
            else woerter.any { text.contains(it) }
            if (treffer) return thema
        }
        return null
    }

    /** Anzeige-Thema: eigene Themen im Titel haben Vorrang, sonst das gespeicherte. */
    fun von(a: FeedArtikel): String {
        val eigene = eigene()
        if (eigene.isNotEmpty()) {
            val t = (a.titel + " " + a.beschreibung).lowercase()
            eigene.firstOrNull { t.contains(it.lowercase()) }?.let { return it }
        }
        val t = a.thema
        return if (t.isBlank() || t !in reihe()) SONST else t
    }

    // ---------- Auswahl je Feed-Tab (Alle bzw. jede Region) ----------
    fun wahl(tab: String = Einst.feedWahl): Set<String> =
        Einst.beobachten().let { (Einst.p.getString("themen_wahl_$tab", "") ?: "").split("|").filter { it.isNotBlank() }.toSet() }

    fun setzeWahl(tab: String, w: Set<String>) = Einst.put { putString("themen_wahl_$tab", w.joinToString("|")) }

    // ---------- Hintergrund-Einordnung ----------
    private val bereich = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val laeuft = AtomicBoolean(false)

    fun imHintergrund(ctx: Context) {
        if (!laeuft.compareAndSet(false, true)) return
        val app = ctx.applicationContext
        bereich.launch {
            try {
                einordnen(app)
            } catch (e: Exception) {
                DevLog.log("E471", "Themen-Einordnung fehlgeschlagen", e)
            } finally {
                laeuft.set(false)
            }
        }
    }

    /** Einmal pro Version: Artikel von Fachseiten (z. B. GaloppOnline → Sport) neu einordnen. */
    private fun nachpruefen(ctx: Context) {
        if (Einst.themenGeprueft == BuildConfig.VERSION_NAME) return
        val db = Db.get(ctx)
        val w = db.writableDatabase
        w.rawQuery("SELECT link, IFNULL(quelle, '') || ' ' || IFNULL(herkunft, '') || ' ' || IFNULL(herkunft_url, ''), IFNULL(thema, '') FROM feed WHERE weg = 0", null).use { c ->
            while (c.moveToNext()) {
                val t = ausQuelle("", c.getString(0), c.getString(1))
                if (t.isNotEmpty() && t != c.getString(2)) db.setThema(c.getString(0), t)
            }
        }
        Einst.themenGeprueft = BuildConfig.VERSION_NAME
        Live.rev++
    }

    private fun einordnen(ctx: Context) {
        nachpruefen(ctx)
        val db = Db.get(ctx)
        var offen = db.ohneThema(300)
        if (offen.isEmpty()) return
        // 1. Ältere Artikel über die Adresse einordnen (kostenlos)
        var geaendert = false
        val rest = mutableListOf<OhneThema>()
        for (o in offen) {
            val t = ausQuelle("", o.link, o.quelle + " " + o.herkunftUrl)
            if (t.isNotEmpty()) {
                db.setThema(o.link, t)
                geaendert = true
            } else {
                rest += o
            }
        }
        if (geaendert) Live.rev++
        offen = rest.take(150)
        // 2. Rest per KI – nur mit Schalter und hinterlegtem Key
        if (offen.isEmpty() || !Einst.kiThemen || !Einst.bereit(Einst.anbieter)) return
        val themen = reihe()
        for (block in offen.chunked(50)) {
            val zuordnung = try {
                // Mit Quelle – „150k Umsatz in Wambel“ ist bei GaloppOnline Sport, nicht Wirtschaft
                Ai.themenEinordnen(block.map { "${it.titel} (${it.quelle})" }, themen)
            } catch (e: Exception) {
                DevLog.log("E471", "KI-Themen: ${e.message}")
                return
            }
            block.forEachIndexed { i, o -> db.setThema(o.link, zuordnung[i] ?: SONST) }
            Live.rev++
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Ueberblick.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Ueberblick.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import org.json.JSONArray
import org.json.JSONObject

/** Gespeicherter News-Überblick (bleibt auch nach einem Neustart erhalten). */
object Ueberblick {
    data class Eintrag(val link: String, val titel: String, val quelle: String, val bild: String, val google: Boolean)

    fun speichern(text: String, artikel: List<FeedArtikel>) {
        val a = JSONArray()
        artikel.forEach {
            a.put(
                JSONObject().put("l", it.link).put("t", it.titel).put("q", it.anzeige)
                    .put("b", if (it.bild.startsWith("http")) it.bild else "").put("g", it.istGoogle)
            )
        }
        Einst.put {
            putString("ub_text", text)
            putLong("ub_ts", System.currentTimeMillis())
            putString("ub_artikel", a.toString())
        }
    }

    fun text(): String {
        Einst.beobachten()
        return Einst.p.getString("ub_text", "") ?: ""
    }

    fun zeit(): Long {
        Einst.beobachten()
        return Einst.p.getLong("ub_ts", 0L)
    }

    fun artikel(): List<Eintrag> {
        Einst.beobachten()
        val roh = Einst.p.getString("ub_artikel", "[]") ?: "[]"
        return try {
            val a = JSONArray(roh)
            (0 until a.length()).map {
                val o = a.getJSONObject(it)
                Eintrag(o.getString("l"), o.optString("t"), o.optString("q"), o.optString("b"), o.optBoolean("g"))
            }
        } catch (_: Exception) {
            emptyList()
        }
    }

    fun loeschen() = Einst.put {
        remove("ub_text")
        remove("ub_ts")
        remove("ub_artikel")
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiAntwort.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiAntwort.kt' <<'AISNIP_EOF'
@file:OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class)

package com.mishkarockheart.aisnip

import android.widget.Toast
import androidx.activity.compose.BackHandler
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.Send
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.SuggestionChip
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.rememberNestedScrollInteropConnection
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.text.TextRange
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.emoji2.emojipicker.EmojiPickerView
import kotlinx.coroutines.launch
import androidx.compose.foundation.relocation.bringIntoViewRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.foundation.layout.ime
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.layout.size
import androidx.compose.ui.draw.alpha

/**
 * Eingabefeld wie bei WhatsApp: 😊 links tauscht die Tastatur gegen alle Emojis (zuletzt benutzte oben,
 * Hautton per langem Druck), ⌨ holt die Tastatur zurück. Senden sitzt im Feld und auf der Tastatur.
 */
@Composable
fun AntwortFeld(
    text: String,
    onText: (String) -> Unit,
    label: String,
    sendenAktiv: Boolean,
    onSenden: () -> Unit,
    modifier: Modifier = Modifier,
    kompakt: Boolean = false,
    extra: (@Composable () -> Unit)? = null
) {
    var wert by remember { mutableStateOf(TextFieldValue(text, TextRange(text.length))) }
    // Änderungen von außen (z. B. Feld nach dem Senden leeren, Vorschlag übernehmen)
    LaunchedEffect(text) {
        if (wert.text != text) wert = TextFieldValue(text, TextRange(text.length))
    }
    val aktuell by rememberUpdatedState(wert)
    val melden by rememberUpdatedState(onText)
    var emojis by remember { mutableStateOf(false) }
    val tastatur = LocalSoftwareKeyboardController.current
    val fokus = remember { FocusRequester() }
    val quelle = remember { MutableInteractionSource() }
    val gedrueckt by quelle.collectIsPressedAsState()
    LaunchedEffect(gedrueckt) { if (gedrueckt) emojis = false }
    BackHandler(enabled = emojis) { emojis = false }
    // Beim Tippen ins Feld: Feld samt Senden über die Tastatur schieben
    val sichtbar = remember { androidx.compose.foundation.relocation.BringIntoViewRequester() }
    var hatFokus by remember { mutableStateOf(false) }
    val tastaturHoehe = androidx.compose.foundation.layout.WindowInsets.ime.getBottom(androidx.compose.ui.platform.LocalDensity.current)
    LaunchedEffect(hatFokus, tastaturHoehe, emojis) {
        if (hatFokus || emojis) {
            kotlinx.coroutines.delay(150)
            sichtbar.bringIntoView()
        }
    }

    val etikett: (@Composable () -> Unit)? = if (kompakt) null else {
        { Text(label) }
    }
    val platzhalter: (@Composable () -> Unit)? = if (!kompakt) null else {
        { Text(label, maxLines = 1, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis) }
    }
    Column(modifier.bringIntoViewRequester(sichtbar)) {
        OutlinedTextField(
            value = wert,
            onValueChange = {
                wert = it
                onText(it.text)
            },
            label = etikett,
            placeholder = platzhalter,
            shape = if (kompakt) androidx.compose.foundation.shape.RoundedCornerShape(26.dp) else androidx.compose.material3.OutlinedTextFieldDefaults.shape,
            maxLines = 5,
            interactionSource = quelle,
            leadingIcon = {
                IconButton(onClick = {
                    if (emojis) {
                        emojis = false
                        fokus.requestFocus()
                        tastatur?.show()
                    } else {
                        tastatur?.hide()
                        emojis = true
                    }
                }) { Text(if (emojis) "⌨" else "😊", fontSize = 20.sp) }
            },
            trailingIcon = {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    extra?.invoke()
                    IconButton(onClick = onSenden, enabled = sendenAktiv) {
                        Icon(Icons.AutoMirrored.Filled.Send, contentDescription = "Senden", tint = MaterialTheme.colorScheme.primary)
                    }
                }
            },
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Send),
            keyboardActions = KeyboardActions(onSend = { if (sendenAktiv) onSenden() }),
            modifier = Modifier.fillMaxWidth().focusRequester(fokus).onFocusChanged { hatFokus = it.isFocused }
        )
        if (emojis) {
            // Farben passend zum App-Akzent; Scrollen der Emoji-Liste innerhalb der scrollenden Seite
            val akzent = MaterialTheme.colorScheme.primary.toArgb()
            val grau = MaterialTheme.colorScheme.onSurfaceVariant.toArgb()
            val dunkel = MaterialTheme.colorScheme.surface.luminance() < 0.5f
            AndroidView(
                factory = { c ->
                    val thema = android.view.ContextThemeWrapper(
                        c, if (dunkel) android.R.style.Theme_DeviceDefault else android.R.style.Theme_DeviceDefault_Light
                    )
                    EmojiPickerView(thema).apply {
                        viewTreeObserver.addOnGlobalLayoutListener { emojiFarben(this, akzent, grau) }
                        emojiGridColumns = 9
                        setOnEmojiPickedListener { item ->
                            val w = aktuell
                            val von = minOf(w.selection.start, w.selection.end).coerceIn(0, w.text.length)
                            val bis = maxOf(w.selection.start, w.selection.end).coerceIn(0, w.text.length)
                            val neu = w.text.replaceRange(von, bis, item.emoji)
                            wert = TextFieldValue(neu, TextRange(von + item.emoji.length))
                            melden(neu)
                        }
                    }
                },
                update = { emojiFarben(it, akzent, grau) },
                modifier = Modifier
                    .fillMaxWidth()
                    .height(290.dp)
                    .nestedScroll(rememberNestedScrollInteropConnection())
            )
        }
    }
}

/**
 * Antworten in einer Chat-Karte: ↩ direkt über das Antwortfeld der Benachrichtigung, sonst 💬 über den Messenger.
 * Discord: in den Kanal oder „@User antworten“ (mit Erwähnung). Dazu KI-Vorschläge und „Als gelesen“.
 */
@Composable
fun AntwortBereich(
    key: String,
    liste: List<Msg>,
    knoepfe: Boolean = true,
    zusatz: @Composable androidx.compose.foundation.layout.RowScope.() -> Unit = {}
) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var text by remember(key) { mutableStateOf("") }
    var vorschlaege by remember(key) { mutableStateOf<List<String>>(emptyList()) }
    var laedt by remember(key) { mutableStateOf(false) }
    var meldung by remember(key) { mutableStateOf<String?>(null) }
    val direkt = Antworten.direkt.containsKey(key)
    val pkg = liste.firstOrNull()?.pkg ?: ""
    val discord = pkg == "com.discord"
    val chatName = liste.firstOrNull()?.chat ?: ""
    // Einzelchat: alle Absender (außer „Ich“) heißen wie der Chat
    val einzel = liste.filter { it.sender != "Ich" }.all { it.sender == chatName }
    var kontakteOk by remember { mutableStateOf(Antworten.kontakteErlaubt(ctx)) }
    val kontakte = androidx.activity.compose.rememberLauncherForActivityResult(
        androidx.activity.result.contract.ActivityResultContracts.RequestPermission()
    ) { kontakteOk = it }
    val absender = liste.map { it.sender }.filter { it != "Ich" }.distinct()
    var modus by remember(key) { mutableStateOf("kanal") }
    var an by remember(key) { mutableStateOf(absender.firstOrNull() ?: "") }

    fun fertigerText(): String {
        if (!discord || modus != "user" || an.isBlank()) return text.trim()
        val id = Antworten.discordId(ctx, key, an)
        return (if (id != null) "<@$id> " else "@$an ") + text.trim()
    }

    fun senden() {
        val t = fertigerText()
        if (t.isBlank()) return
        if (Antworten.senden(ctx, key, t)) {
            Toast.makeText(ctx, "Gesendet ✓", Toast.LENGTH_SHORT).show()
            text = ""
            vorschlaege = emptyList()
            Gelesen.markiere(ctx, liste)
        } else {
            meldung = Antworten.ueberMessenger(ctx, key, t, pkg, if (einzel) chatName else null)
        }
    }

    val tastaturOffen = WindowInsets.ime.getBottom(androidx.compose.ui.platform.LocalDensity.current) > 0
    Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
        if (discord) {
            Umbruch(6.dp) {
                FilterChip(selected = modus == "kanal", onClick = { modus = "kanal" }, label = { Text("In den Kanal") })
                FilterChip(selected = modus == "user", onClick = { modus = "user" }, label = { Text("@User antworten") })
            }
            if (modus == "user" && absender.isNotEmpty()) {
                Umbruch(6.dp) {
                    absender.take(8).forEach { s ->
                        FilterChip(selected = an == s, onClick = { an = s }, label = { Text("@$s") })
                    }
                }
                Text(
                    if (Antworten.discordId(ctx, key, an) != null) "@$an wird erwähnt und angepingt."
                    else "@$an steht als Text davor (Discord hat keine Nutzer-ID mitgeschickt).",
                    style = MaterialTheme.typography.bodySmall
                )
            }
        }
        // KI-Antwortvorschläge: gleiten über dem Feld auf, seitlich wischbar
        Aufklappen(vorschlaege.isNotEmpty(), abstand = 0.dp) {
            Row(
                Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(6.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                vorschlaege.forEach { v ->
                    SuggestionChip(onClick = { text = v }, label = { Text(v, maxLines = 2) }, modifier = Modifier.widthIn(max = 260.dp))
                }
                IconButton(onClick = { vorschlaege = emptyList() }) { Text("✕", color = MaterialTheme.colorScheme.onSurfaceVariant) }
            }
        }
        AntwortFeld(
            text = text,
            onText = { text = it },
            label = when {
                discord && modus == "user" -> "Antwort an @$an …"
                direkt -> "Antwort an $chatName …"
                else -> "Über den Messenger an $chatName …"
            },
            sendenAktiv = text.isNotBlank(),
            onSenden = { senden() },
            kompakt = true,
            extra = {
                IconButton(
                    onClick = {
                        if (!laedt) {
                            laedt = true
                            scope.launch {
                                try {
                                    vorschlaege = Antworten.vorschlaege(liste)
                                } catch (e: Exception) {
                                    meldung = if (e is AiFehler) "${e.code}: ${e.message}" else "E999: ${e.javaClass.simpleName}"
                                } finally {
                                    laedt = false
                                }
                            }
                        }
                    }
                ) {
                    if (laedt) androidx.compose.material3.CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
                    else Text("✨", fontSize = 20.sp)
                }
            }
        )
        // Knöpfe: gleiten beim Hochscrollen und bei offener Tastatur weg
        androidx.compose.animation.AnimatedVisibility(
            visible = knoepfe && !tastaturOffen,
            enter = androidx.compose.animation.expandVertically(androidx.compose.animation.core.tween(220)) +
                androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(220)),
            exit = androidx.compose.animation.shrinkVertically(androidx.compose.animation.core.tween(200)) +
                androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(150))
        ) {
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) {
                LeistenKnopf("💬", if (discord) "Discord" else "Chat") {
                    meldung = Antworten.ueberMessenger(ctx, key, fertigerText(), pkg, if (einzel) chatName else null)
                }
                if (Antworten.gelesen.containsKey(key)) {
                    LeistenKnopf("✓", "Gelesen") {
                        if (Antworten.alsGelesen(ctx, key)) Gelesen.markiere(ctx, liste)
                        meldung = "Im Messenger als gelesen markiert"
                    }
                }
                zusatz()
            }
        }
        if (!direkt && einzel && (pkg == "com.whatsapp" || pkg == "com.whatsapp.w4b") && !kontakteOk && Antworten.nummer(ctx, key) == null) {
            TextButton(onClick = { kontakte.launch(android.Manifest.permission.READ_CONTACTS) }) {
                Text("📇 Kontakte erlauben – dann steht dein Text direkt im WhatsApp-Feld", style = MaterialTheme.typography.bodySmall)
            }
        }
        if (discord && modus == "user") {
            Text(
                "Echte Antwort mit Zitat: „💬 Discord“ öffnet den Kanal, dein Text liegt in der Zwischenablage – Nachricht lange drücken → Antworten → einfügen.",
                style = MaterialTheme.typography.bodySmall
            )
        }
        meldung?.let { Text(it, style = MaterialTheme.typography.bodySmall) }
    }
}

/** Kompakter Knopf der Antwortleiste: Symbol oben, kurze Beschriftung darunter. */
@OptIn(androidx.compose.material3.ExperimentalMaterial3Api::class)
@Composable
fun androidx.compose.foundation.layout.RowScope.LeistenKnopf(
    symbol: String,
    text: String,
    hervor: Boolean = false,
    aktiv: Boolean = true,
    gewicht: Float = 1f,
    onClick: () -> Unit
) {
    androidx.compose.material3.Surface(
        onClick = onClick,
        enabled = aktiv,
        shape = androidx.compose.foundation.shape.RoundedCornerShape(16.dp),
        color = if (hervor) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.surfaceContainerHighest,
        contentColor = if (hervor) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface,
        modifier = Modifier.weight(gewicht).height(48.dp)
    ) {
        Column(
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.Center,
            modifier = Modifier.alpha(if (aktiv) 1f else 0.5f)
        ) {
            Text(symbol, fontSize = 16.sp, lineHeight = 18.sp)
            Text(text, style = MaterialTheme.typography.labelSmall, maxLines = 1, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis)
        }
    }
}

/**
 * Färbt die Kategorie-Reiter der Emoji-Auswahl im App-Akzent (gewählt) bzw. grau und den Unterstrich im Akzent.
 * Schaltet außerdem verschachteltes Scrollen ein, damit die Emoji-Liste innerhalb der Seite scrollt.
 */
private fun emojiFarben(v: android.view.View, akzent: Int, grau: Int) {
    val ctx = v.context
    val strich = ctx.resources.getIdentifier("emoji_picker_header_underline", "id", ctx.packageName)
    val farben = android.content.res.ColorStateList(
        arrayOf(intArrayOf(android.R.attr.state_selected), intArrayOf(android.R.attr.state_activated), intArrayOf()),
        intArrayOf(akzent, akzent, grau)
    )
    fun gehe(x: android.view.View) {
        if (x is android.widget.ImageView && x.imageTintList != farben) x.imageTintList = farben
        if (strich != 0 && x.id == strich) x.setBackgroundColor(akzent)
        if (x.javaClass.name.contains("RecyclerView")) androidx.core.view.ViewCompat.setNestedScrollingEnabled(x, true)
        if (x is android.view.ViewGroup) for (i in 0 until x.childCount) gehe(x.getChildAt(i))
    }
    gehe(v)
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiArtikel.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiArtikel.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import androidx.compose.ui.unit.sp
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.layout.layout
import android.content.res.Configuration
import androidx.compose.ui.platform.LocalConfiguration
import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.horizontalScroll
import androidx.compose.material3.TextButton
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.automirrored.filled.Send
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.draw.clip
import androidx.compose.material3.Button
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch

/** Fenster, das beim Teilen eines Links oder beim Markieren von Text erscheint. */
/** Geteilte Bilder (einzeln oder mehrere) aus einem Teilen-Intent. */
fun bilderAus(i: Intent?): List<android.net.Uri> {
    if (i == null || i.type?.startsWith("image/") != true) return emptyList()
    val liste = mutableListOf<android.net.Uri>()
    when (i.action) {
        Intent.ACTION_SEND -> androidx.core.content.IntentCompat.getParcelableExtra(i, Intent.EXTRA_STREAM, android.net.Uri::class.java)?.let { liste += it }
        Intent.ACTION_SEND_MULTIPLE -> androidx.core.content.IntentCompat.getParcelableArrayListExtra(i, Intent.EXTRA_STREAM, android.net.Uri::class.java)?.let { liste += it }
    }
    if (liste.isEmpty()) i.clipData?.let { c -> for (k in 0 until c.itemCount) c.getItemAt(k).uri?.let { liste += it } }
    return liste.distinct()
}

class ShareActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        // Fotos (Screenshot, Zeitungsfoto …): gleich in AI Snip zuschneiden und scannen – ohne eigenes Teilen-Symbol
        val bilder = bilderAus(intent)
        if (bilder.isNotEmpty()) {
            val pfade = ScanWerk.kopieren(this, bilder)
            if (pfade.isNotEmpty()) {
                startActivity(
                    Intent(this, MainActivity::class.java)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP)
                        .putStringArrayListExtra("scanDateien", ArrayList(pfade))
                )
            } else {
                Toast.makeText(this, "E720: Foto konnte nicht übernommen werden", Toast.LENGTH_SHORT).show()
            }
            finish()
            return
        }
        val (url, text) = auswerten(intent)
        if (url == null && text.isNullOrBlank()) {
            Toast.makeText(this, "AI Snip: Nichts zum Zusammenfassen gefunden", Toast.LENGTH_SHORT).show()
            finish()
            return
        }
        setContent {
            AiSnipTheme(mitHintergrund = false) {
                val leer = remember { MutableInteractionSource() }
                val breit = istBreit()
                Box(
                    Modifier
                        .fillMaxSize()
                        .background(Color.Black.copy(alpha = 0.45f))
                        .clickable(interactionSource = leer, indication = null) { finish() },
                    contentAlignment = if (breit) Alignment.Center else Alignment.BottomCenter
                ) {
                    Card(
                        shape = if (breit) RoundedCornerShape(24.dp) else RoundedCornerShape(topStart = 24.dp, topEnd = 24.dp),
                        modifier = Modifier
                            .then(if (breit) Modifier.widthIn(max = 720.dp).fillMaxWidth(0.85f) else Modifier.fillMaxWidth())
                            .fillMaxHeight(if (breit) 0.92f else 0.88f)
                            .clickable(interactionSource = remember { MutableInteractionSource() }, indication = null) {}
                    ) {
                        Box(Modifier.navigationBarsPadding().imePadding().wischenErkennen()) {
                            ArtikelAnsicht(url = url, text = text, imFenster = true, onSchliessen = { finish() })
                            androidx.compose.animation.AnimatedVisibility(
                                visible = Sprecher.textId != null && !Sprecher.schliesst,
                                enter = androidx.compose.animation.slideInVertically(androidx.compose.animation.core.tween(300)) { it } +
                                    androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(300)),
                                exit = androidx.compose.animation.slideOutVertically(androidx.compose.animation.core.tween(300)) { it } +
                                    androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(300)),
                                modifier = Modifier.align(Alignment.BottomCenter)
                            ) { VorleseLeiste() }
                        }
                    }
                }
            }
        }
    }

    private fun auswerten(i: Intent?): Pair<String?, String?> {
        if (i == null) return null to null
        val roh = when (i.action) {
            Intent.ACTION_PROCESS_TEXT -> i.getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT)?.toString()
            Intent.ACTION_SEND -> i.getStringExtra(Intent.EXTRA_TEXT)
            else -> null
        } ?: return null to null
        val url = Regex("https?://\\S+").find(roh)?.value?.trimEnd('.', ',', ')', '"', '\'')
        return if (i.action == Intent.ACTION_SEND && url != null && roh.length < url.length + 300) {
            url to null
        } else {
            null to roh
        }
    }
}

/** Zeigt Zusammenfassung eines Artikels (url) oder eines Textes (text). */
@Composable
fun ArtikelAnsicht(url: String?, text: String?, imFenster: Boolean, onSchliessen: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var artikel by remember { mutableStateOf<ArtikelText?>(null) }
    var laedt by remember { mutableStateOf(true) }
    var fehler by remember { mutableStateOf<String?>(null) }
    var laenge by remember { mutableStateOf(Einst.laenge) }
    var profilId by remember { mutableStateOf(Einst.artikelProfil().id) }
    var ergebnis by remember { mutableStateOf<Ergebnis?>(null) }
    var fasst by remember { mutableStateOf(false) }
    var gemerkt by remember { mutableStateOf(url != null && Db.get(ctx).istGemerkt(url)) }
    val profile = remember { Einst.profile() }
    var lesemodus by remember { mutableStateOf(false) }
    var stil by remember { mutableStateOf(Einst.stil) }
    var ladeVersuch by remember { mutableStateOf(0) }
    var fassVersuch by remember { mutableStateOf(0) }
    var karte by remember { mutableStateOf(false) }
    var browser by remember { mutableStateOf(false) }

    fun meldeFehler(e: Exception) {
        if (e is AiFehler) {
            fehler = "${e.code}: ${e.message}"
            DevLog.log(e.code, e.message ?: "")
        } else {
            fehler = "E999: Unbekannter Fehler (${e.javaClass.simpleName})"
            DevLog.log("E999", "Unbekannter Fehler (Artikel)", e)
        }
    }

    LaunchedEffect(url, text, ladeVersuch) {
        laedt = true
        fehler = null
        try {
            artikel = if (url != null) {
                ArtikelLeser.lade(url)
            } else {
                ArtikelText("Markierter Text", "", "", (text ?: "").take(20_000), false)
            }
            if (url != null) Db.get(ctx).gelesen(url)
        } catch (e: Exception) {
            // Kein Text, aber vielleicht eine Videoseite → direkt im AI-Snip-Player abspielen
            val video = if (url != null && e is AiFehler && e.code == "E452") {
                try {
                    kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) { Video.finde(url) }
                } catch (v: Exception) {
                    if (v is AiFehler && v.code == "E483") {
                        // Mehrere Videos auf der Seite: im Browser statt eines falschen Videos
                        oeffneUrl(ctx, url)
                        onSchliessen()
                        laedt = false
                        return@LaunchedEffect
                    }
                    null
                }
            } else null
            if (video != null && url != null) {
                Db.get(ctx).setVideo(url)
                Video.auswahl(video.titel.ifBlank { "Video" }, video.bild)
                onSchliessen()
                ctx.startActivity(
                    android.content.Intent(ctx, MainActivity::class.java)
                        .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_ACTIVITY_SINGLE_TOP)
                        .putExtra("artikel", "video:$url")
                )
                laedt = false
                return@LaunchedEffect
            }
            meldeFehler(e)
        } finally {
            laedt = false
        }
    }

    LaunchedEffect(artikel, laenge, profilId, stil, fassVersuch) {
        val a = artikel ?: return@LaunchedEffect
        val p = profile.firstOrNull { it.id == profilId } ?: Einst.artikelProfil()
        fasst = true
        fehler = null
        try {
            ergebnis = Ai.artikel(ctx, a, p, laenge)
        } catch (e: Exception) {
            meldeFehler(e)
        } finally {
            fasst = false
        }
    }

    // Querformat (nicht im Teilen-Fenster): links Bild & Bedienung, rechts der Text
    val quer = LocalConfiguration.current.orientation == Configuration.ORIENTATION_LANDSCAPE && !imFenster
    val randPx = with(LocalDensity.current) { 1.toDp() }

    val teilKopf: @Composable () -> Unit = {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("AI Snip", style = MaterialTheme.typography.titleLarge, modifier = Modifier.weight(1f))
            ergebnis?.let { e -> VorleseKnopf(e.text, artikel?.titel ?: "Zusammenfassung", bildUrl = artikel?.bild ?: "") }
            AnbieterChip()
            IconButton(onClick = {
                if (imFenster) Sprecher.beenden(ctx)
                onSchliessen()
            }) { Icon(Icons.Default.Close, contentDescription = "Schließen") }
        }
        if (laedt) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
                Spacer(Modifier.width(10.dp))
                Text("Artikel wird geladen …")
            }
        }
    }

    val teilArtikel: @Composable (Boolean) -> Unit = { mitOriginal ->
        val a = artikel
        if (a != null) {
            if (a.url.isNotEmpty()) {
                // Foto fast randlos: bis auf 1 Pixel an den Bildschirmrand
                ArtikelFotos(
                    a, hoehe = if (imFenster) 190.dp else 230.dp,
                    modifier = if (quer) Modifier else Modifier.randlos(16.dp - randPx), ecken = 0.dp
                )
            }
            Text(a.titel, style = MaterialTheme.typography.titleLarge.copy(fontSize = 22.sp, lineHeight = 28.sp), fontWeight = FontWeight.Bold)
            if (a.quelle.isNotEmpty()) Text(a.quelle, style = MaterialTheme.typography.bodySmall)
            if (a.offline) Text("📴 Offline-Kopie – die Seite ist gerade nicht erreichbar", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.tertiary)
            if (a.paywall) {
                Card(colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.tertiaryContainer)) {
                    Text(
                        "E451: Bezahlschranke erkannt – vermutlich wurde nur der Anfang geladen. " +
                            "Tipp: Text im Browser markieren und „AI Snip“ wählen.",
                        modifier = Modifier.padding(12.dp),
                        style = MaterialTheme.typography.bodySmall
                    )
                }
            }
            if (mitOriginal && a.url.isNotEmpty()) {
                OriginalBereich(a, offen = lesemodus) { lesemodus = !lesemodus }
            }
            if (profile.size > 1) {
                Chips(profile.map { it.id to it.name }, profilId) { profilId = it }
            }
            Chips(listOf("kurz" to "Kurz", "mittel" to "Mittel", "lang" to "Ausführlich"), laenge) {
                laenge = it
                Einst.laenge = it
            }
            Chips(listOf("gemischt" to "Gemischt", "fliess" to "Fließtext", "punkte" to "Stichpunkte"), stil) {
                stil = it
                Einst.stil = it
            }
        }
    }

    val teilFehler: @Composable () -> Unit = {
        val f = fehler
        if (f != null) {
            FehlerKarte(f) {
                if (artikel == null) ladeVersuch++ else fassVersuch++
            }
            // Seite blockt oder will Cookies/Anmeldung: im App-Browser öffnen und von dort zusammenfassen
            if (url != null && (artikel == null || artikel?.paywall == true) && Regex("^E45[0-4]").containsMatchIn(f)) {
                androidx.compose.material3.Button(onClick = { browser = true }) { Text("🌐 Im App-Browser öffnen") }
            }
        }
        if (url != null && artikel?.paywall == true && f == null) {
            androidx.compose.material3.OutlinedButton(onClick = { browser = true }) { Text("🌐 Mit Abo im App-Browser lesen") }
        }
        if (browser && url != null) {
            AppBrowser(url, onArtikel = {
                browser = false
                fehler = null
                artikel = it
            }, onClose = { browser = false })
        }
    }

    val teilFasst: @Composable () -> Unit = {
        if (fasst) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
                Spacer(Modifier.width(10.dp))
                Text(warteText("Wird zusammengefasst …"))
            }
        }
    }

    val teilText: @Composable () -> Unit = {
        val e = ergebnis
        if (e != null && !fasst) {
            Formatiert(e.text, id = textId(e.text))
            Text(
                if (e.ausCache) "Aus dem Verlauf (kostenlos)"
                else "${e.tokensIn + e.tokensOut} Tokens · ca. ${"%.4f".format(e.kosten)} $" + e.herkunft,
                style = MaterialTheme.typography.bodySmall
            )
        }
    }

    val teilAktionen: @Composable () -> Unit = {
        val e = ergebnis
        val a = artikel
        if (e != null && !fasst) {
            TextAktionen(e.text, a?.titel ?: "Zusammenfassung", bildUrl = a?.bild ?: "")
            Umbruch {
                OutlinedButton(onClick = { karte = true }) { Text("Als Karte teilen") }
                if (a != null && a.url.isNotEmpty()) {
                    OutlinedButton(
                        onClick = {
                            if (gemerkt) Db.get(ctx).entferneMerk(a.url) else Db.get(ctx).merke(a.url, a.titel, a.quelle, a.bild)
                            gemerkt = !gemerkt
                        }
                    ) { Text(if (gemerkt) "❤ Gemerkt · entfernen" else "♡ Für später merken") }
                    if (!imFenster) {
                        OutlinedButton(onClick = { oeffneUrl(ctx, a.url) }) { Text("Im Browser") }
                    }
                }
            }
        }
    }

    val teilChat: @Composable () -> Unit = {
        val a = artikel
        if (ergebnis != null && !fasst && a != null) {
            HorizontalDivider()
            ArtikelChat(a, ergebnis?.text ?: "")
        }
    }

    Surface(color = Color.Transparent, contentColor = if (imFenster) MaterialTheme.colorScheme.onSurface else textFarbe()) {
        if (quer) {
            Row(
                Modifier
                    .fillMaxSize()
                    .statusBarsPadding()
                    .navigationBarsPadding()
                    .imePadding()
            ) {
                // Links: Bild, Titel, Auswahl und alle Knöpfe – der rechten Seite bleibt der Platz für den Text
                Column(
                    Modifier
                        .weight(1f)
                        .fillMaxHeight()
                        .verticalScroll(rememberScrollState())
                        .padding(start = randPx, end = 10.dp, top = 8.dp, bottom = 8.dp),
                    verticalArrangement = Arrangement.spacedBy(10.dp)
                ) {
                    teilKopf()
                    teilArtikel(false)
                    teilFehler()
                    teilAktionen()
                    Spacer(Modifier.height(untenFrei()))
                }
                // Rechts: Zusammenfassung, Originaltext und Chat
                Column(
                    Modifier
                        .weight(1f)
                        .fillMaxHeight()
                        .verticalScroll(rememberScrollState())
                        .padding(start = 10.dp, end = 12.dp, top = 12.dp, bottom = 8.dp),
                    verticalArrangement = Arrangement.spacedBy(12.dp)
                ) {
                    teilFasst()
                    teilText()
                    artikel?.let { a -> if (a.url.isNotEmpty()) OriginalBereich(a, offen = lesemodus) { lesemodus = !lesemodus } }
                    teilChat()
                    Spacer(Modifier.height(untenFrei()))
                }
            }
        } else {
            Column(
                Modifier
                    .fillMaxSize()
                    .then(if (imFenster) Modifier else Modifier.statusBarsPadding().navigationBarsPadding().imePadding())
                    .verticalScroll(rememberScrollState())
                    .padding(16.dp),
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                teilKopf()
                teilArtikel(true)
                teilFehler()
                teilFasst()
                teilText()
                teilAktionen()
                teilChat()
                Spacer(Modifier.height(untenFrei()))
            }
        }
    }
    val ak = artikel
    val ek = ergebnis
    if (karte && ak != null && ek != null) {
        KartenDialog(ak.titel, ak.quelle, ak.url, ak.bild, ek.text) { karte = false }
    }
}

/** Einklappbarer Bereich mit dem Originaltext des Artikels (standardmäßig eingeklappt). */
@Composable
fun OriginalBereich(a: ArtikelText, offen: Boolean, umschalten: () -> Unit) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier
                    .fillMaxWidth()
                    .clickable { umschalten() }
            ) {
                Column(Modifier.weight(1f)) {
                    Text("📄 Originaltext", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                    Text(
                        Md.lesezeit(a.text) + if (a.paywall) " · evtl. unvollständig" else " · ohne Werbung",
                        style = MaterialTheme.typography.labelSmall
                    )
                }
                Box(
                    Modifier
                        .size(40.dp)
                        .clip(CircleShape)
                        .background(MaterialTheme.colorScheme.primaryContainer),
                    contentAlignment = Alignment.Center
                ) {
                    KlappPfeil(offen, MaterialTheme.colorScheme.onPrimaryContainer, 28.dp)
                }
            }
            Aufklappen(offen) {
                val ctx = LocalContext.current
                val original = remember(a.text) { Md.ausOriginal(a.text) }
                Text(
                    (if (a.quelle.isNotEmpty()) a.quelle + " · " else "") + Md.lesezeit(a.text),
                    style = MaterialTheme.typography.labelMedium,
                    color = MaterialTheme.colorScheme.primary
                )
                Formatiert(original, abstand = 14.dp)
                TextAktionen(original, "Original: " + a.titel, bildUrl = a.bild)
                if (a.url.isNotEmpty()) {
                    TextButton(onClick = { oeffneUrl(ctx, a.url) }) { Text("Zum Original ↗") }
                }
            }
        }
    }
}

private fun chatSchluessel(a: ArtikelText) = sha("chat|" + a.url.ifEmpty { a.text.take(500) })

private fun chatLaden(ctx: android.content.Context, a: ArtikelText): List<ChatNachricht> = try {
    val roh = Db.get(ctx).chatLaden(chatSchluessel(a)) ?: "[]"
    val arr = org.json.JSONArray(roh)
    (0 until arr.length()).map { i ->
        val o = arr.getJSONObject(i)
        val l = o.optJSONArray("l") ?: org.json.JSONArray()
        ChatNachricht(
            o.getString("r"), o.getString("t"), o.optString("a"),
            (0 until l.length()).map { k -> l.getJSONObject(k).let { it.optString("n") to it.optString("u") } }
        )
    }
} catch (_: Exception) {
    emptyList()
}

private fun chatSichern(ctx: android.content.Context, a: ArtikelText, liste: List<ChatNachricht>) {
    val arr = org.json.JSONArray()
    liste.forEach { m ->
        val l = org.json.JSONArray()
        m.links.forEach { (n, u) -> l.put(org.json.JSONObject().put("n", n).put("u", u)) }
        arr.put(org.json.JSONObject().put("r", m.rolle).put("t", m.text).put("a", m.art).put("l", l))
    }
    Db.get(ctx).chatSpeichern(chatSchluessel(a), arr.toString())
}

private val MARKER = Regex("^\\s*\\[(Artikel|Wissen|Web)]\\s*", RegexOption.IGNORE_CASE)

/** Artikel-Chat: Gesprächsverlauf, Vorschläge, Websuche per Schalter, Quellenangaben. */
@Composable
fun ArtikelChat(a: ArtikelText, zusammenfassung: String = "") {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val verlauf = remember(a.url, a.titel) { mutableStateListOf<ChatNachricht>().apply { addAll(chatLaden(ctx, a)) } }
    var frage by remember { mutableStateOf("") }
    var web by remember { mutableStateOf(false) }
    var fragt by remember { mutableStateOf(false) }
    var fehler by remember { mutableStateOf<String?>(null) }
    var letzteMitWeb by remember { mutableStateOf(false) }

    fun senden(text: String, mitWeb: Boolean) {
        val q = text.trim()
        if (q.isEmpty() || fragt) return
        scope.launch {
            fragt = true
            fehler = null
            val bisher = verlauf.toList()
            verlauf.add(ChatNachricht("user", q))
            frage = ""
            letzteMitWeb = mitWeb
            try {
                val mitW = mitWeb || Einst.webImmer
                val r = Ai.chat(a, bisher, q, mitW, zusammenfassung)
                val art = MARKER.find(r.text)?.groupValues?.get(1)?.lowercase() ?: if (r.links.isNotEmpty()) "web" else ""
                // Wer hat geantwortet? „— via Gemini 🌐“
                val via = if (r.anbieter.isNotEmpty()) "\n\n— via ${AiStatus.kurz(r.anbieter)}" + (if (art == "web" || r.links.isNotEmpty()) " 🌐" else "") else ""
                verlauf.add(ChatNachricht("ki", r.text.replace(MARKER, "") + via, art, r.links))
                chatSichern(ctx, a, verlauf)
            } catch (e: Exception) {
                verlauf.removeAt(verlauf.lastIndex)
                frage = q
                fehler = if (e is AiFehler) "${e.code}: ${e.message}" else "E999: ${e.javaClass.simpleName}"
                DevLog.log(if (e is AiFehler) e.code else "E999", "Artikel-Chat", e)
            } finally {
                fragt = false
                web = false
            }
        }
    }

    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("💬 Chat zum Artikel", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold, modifier = Modifier.weight(1f))
            AnbieterChip(farbe = MaterialTheme.colorScheme.primary)
            if (verlauf.isNotEmpty()) {
                TextButton(onClick = {
                    verlauf.clear()
                    chatSichern(ctx, a, verlauf)
                }) { Text("Neu beginnen") }
            }
        }
        if (verlauf.isEmpty()) {
            Text("Frag nach – oder recherchiere über den Artikel hinaus.", style = MaterialTheme.typography.bodySmall)
            Umbruch {
                listOf("Hintergrund erklären", "Was sagen andere Quellen dazu?", "Pro und Contra", "Wie ging es bisher weiter?").forEach { v ->
                    OutlinedButton(onClick = { senden(v, v.contains("andere Quellen") || v.contains("bisher")) }, enabled = !fragt) { Text(v) }
                }
            }
        }
        verlauf.forEachIndexed { i, m ->
            val ich = m.rolle == "user"
            Column(Modifier.fillMaxWidth(), horizontalAlignment = if (ich) Alignment.End else Alignment.Start) {
                Column(
                    Modifier
                        .fillMaxWidth(if (ich) 0.85f else 1f)
                        .clip(RoundedCornerShape(14.dp))
                        .background(if (ich) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surfaceVariant)
                        .padding(10.dp),
                    verticalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    if (ich) {
                        Text(m.text, style = MaterialTheme.typography.bodyMedium)
                    } else {
                        val herkunft = when (m.art) {
                            "artikel" -> "📄 aus dem Artikel"
                            "wissen" -> "🧠 Allgemeinwissen der KI"
                            "web" -> "🌐 aus der Websuche"
                            else -> ""
                        }
                        if (herkunft.isNotEmpty()) Text(herkunft, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary)
                        Formatiert(m.text, id = "chat" + i + textId(m.text))
                        m.links.forEach { (name, url) ->
                            Text(
                                "🔗 " + name, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.primary,
                                maxLines = 1, overflow = TextOverflow.Ellipsis,
                                modifier = Modifier.clickable { oeffneUrl(ctx, url) }
                            )
                        }
                        TextAktionen(m.text, "Antwort zu: " + a.titel, id = "chat" + i + textId(m.text))
                        if (m.art == "wissen" && i == verlauf.lastIndex && !fragt) {
                            val vorherige = verlauf.getOrNull(i - 1)?.text
                            if (vorherige != null) {
                                OutlinedButton(onClick = {
                                    verlauf.removeAt(verlauf.lastIndex)
                                    verlauf.removeAt(verlauf.lastIndex)
                                    senden(vorherige, true)
                                }) { Text("🌐 Im Web nachsehen") }
                            }
                        }
                    }
                }
            }
        }
        if (fragt) Laedt(if (web) "Sucht im Web …" else "Denkt nach …")
        val f = fehler
        if (f != null) {
            Text(f, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
            LimitWechsel(f) { senden(frage, letzteMitWeb) }
        }
        // Senden sitzt im Feld und auf der Tastatur; 😊 öffnet die Emoji-Auswahl wie bei WhatsApp
        AntwortFeld(
            text = frage,
            onText = { frage = it },
            label = "Frage oder Recherche …",
            sendenAktiv = !fragt && frage.isNotBlank(),
            onSenden = { senden(frage, web) }
        )
        FilterChip(
            selected = web || Einst.webImmer,
            onClick = { web = !web },
            label = { Text("🌐 Web") }
        )
        if (web) Text("Die nächste Frage sucht im Web (Groq, Gemini oder Claude) – mit Quellen.", style = MaterialTheme.typography.labelSmall)
    }
}

/** Lässt ein Element über den Innenabstand [innen] des Elternteils hinausragen (z. B. randloses Foto). */
fun Modifier.randlos(innen: Dp): Modifier = layout { messbar, grenzen ->
    val extra = innen.roundToPx().coerceAtLeast(0) * 2
    val breite = if (grenzen.hasBoundedWidth) grenzen.maxWidth + extra else grenzen.maxWidth
    val p = messbar.measure(grenzen.copy(minWidth = breite, maxWidth = breite))
    layout(grenzen.maxWidth, p.height) { p.place(-extra / 2, 0) }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiEinst.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiEinst.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.ScrollState
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Checkbox
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Slider
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.launch
import java.io.File
import android.content.Intent
import androidx.core.content.FileProvider
import java.util.UUID
import android.Manifest
import android.os.Build
import androidx.core.content.ContextCompat
import android.content.pm.PackageManager
import androidx.compose.material3.FilterChip
import android.widget.Toast
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.padding

@Composable
fun EinstellungenScreen(onBack: () -> Unit, oeffne: (String) -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val rev = Einst.rev
    val anzahl = remember(rev, Live.rev) { Db.get(ctx).anzahl() }
    var modellRev by remember { mutableIntStateOf(0) }
    Seite("Einstellungen", onBack, scroll) {
        Karte("KI-Anbieter") {
            Chips(Anbieterliste.ALLE.map { it.id to it.name }, Einst.anbieter) { Einst.anbieter = it }
            val id = Einst.anbieter
            key(id) {
                if (id == "eigen") {
                    Feld("Adresse (z. B. https://…/v1)", Einst.eigenUrl, KeyboardType.Uri) { v -> Einst.eigenUrl = v.trim() }
                }
                KeyBereich(id)
                key(modellRev) {
                    Feld("Modell", Einst.modellVon(id)) { v -> Einst.setModell(id, v) }
                }
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Box(Modifier.weight(1f)) {
                        Feld("$ pro 1 Mio. Input", Einst.preisIn(id).toString(), KeyboardType.Decimal) { v ->
                            v.replace(',', '.').toFloatOrNull()?.let { Einst.setPreisIn(id, it) }
                        }
                    }
                    Box(Modifier.weight(1f)) {
                        Feld("$ pro 1 Mio. Output", Einst.preisOut(id).toString(), KeyboardType.Decimal) { v ->
                            v.replace(',', '.').toFloatOrNull()?.let { Einst.setPreisOut(id, it) }
                        }
                    }
                }
                if (Anbieterliste.get(id).kostenlos) {
                    Text("Kostenloses Kontingent – Preise 0 lassen, solange du im Gratis-Rahmen bleibst.", style = MaterialTheme.typography.bodySmall)
                }
            }
            ModellWahl { modellRev++ }
        }

        AusweichKarte()

        Karte("Zusammenfassung") {
            Feld("Max. Nachrichten pro Zusammenfassung", Einst.maxNachrichten.toString(), KeyboardType.Number) { v ->
                val n = v.toIntOrNull()
                if (n != null) Einst.maxNachrichten = n.coerceIn(1, 2000)
            }
            Feld("Antwortsprache", Einst.sprache) { v -> Einst.sprache = v.ifBlank { "Deutsch" } }
            Schalter("Bilder aus Chats an die KI senden", Einst.bilderAnKi) { Einst.bilderAnKi = it }
            Text(
                "Mit Bildern versteht die KI z. B. Fotos in Chats (max. 4 pro Zusammenfassung). Kostet mehr und wird an den Anbieter übertragen. Klappt mit OpenAI, Gemini und Claude.",
                style = MaterialTheme.typography.bodySmall
            )
            Schalter("Websuche im Artikel-Chat immer an", Einst.webImmer) { Einst.webImmer = it }
            Text("Textstil", style = MaterialTheme.typography.labelLarge)
            Chips(listOf("gemischt" to "Gemischt", "fliess" to "Fließtext", "punkte" to "Stichpunkte"), Einst.stil) { Einst.stil = it }
        }

        VorleseKarte()
        KiStimmeKarte()

        Karte("Kostenlimit") {
            Schalter("Monatliches Kostenlimit", Einst.limitAn) { Einst.limitAn = it }
            if (Einst.limitAn) {
                Feld("Limit in $ pro Monat", Einst.limitBetrag.toString(), KeyboardType.Decimal) { v ->
                    val f = v.replace(',', '.').toFloatOrNull()
                    if (f != null) Einst.limitBetrag = f
                }
            }
            Text(
                "Ausgaben diesen Monat: ca. ${"%.4f".format(Einst.ausgabenAktuell())} $",
                style = MaterialTheme.typography.bodySmall
            )
        }

        Karte("Bilder im News-Feed") {
            Chips(listOf("immer" to "Immer", "wlan" to "Nur im WLAN", "aus" to "Aus"), Einst.bilder) { Einst.bilder = it }
            Text("„Nur im WLAN“ spart mobile Daten. Ohne Bild erscheint eine Themenkarte.", style = MaterialTheme.typography.bodySmall)
        }

        Karte("📷 Artikelfotos (Collage & Galerie)") {
            var af by remember { mutableStateOf(Einst.artikelFotos) }
            Chips(listOf("immer" to "Immer", "wlan" to "Nur im WLAN", "aus" to "Aus"), af) { af = it; Einst.artikelFotos = it }
            Text(
                "Alle Fotos eines Artikels werden erst beim Öffnen geladen. Mobil erscheint bei „Nur im WLAN“ der Knopf „📷 Fotos laden“.",
                style = MaterialTheme.typography.bodySmall
            )
        }

        BriefingKarte(oeffne)

        VideoPlayerKarte()

        SicherungKarte()

        Karte("Speicher") {
            Feld("Nachrichten löschen nach (Tagen)", Einst.loeschTage.toString(), KeyboardType.Number) { v ->
                val n = v.toIntOrNull()
                if (n != null) Einst.loeschTage = n.coerceIn(1, 365)
            }
            Text("Gespeicherte Nachrichten: $anzahl", style = MaterialTheme.typography.bodySmall)
            Text("Gelesene Chats löschen", style = MaterialTheme.typography.labelLarge)
            Chips(
                listOf("0" to "Sofort", "1" to "Nach 1 h", "24" to "Nach 24 h", "72" to "Nach 3 Tagen", "-1" to "Nie"),
                Einst.gelesenLoeschen.toString()
            ) { Einst.gelesenLoeschen = it.toInt() }
            Text("„Sofort“ = nach dem Zuklappen. Offene Chats und Profilbilder bleiben.", style = MaterialTheme.typography.bodySmall)
            Schalter("Beim Öffnen die Android-Benachrichtigung entfernen", Einst.benachrichtigungWeg) { Einst.benachrichtigungWeg = it }
        }

        Karte("Sicherheit") {
            Schalter("App-Sperre (Fingerabdruck / PIN)", Einst.sperreAn) { an ->
                Einst.sperreAn = an
                if (android.os.Build.VERSION.SDK_INT >= 33) (ctx as? android.app.Activity)?.setRecentsScreenshotEnabled(!an)
            }
            if (Einst.sperreAn) {
                Text("Erneut sperren nach", style = MaterialTheme.typography.labelLarge)
                Chips(
                    listOf("0" to "Sofort", "30" to "30 Sek.", "120" to "2 Min.", "300" to "5 Min.", "900" to "15 Min."),
                    Einst.sperreZeit.toString()
                ) { Einst.sperreZeit = it.toInt() }
                Text("Bei aktiver Sperre zeigt die App-Übersicht keine Vorschau deiner Inhalte.", style = MaterialTheme.typography.bodySmall)
            }
        }

        Karte {
            MenuPunkt("Profile") { oeffne("profile") }
            HorizontalDivider()
            MenuPunkt("Apps & Chats") { oeffne("apps") }
            HorizontalDivider()
            MenuPunkt("Aussehen") { oeffne("aussehen") }
            HorizontalDivider()
            MenuPunkt("News-Quellen & Filter") { oeffne("quellen") }
            HorizontalDivider()
            MenuPunkt("Entwickler-Bereich") { oeffne("entwickler") }
            HorizontalDivider()
            MenuPunkt("Hilfe") { oeffne("hilfe") }
            HorizontalDivider()
            MenuPunkt("Über") { oeffne("ueber") }
        }
    }
}

fun keySeite(id: String = Einst.anbieter): String = Anbieterliste.get(id).keySeite

/** Großer Knopf zur Key-Seite, Kurzanleitung, Einfügen aus der Zwischenablage und Prüfen. */
@Composable
fun KeyBereich(id: String) {
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    val scope = rememberCoroutineScope()
    val an = Anbieterliste.get(id)
    var wert by remember(id) { mutableStateOf(Einst.key(id)) }
    var pruefung by remember(id) { mutableStateOf<String?>(null) }
    fun speichern(v: String) {
        wert = v
        Einst.setKey(id, v)
    }
    if (an.keySeite.isNotEmpty()) {
        Button(onClick = { oeffneUrl(ctx, an.keySeite) }, modifier = Modifier.fillMaxWidth()) {
            Text("🔑 API-Key holen (" + an.name.substringBefore(" (") + ")")
        }
        Text(
            "1. Seite öffnen und anmelden\n2. " + an.anleitung + "\n3. Schlüssel kopieren und unten mit „📋 Einfügen“ übernehmen",
            style = MaterialTheme.typography.bodySmall
        )
    } else {
        Text(an.anleitung, style = MaterialTheme.typography.bodySmall)
    }
    OutlinedTextField(
        value = wert,
        onValueChange = { speichern(it.trim()) },
        label = { Text("API-Key") },
        singleLine = true,
        visualTransformation = PasswordVisualTransformation(),
        modifier = Modifier.fillMaxWidth()
    )
    Umbruch {
        OutlinedButton(onClick = {
            val t = clip.getText()?.text?.trim().orEmpty()
            if (t.isNotEmpty()) {
                speichern(t)
                pruefung = "Eingefügt – jetzt „Key prüfen“ antippen"
            } else {
                pruefung = "Zwischenablage ist leer – Key zuerst kopieren"
            }
        }) { Text("📋 Einfügen") }
        OutlinedButton(onClick = {
            scope.launch {
                pruefung = "Prüfe …"
                pruefung = try {
                    "✅ Key funktioniert (${Ai.modelle(id).size} Modelle verfügbar)"
                } catch (e: Exception) {
                    if (e is AiFehler) "❌ ${e.code}: ${e.message}" else "❌ Prüfung fehlgeschlagen"
                }
            }
        }, enabled = wert.isNotBlank()) { Text("Key prüfen") }
    }
    val p = pruefung
    if (p != null) Text(p, style = MaterialTheme.typography.bodySmall)
}

/** Reihenfolge der Ausweich-Anbieter. */
@Composable
fun AusweichKarte() {
    val liste = Einst.reihenfolge()
    Karte("Ausweich-Anbieter") {
        Schalter("Bei Limit oder Störung automatisch wechseln", Einst.ausweichAn) { Einst.ausweichAn = it }
        Text(
            "Ist der gewählte Anbieter überlastet, am Tageslimit oder nicht erreichbar, nimmt AI Snip den nächsten in dieser Reihenfolge. " +
                "Nur Anbieter mit Key (✓) werden genutzt.",
            style = MaterialTheme.typography.bodySmall
        )
        liste.forEachIndexed { i, id ->
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    "${i + 1}. " + Anbieterliste.get(id).name + if (Einst.bereit(id)) "  ✓" else "  –",
                    modifier = Modifier.weight(1f),
                    style = MaterialTheme.typography.bodyMedium
                )
                IconButton(onClick = {
                    val neu = liste.toMutableList()
                    neu.add(i - 1, neu.removeAt(i))
                    Einst.setReihenfolge(neu)
                }, enabled = i > 0) { Icon(Icons.Default.KeyboardArrowUp, contentDescription = "Nach oben") }
                IconButton(onClick = {
                    val neu = liste.toMutableList()
                    neu.add(i + 1, neu.removeAt(i))
                    Einst.setReihenfolge(neu)
                }, enabled = i < liste.lastIndex) { Icon(Icons.Default.KeyboardArrowDown, contentDescription = "Nach unten") }
            }
        }
    }
}

@Composable
fun ModellWahl(gewaehlt: () -> Unit = {}) {
    val scope = rememberCoroutineScope()
    var liste by remember { mutableStateOf<List<String>?>(null) }
    var laedt by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }
    OutlinedButton(onClick = {
        scope.launch {
            laedt = true
            meldung = null
            try {
                liste = Ai.modelle()
                if (liste.isNullOrEmpty()) meldung = "Keine passenden Modelle gefunden"
            } catch (e: Exception) {
                meldung = if (e is AiFehler) "${e.code}: ${e.message}" else "E215: Modellliste nicht abrufbar"
                DevLog.log("E215", "Modellliste", e)
            } finally {
                laedt = false
            }
        }
    }, enabled = !laedt) { Text(if (laedt) "Wird geladen …" else "Verfügbare Modelle anzeigen") }
    val m = meldung
    if (m != null) Text(m, style = MaterialTheme.typography.bodySmall)
    val l = liste
    if (l != null && l.isNotEmpty()) {
        AlertDialog(
            onDismissRequest = { liste = null },
            title = { Text("Modell wählen") },
            text = {
                Column(Modifier.verticalScroll(rememberScrollState())) {
                    Text(
                        "Tipp: „flash-lite“ bzw. „mini“ sind günstig und reichen für Zusammenfassungen. Preise in den Feldern ggf. anpassen.",
                        style = MaterialTheme.typography.bodySmall
                    )
                    l.forEach { name ->
                        TextButton(onClick = {
                            Einst.setModell(Einst.anbieter, name)
                            liste = null
                            meldung = "Modell „$name“ gewählt"
                            gewaehlt()
                        }, modifier = Modifier.fillMaxWidth()) {
                            Text(if (name == Einst.modell()) "✓ $name" else name)
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { liste = null }) { Text("Schließen") } }
        )
    }
}

@Composable
fun VorleseKarte() {
    val ctx = LocalContext.current
    var stimmen by remember { mutableStateOf<List<android.speech.tts.Voice>?>(null) }
    Karte("Vorlesen") {
        Text("Tempo", style = MaterialTheme.typography.labelLarge)
        Chips(
            listOf("0.75" to "0,75×", "1.0" to "1×", "1.25" to "1,25×", "1.5" to "1,5×", "1.75" to "1,75×", "2.0" to "2×"),
            when {
                Einst.tempo < 0.9f -> "0.75"
                Einst.tempo < 1.1f -> "1.0"
                Einst.tempo < 1.4f -> "1.25"
                Einst.tempo < 1.6f -> "1.5"
                Einst.tempo < 1.9f -> "1.75"
                else -> "2.0"
            }
        ) { Einst.tempo = it.toFloat() }
        Schalter("Text beim Vorlesen mitscrollen", Einst.mitscrollen) { Einst.mitscrollen = it }
        Schalter("„Auf einen Blick“ beim Vorlesen überspringen", Einst.blickUeberspringen) { Einst.blickUeberspringen = it }
        Text(
            "Nur für ältere Zusammenfassungen sinnvoll – neue wiederholen nichts mehr, dort steht oben die Kernaussage.",
            style = MaterialTheme.typography.bodySmall
        )
        Umbruch {
            OutlinedButton(onClick = { Sprecher.stimmen(ctx) { stimmen = it } }) { Text("Stimme wählen") }
            OutlinedButton(onClick = {
                try {
                    ctx.startActivity(Intent("com.android.settings.TTS_SETTINGS").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                } catch (_: Exception) {
                    oeffneUrl(ctx, "https://play.google.com/store/apps/details?id=com.google.android.tts")
                }
            }) { Text("Weitere Stimmen laden") }
        }
        Text(
            "Mehr und bessere Stimmen: „Weitere Stimmen laden“ → Google → Sprachdaten installieren → Deutsch.",
            style = MaterialTheme.typography.bodySmall
        )
        if (Einst.stimme.isNotEmpty()) Text("Gewählt: ${Einst.stimme}", style = MaterialTheme.typography.bodySmall)
        Text("Vorlesen läuft auch im Hintergrund weiter – Steuerung über die Benachrichtigung.", style = MaterialTheme.typography.bodySmall)
    }
    val st = stimmen
    if (st != null) {
        AlertDialog(
            onDismissRequest = { stimmen = null },
            title = { Text("Stimme wählen") },
            text = {
                Column(Modifier.verticalScroll(rememberScrollState())) {
                    if (st.isEmpty()) Text("Keine passenden Stimmen installiert. Weitere Stimmen gibt es in den Android-Einstellungen unter „Sprachausgabe“.")
                    TextButton(onClick = {
                        Einst.stimme = ""
                        stimmen = null
                    }) { Text(if (Einst.stimme.isEmpty()) "✓ Standard des Handys" else "Standard des Handys") }
                    st.forEachIndexed { i, v ->
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            TextButton(onClick = {
                                Einst.stimme = v.name
                                stimmen = null
                            }, modifier = Modifier.weight(1f)) {
                                val buchstabe = ('A' + (i % 26))
                                val land = when (v.locale.country) {
                                    "DE", "" -> ""
                                    "AT" -> " · Österreich"
                                    "CH" -> " · Schweiz"
                                    else -> " · " + v.locale.displayCountry
                                }
                                val art = if (v.isNetworkConnectionRequired) "Online" else "Gerät"
                                val gut = if (v.quality >= android.speech.tts.Voice.QUALITY_HIGH) "⭐ " else ""
                                val name = "${gut}Stimme $buchstabe ($art$land)"
                                Text(if (v.name == Einst.stimme) "✓ $name" else name)
                            }
                            TextButton(onClick = { Sprecher.probe(ctx, v) }) { Text("▶ Probe") }
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { stimmen = null }) { Text("Schließen") } }
        )
    }
}

@Composable
fun KiStimmeKarte() {
    val ctx = LocalContext.current
    var probe by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }
    var speicher by remember { mutableStateOf(KiStimme.speicherMb(ctx)) }
    Karte("🎙 KI-Stimme") {
        Text(
            "Eine natürlich klingende Stimme über deinen API-Key. Fertige Audios werden gespeichert – nochmal vorlesen kostet nichts. " +
                "Ohne Key oder bei einem Fehler liest automatisch die Handy-Stimme.",
            style = MaterialTheme.typography.bodySmall
        )
        Chips(listOf("" to "Aus (Handy-Stimme)") + KiStimme.ANBIETER, Einst.kiStimme) {
            Einst.kiStimme = it
            meldung = null
        }
        val a = Einst.kiStimme
        if (a.isNotEmpty()) {
            if (!Einst.bereit(a)) {
                Text(
                    "⚠ Für ${Anbieterliste.get(a).name} ist noch kein API-Key eingetragen – bis dahin liest die Handy-Stimme.",
                    color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall
                )
            }
            Text(
                if (a == "gemini") "Kostenlos im Rahmen des Gemini-Kontingents. Das Sprach-Limit ist klein – bei langen Texten kann es kurz dauern."
                else "Kostet etwa 1,5 Cent pro Minute. Hinweis: OpenAI stellt diese Sprach-Schnittstelle am 6. Januar 2027 ein – danach Gemini wählen.",
                style = MaterialTheme.typography.bodySmall
            )
            Text(
                "⚠ Zu viele Anfragen kurz hintereinander (z. B. mehrmals „Probe anhören“ oder schnelles Springen beim Vorlesen) " +
                    "lösen den Fehler E202 aus. Dann kurz warten – solange liest die Handy-Stimme weiter.",
                style = MaterialTheme.typography.bodySmall
            )
            Text("Stimme", style = MaterialTheme.typography.labelLarge)
            Chips(KiStimme.stimmen(a).map { (k, beschr) -> k to "$k · $beschr" }, KiStimme.stimme()) {
                Einst.kiStimmeName = it
                meldung = null
            }
            Text("Stil", style = MaterialTheme.typography.labelLarge)
            Chips(KiStimme.STILE, Einst.kiStimmStil) { Einst.kiStimmStil = it }
            OutlinedButton(
                onClick = {
                    probe = true
                    meldung = null
                    Sprecher.probeKi(ctx) {
                        probe = false
                        meldung = it
                        speicher = KiStimme.speicherMb(ctx)
                    }
                },
                enabled = !probe && Einst.bereit(a)
            ) { Text(if (probe) warteText("Stimme wird erzeugt …") else "▶ Probe anhören") }
            meldung?.let { Text(it, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall) }
        }
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text(
                "Gespeicherte Audios: " + String.format(java.util.Locale.GERMANY, "%.1f MB", speicher),
                style = MaterialTheme.typography.bodySmall, modifier = Modifier.weight(1f)
            )
            TextButton(onClick = {
                KiStimme.leeren(ctx)
                speicher = 0.0
            }) { Text("Leeren") }
        }
    }
}

@Composable
fun SicherungKarte() {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var meldung by remember { mutableStateOf<String?>(null) }
    val speichern = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("application/json")) { uri ->
        if (uri != null) {
            meldung = try {
                ctx.contentResolver.openOutputStream(uri)?.use { it.write(Backup.export(ctx).toByteArray()) }
                "Sicherung gespeichert"
            } catch (e: Exception) {
                DevLog.log("E495", "Sicherung fehlgeschlagen", e)
                "E495: Sicherung fehlgeschlagen"
            }
        }
    }
    val laden = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) {
            meldung = try {
                val text = ctx.contentResolver.openInputStream(uri)?.use { it.readBytes().toString(Charsets.UTF_8) } ?: ""
                Backup.import(ctx, text)
            } catch (e: Exception) {
                DevLog.log("E495", "Wiederherstellen fehlgeschlagen", e)
                "E495: Datei ist keine gültige AI-Snip-Sicherung"
            }
        }
    }
    Karte("Sichern & Wiederherstellen") {
        Text(
            "Profile, Quellen, Filter und Einstellungen – ohne API-Keys und Nachrichten. " +
                "Ideal für Handywechsel oder um Freunden deine Quellen zu schicken.",
            style = MaterialTheme.typography.bodySmall
        )
        Umbruch {
            OutlinedButton(onClick = { speichern.launch("AI-Snip-Sicherung.json") }) { Text("Sichern") }
            OutlinedButton(onClick = {
                scope.launch {
                    try {
                        val datei = File(File(ctx.cacheDir, "teilen").apply { mkdirs() }, "AI-Snip-Sicherung.json")
                        datei.writeText(Backup.export(ctx))
                        val uri = FileProvider.getUriForFile(ctx, "com.mishkarockheart.aisnip.dateien", datei)
                        val i = Intent(Intent.ACTION_SEND).setType("application/json")
                            .putExtra(Intent.EXTRA_STREAM, uri)
                            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                        ctx.startActivity(Intent.createChooser(i, "Sicherung senden"))
                    } catch (e: Exception) {
                        DevLog.log("E495", "Sicherung senden fehlgeschlagen", e)
                        meldung = "E495: Senden fehlgeschlagen"
                    }
                }
            }) { Text("Senden") }
            OutlinedButton(onClick = { laden.launch(arrayOf("*/*")) }) { Text("Wiederherstellen") }
        }
        Schalter("Jede Woche automatisch sichern", Einst.autoSicherung) {
            Einst.autoSicherung = it
            Sicherung.planen(ctx)
        }
        Text(
            "Ablage: Downloads/AI Snip (die letzten 4, ohne API-Keys)" +
                if (Einst.letzteSicherung > 0) " · zuletzt " + java.text.SimpleDateFormat("dd.MM. HH:mm", java.util.Locale.GERMANY).format(java.util.Date(Einst.letzteSicherung)) else "",
            style = MaterialTheme.typography.bodySmall
        )
        TextButton(onClick = {
            meldung = try {
                "Gespeichert: Downloads/AI Snip/" + Sicherung.jetzt(ctx)
            } catch (e: Exception) {
                DevLog.log("E496", "Sicherung fehlgeschlagen", e)
                "E496: Sicherung fehlgeschlagen"
            }
        }) { Text("Jetzt in Downloads sichern") }
        val m = meldung
        if (m != null) Text(m, style = MaterialTheme.typography.bodySmall)
    }
}

/** Morgen-Briefing: Uhrzeit wählen, Top 5 aus Feed & Region plus Chats als Benachrichtigung. */
@Composable
fun BriefingKarte(oeffne: (String) -> Unit) {
    val ctx = LocalContext.current
    var zeit by remember { mutableStateOf(Einst.briefingZeit) }
    val erlaubnis = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { }
    Karte("☀️ Morgen-Briefing") {
        Text(
            "Zur gewählten Uhrzeit: die 5 wichtigsten Themen aus Feed und Regionen plus was in deinen Chats passiert ist – als Benachrichtigung, auch zum Vorlesen.",
            style = MaterialTheme.typography.bodySmall
        )
        Schalter("Briefing jeden Morgen", Einst.briefingAn) {
            Einst.briefingAn = it
            if (it && Build.VERSION.SDK_INT >= 33 &&
                ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
            ) erlaubnis.launch(Manifest.permission.POST_NOTIFICATIONS)
            Briefing.planen(ctx, neu = true)
        }
        Umbruch(6.dp) {
            listOf("06:00", "06:30", "07:00", "07:30", "08:00", "09:00").forEach { z ->
                FilterChip(selected = zeit == z, onClick = {
                    zeit = z
                    Einst.briefingZeit = z
                    Briefing.planen(ctx, neu = true)
                }, label = { Text(z) })
            }
        }
        Row(verticalAlignment = Alignment.CenterVertically) {
            OutlinedTextField(
                value = zeit, onValueChange = { zeit = it.filter { c -> c.isDigit() || c == ':' }.take(5) },
                label = { Text("Eigene Uhrzeit (HH:MM)") }, singleLine = true, modifier = Modifier.weight(1f)
            )
            TextButton(
                onClick = {
                    Einst.briefingZeit = zeit
                    Briefing.planen(ctx, neu = true)
                    Toast.makeText(ctx, "Briefing um $zeit Uhr", Toast.LENGTH_SHORT).show()
                },
                enabled = Regex("^([01]?\\d|2[0-3]):[0-5]\\d$").matches(zeit) && zeit != Einst.briefingZeit
            ) { Text("Setzen") }
        }
        Umbruch {
            OutlinedButton(onClick = { oeffne("briefing") }) { Text("Briefing öffnen / jetzt erstellen") }
        }
    }
}

@Composable
fun ProfileScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val rev = Einst.rev
    val profile = remember(rev) { Einst.profile() }
    val stdId = remember(rev) { Einst.standard()?.id }
    val artId = remember(rev) { Einst.artikelProfil().id }
    var bearbeite by remember { mutableStateOf<Profil?>(null) }
    var importOffen by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }

    Seite("Profile", onBack, scroll) {
        Text(
            "Die Anweisung wird bei jeder Zusammenfassung mitgeschickt, z. B. deine ChatGPT-Projektanweisungen. " +
                "★ = Standard für Chats und Schnellkachel, 📰 = Standard für Artikel.",
            style = MaterialTheme.typography.bodySmall
        )
        profile.forEach { p ->
            val zeichen = (if (p.id == stdId) "★ " else "") + (if (p.id == artId) "📰 " else "")
            Karte(zeichen + p.name) {
                Text(p.anweisung, maxLines = 3, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.bodySmall)
                Umbruch(0.dp) {
                    TextButton(onClick = { bearbeite = p }) { Text("Bearbeiten") }
                    if (p.id != stdId) TextButton(onClick = { Einst.standardProfil = p.id }) { Text("★ Chats") }
                    if (p.id != artId) TextButton(onClick = { Einst.artikelProfilId = p.id }) { Text("📰 Artikel") }
                    if (profile.size > 1) {
                        TextButton(onClick = { Einst.speichereProfile(profile.filter { it.id != p.id }) }) { Text("Löschen") }
                    }
                }
            }
        }
        Button(
            onClick = { bearbeite = Profil(UUID.randomUUID().toString(), "", "") },
            modifier = Modifier.fillMaxWidth()
        ) { Text("Neues Profil") }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            OutlinedButton(onClick = { teilen(ctx, Einst.exportProfile()) }, modifier = Modifier.weight(1f)) {
                Text("Exportieren")
            }
            OutlinedButton(onClick = { importOffen = true }, modifier = Modifier.weight(1f)) {
                Text("Importieren")
            }
        }
        val m = meldung
        if (m != null) Text(m)
    }

    val b = bearbeite
    if (b != null) {
        ProfilDialog(b, onDismiss = { bearbeite = null }) { neu ->
            val liste = Einst.profile()
            Einst.speichereProfile(
                if (liste.any { it.id == neu.id }) liste.map { if (it.id == neu.id) neu else it } else liste + neu
            )
            bearbeite = null
        }
    }

    if (importOffen) {
        var text by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { importOffen = false },
            title = { Text("Profile importieren") },
            text = {
                OutlinedTextField(
                    value = text, onValueChange = { text = it },
                    label = { Text("Exportierten Text einfügen") },
                    minLines = 4, maxLines = 8, modifier = Modifier.fillMaxWidth()
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    meldung = try {
                        "${Einst.importProfile(text)} Profil(e) importiert"
                    } catch (e: Exception) {
                        DevLog.log("E310", "Profil-Import fehlgeschlagen", e)
                        "Import fehlgeschlagen – Text unvollständig?"
                    }
                    importOffen = false
                }) { Text("Importieren") }
            },
            dismissButton = { TextButton(onClick = { importOffen = false }) { Text("Abbrechen") } }
        )
    }
}

@Composable
fun ProfilDialog(p: Profil, onDismiss: () -> Unit, onSave: (Profil) -> Unit) {
    var name by remember { mutableStateOf(p.name) }
    var anw by remember { mutableStateOf(p.anweisung) }
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text(if (p.name.isEmpty()) "Neues Profil" else "Profil bearbeiten") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(
                    value = name, onValueChange = { name = it }, label = { Text("Name") },
                    singleLine = true, modifier = Modifier.fillMaxWidth()
                )
                OutlinedTextField(
                    value = anw, onValueChange = { anw = it }, label = { Text("Anweisung") },
                    minLines = 5, maxLines = 10, modifier = Modifier.fillMaxWidth()
                )
            }
        },
        confirmButton = {
            TextButton(
                onClick = { onSave(p.copy(name = name.trim().ifEmpty { "Profil" }, anweisung = anw.trim())) },
                enabled = anw.isNotBlank()
            ) { Text("Speichern") }
        },
        dismissButton = { TextButton(onClick = onDismiss) { Text("Abbrechen") } }
    )
}

@Composable
fun AppsScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val rev = Live.rev + Einst.rev
    val db = Db.get(ctx)
    val apps = remember(rev) { db.apps() }
    val excl = remember(rev) { Einst.ausgeschlossen() }
    Seite("Apps & Chats", onBack, scroll) {
        Text(
            "Apps erscheinen hier, sobald sie eine Benachrichtigung geschickt haben. Nur eingeschaltete Apps werden gesammelt. " +
                "Ausgeschlossene Chats werden nicht gespeichert, vorhandene Nachrichten daraus gelöscht.",
            style = MaterialTheme.typography.bodySmall
        )
        if (apps.isEmpty()) Karte { Text("Noch keine Apps erkannt.") }
        // Sende-Helfer (Bedienungshilfe): Antworten automatisch einsetzen bzw. senden – pro App
        val helferAn = remember(rev) { SendeHelfer.aktiv(ctx) }
        val messenger = apps.filter { it.pkg in Bekannt.MESSENGER || it.pkg == "com.google.android.apps.messaging" }
        if (messenger.isNotEmpty()) {
            Karte("🤖 Sende-Helfer") {
                Text(
                    "Setzt deine Antwort aus AI Snip im Messenger ins Eingabefeld – auf Wunsch drückt er auch Senden. " +
                        "Greift nur, wenn eine direkte Antwort (↩) nicht möglich ist.",
                    style = MaterialTheme.typography.bodySmall
                )
                if (!helferAn) {
                    Text(
                        "Dafür einmal in Android einschalten: Bedienungshilfen → Installierte Apps → „AI Snip Sende-Helfer“. " +
                            "Android warnt dabei, weil solche Helfer Bildschirminhalte lesen dürfen – AI Snip nutzt das nur direkt nach deinem Tipp auf Senden.",
                        style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.error
                    )
                    OutlinedButton(onClick = {
                        ctx.startActivity(android.content.Intent(android.provider.Settings.ACTION_ACCESSIBILITY_SETTINGS))
                    }) { Text("Bedienungshilfen öffnen") }
                } else {
                    Text("✅ Sende-Helfer ist eingeschaltet.", color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.bodySmall)
                }
                messenger.forEach { a ->
                    Text(a.label, style = MaterialTheme.typography.labelLarge)
                    Chips(
                        listOf("aus" to "Aus", "einfuegen" to "Nur einfügen", "senden" to "Einfügen & senden"),
                        SendeHelfer.stufe(a.pkg)
                    ) { SendeHelfer.setzeStufe(a.pkg, it) }
                }
            }
        }
        // Aufklappen in AI Snip = auch im Messenger gelesen (blaue Haken)
        if (messenger.isNotEmpty()) {
            Karte("✓ Auch im Messenger als gelesen") {
                Text(
                    "Klappst du einen Chat in AI Snip auf, gilt er auch in der App als gelesen – der Absender sieht dann die Lesebestätigung (blaue Haken). " +
                        "Klappt nur, solange die Benachrichtigung noch da ist.",
                    style = MaterialTheme.typography.bodySmall
                )
                messenger.forEach { a ->
                    Schalter(a.label, ChatPflege.syncAn(a.pkg)) { ChatPflege.setzeSync(a.pkg, it) }
                }
            }
        }
        apps.forEach { a ->
            Karte {
                Schalter(a.label, a.enabled) { db.setAppEnabled(a.pkg, it) }
                if (a.enabled) {
                    val chats = remember(rev, a.pkg) {
                        (db.chats(a.pkg) + excl.filter { it.startsWith("${a.pkg}|") }.map { it.substringAfter('|') })
                            .distinct().sorted()
                    }
                    if (chats.isNotEmpty()) Text("Chat ausschließen:", style = MaterialTheme.typography.labelLarge)
                    chats.forEach { chat ->
                        val k = "${a.pkg}|$chat"
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Checkbox(checked = k in excl, onCheckedChange = { aus ->
                                Einst.setAusgeschlossen(k, aus)
                                if (aus) db.loescheChat(a.pkg, chat)
                                Live.rev++
                            })
                            Text(chat)
                        }
                    }
                }
            }
        }
    }
}

@Composable
fun AussehenScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val rev = Einst.rev
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri ->
        if (uri != null) {
            try {
                ctx.contentResolver.openInputStream(uri)?.use { inp ->
                    File(ctx.filesDir, "hintergrund.jpg").outputStream().use { out -> inp.copyTo(out) }
                }
                Einst.hgTyp = "foto"
                Einst.fotoRev = Einst.fotoRev + 1
            } catch (e: Exception) {
                DevLog.log("E700", "Foto konnte nicht übernommen werden", e)
            }
        }
    }
    val fotoWaehlen = {
        picker.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly))
    }

    Seite("Aussehen", onBack, scroll) {
        // Live-Vorschau: zeigt sofort, wie Stil, Schrift und Verzierungen wirken
        StilVorschau()

        Karte("🎨 Farbstil") {
            Chips(listOf("auto" to "Automatisch", "hell" to "Hell", "dunkel" to "Dunkel"), Einst.designModus) {
                Einst.designModus = it
            }
            Umbruch(6.dp) {
                Stil.NAMEN.forEach { (k, n) ->
                    FilterChip(selected = Einst.farbStil == k, onClick = { Einst.farbStil = k }, label = { Text(n) })
                }
            }
            if (Einst.farbStil == "jahreszeit") {
                Text("Welcher Stil zu welcher Jahreszeit:", style = MaterialTheme.typography.labelLarge)
                val stile = Stil.NAMEN.filter { it.first in Stil.FARBEN }
                listOf(
                    Triple("🌱 Frühling", Einst.stilFruehling) { v: String -> Einst.stilFruehling = v },
                    Triple("☀️ Sommer", Einst.stilSommer) { v: String -> Einst.stilSommer = v },
                    Triple("🍂 Herbst", Einst.stilHerbst) { v: String -> Einst.stilHerbst = v },
                    Triple("❄️ Winter", Einst.stilWinter) { v: String -> Einst.stilWinter = v }
                ).forEach { (jz, wert, setzen) ->
                    Text(jz, style = MaterialTheme.typography.bodyMedium)
                    Umbruch(6.dp) {
                        stile.forEach { (k, n) -> FilterChip(selected = wert == k, onClick = { setzen(k) }, label = { Text(n) }) }
                    }
                }
            }
            if (Einst.farbStil == "klassik") {
                Schalter("Farben vom Handy übernehmen (Material You)", Einst.dynamisch) { Einst.dynamisch = it }
                if (!Einst.dynamisch) {
                    Text("Akzentfarbe", style = MaterialTheme.typography.labelLarge)
                    FarbReihe(AKZENTE, Einst.akzent) { Einst.akzent = it }
                }
            }
        }

        Karte("✨ Verzierungen") {
            Schalter("Begrüßung je nach Tageszeit", Einst.begruessung) { Einst.begruessung = it }
            if (Einst.begruessung) {
                var name by remember { mutableStateOf(Einst.nutzerName) }
                OutlinedTextField(
                    value = name, onValueChange = { name = it; Einst.nutzerName = it.take(30) },
                    label = { Text("Dein Name (optional)") }, singleLine = true, modifier = Modifier.fillMaxWidth()
                )
            }
            Schalter("Zweig-Ornament", Einst.dekoZweig) { Einst.dekoZweig = it }
            Schalter("Zier-Trennlinien", Einst.dekoTrenner) { Einst.dekoTrenner = it }
            Schalter("Initiale (großer erster Buchstabe)", Einst.dekoInitiale) { Einst.dekoInitiale = it }
            Schalter("Zitate mit Schmuck-Anführungszeichen", Einst.dekoZitat) { Einst.dekoZitat = it }
            Schalter("Eckverzierungen", Einst.dekoEcken) { Einst.dekoEcken = it }
            Schalter("Jahreszeiten-Deko (Schnee, Blüten, Blätter …)", Einst.dekoJahreszeit) { Einst.dekoJahreszeit = it }
            Schalter("Belohnung bei „Alles gelesen“", Einst.dekoBelohnung) { Einst.dekoBelohnung = it }
        }

        Karte("Hintergrund") {
            Chips(
                listOf("standard" to "Standard", "farbe" to "Farbe", "verlauf" to "Verlauf", "foto" to "Foto"),
                Einst.hgTyp
            ) {
                if (it == "foto" && !File(ctx.filesDir, "hintergrund.jpg").exists()) {
                    fotoWaehlen()
                } else {
                    Einst.hgTyp = it
                }
            }
            if (Einst.hgTyp == "standard") {
                Text("Muster mit Tiefe", style = MaterialTheme.typography.labelLarge)
                Chips(
                    listOf("wellen" to "Wellen", "lichter" to "Lichtpunkte", "huegel" to "Hügel", "kreise" to "Kreise", "schlicht" to "Schlicht"),
                    Einst.hgMuster
                ) { Einst.hgMuster = it }
            }
            if (Einst.hgTyp == "farbe" || Einst.hgTyp == "verlauf") {
                FarbReihe(HG_FARBEN, Einst.hgFarbe) { Einst.hgFarbe = it }
            }
            if (Einst.hgTyp == "foto") {
                OutlinedButton(onClick = fotoWaehlen) { Text("Anderes Foto wählen") }
            }
            if (Einst.hgTyp != "standard") {
                Text("Abdunkeln: ${(Einst.abdunkeln * 100).toInt()} %")
                Slider(value = Einst.abdunkeln, onValueChange = { Einst.abdunkeln = it }, valueRange = 0f..0.8f)
            }
            if (Einst.hgTyp == "foto") {
                Text("Unschärfe: ${Einst.unschaerfe.toInt()}")
                Slider(value = Einst.unschaerfe, onValueChange = { Einst.unschaerfe = it }, valueRange = 0f..25f)
            }
        }

        Karte("Bewegung") {
            Schalter("Bewegter Hintergrund beim Scrollen (Tiefe)", Einst.bewegterHg) { Einst.bewegterHg = it }
        }

        Karte("Schrift") {
            Schalter("Buchschrift für Titel und Lesetext", Einst.buchSchrift) { Einst.buchSchrift = it }
        }

        Karte("Schriftgröße") {
            Text("${(Einst.schrift * 100).toInt()} %")
            Slider(value = Einst.schrift, onValueChange = { Einst.schrift = it }, valueRange = 0.85f..1.4f)
            Text("Beispiel: So groß erscheint deine Zusammenfassung.")
        }
    }
}

val FEHLERCODES = listOf(
    "E100" to "Zugriff auf Benachrichtigungen fehlt",
    "E110" to "Benachrichtigung konnte nicht gelesen werden",
    "E130" to "Doppelte Chats zusammenführen fehlgeschlagen",
    "E131" to "Gelesene Chats aufräumen fehlgeschlagen",
    "E132" to "Android-Benachrichtigung konnte nicht entfernt werden",
    "E200" to "Kein API-Key hinterlegt",
    "E201" to "API-Key ungültig",
    "E202" to "Anfrage- oder Tageslimit / kein Guthaben – AI Snip wartet automatisch oder wechselt zum Ausweich-Anbieter",
    "E203" to "Server-Fehler beim KI-Anbieter",
    "E204" to "Eigenes Kostenlimit erreicht",
    "E205" to "Anfrage abgelehnt",
    "E206" to "Modell nicht gefunden",
    "E207" to "Antwort unerwartet / blockiert",
    "E210" to "API-Key nicht entschlüsselbar",
    "E215" to "Modellliste nicht abrufbar",
    "E220" to "Anbieter ausgefallen – Ausweich-Anbieter genutzt",
    "E230" to "Websuche braucht Gemini- oder Claude-Key",
    "E300" to "Keine Internetverbindung",
    "E310" to "Profil-Import fehlgeschlagen",
    "E400" to "Keine Nachrichten / Artikel vorhanden",
    "E301" to "Seite antwortet zu langsam (Zeitüberschreitung, zweiter Versuch mit mehr Zeit erfolgt automatisch)",
    "E450" to "Artikel nicht ladbar",
    "E454" to "Seite blockt den Abruf – im App-Browser öffnen",
    "E451" to "Bezahlschranke erkannt",
    "E452" to "Kein Artikeltext gefunden",
    "E453" to "Google-News-Link (im Browser öffnen und teilen)",
    "E460" to "News-Feed nicht lesbar",
    "E461" to "Kein News-Feed gefunden",
    "E462" to "Seite ohne eigenen Feed (Google-News-Ausweg möglich)",
    "E470" to "Sprachausgabe nicht verfügbar",
    "E475" to "Vorlese-Dienst (Hintergrund) nicht startbar",
    "E480" to "Bild nicht ladbar / speicherbar",
    "E485" to "Chat-Bild nicht speicherbar",
    "E490" to "Teilen-Karte fehlgeschlagen",
    "E483" to "Mehrere Videos auf der Seite – im Browser geöffnet",
    "E720" to "Scan: Foto konnte nicht übernommen werden / Kamera nicht verfügbar",
    "E721" to "Scan: Texterkennung fehlgeschlagen (Google-Play-Dienste aktualisieren)",
    "E722" to "Scan: Kaum Text erkannt – Foto gerader, näher, bei gutem Licht",
    "E723" to "Scan: Auswertung fehlgeschlagen",
    "E724" to "Scan: Google-News-Suche fehlgeschlagen",
    "E725" to "Scan: Kalender nicht verfügbar",
    "E486" to "KI-Stimme ausgefallen – Handy-Stimme liest weiter",
    "E487" to "Kein abspielbares Video auf der Seite gefunden",
    "E488" to "Video-Wiedergabe / Bild-in-Bild fehlgeschlagen",
    "E489" to "Video-Auflösung ließ sich nicht wechseln",
    "E495" to "Sichern / Wiederherstellen fehlgeschlagen",
    "E496" to "Wöchentliche Sicherung in Downloads fehlgeschlagen",
    "E455" to "Offline-Kopie eines gemerkten Artikels nicht möglich",
    "E471" to "Themen-Einordnung (KI) fehlgeschlagen",
    "E465" to "Bezahlartikel konnte nicht gemerkt werden",
    "E500" to "Update-Prüfung fehlgeschlagen",
    "E501" to "Update-Download oder Installation fehlgeschlagen",
    "E600" to "Keine Displaysperre für App-Sperre",
    "E610" to "Update-Prüfung im Hintergrund fehlgeschlagen",
    "E601" to "Entsperren abgebrochen",
    "E700" to "Hintergrundbild-Fehler",
    "E800" to "Schnellkachel-Fehler",
    "E801" to "Link nicht zu öffnen",
    "E810" to "Benachrichtigungen nicht erlaubt",
    "E811" to "Stichwort-Alarm nicht planbar",
    "E812" to "Stichwort-Prüfung fehlgeschlagen",
    "E813" to "Morgen-Briefing fehlgeschlagen",
    "E820" to "Widget konnte nicht aktualisiert werden",
    "E900" to "App-Absturz",
    "E999" to "Unbekannter Fehler"
)

@Composable
fun EntwicklerScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    var neu by remember { mutableIntStateOf(0) }
    val bericht = remember(neu) { DevLog.bericht(ctx) }
    Seite("Entwickler-Bereich", onBack, scroll) {
        Text(
            "Bei Problemen „Bericht kopieren“ tippen und den Text weiterschicken. " +
                "API-Keys und Nachrichteninhalte sind nicht enthalten.",
            style = MaterialTheme.typography.bodySmall
        )
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button(onClick = { clip.setText(AnnotatedString(bericht)) }, modifier = Modifier.weight(1f)) {
                Text("Bericht kopieren")
            }
            OutlinedButton(onClick = { teilen(ctx, bericht) }, modifier = Modifier.weight(1f)) { Text("Teilen") }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            OutlinedButton(onClick = { neu++ }, modifier = Modifier.weight(1f)) { Text("Aktualisieren") }
            OutlinedButton(onClick = {
                DevLog.loeschen()
                neu++
            }, modifier = Modifier.weight(1f)) { Text("Protokoll löschen") }
        }
        Karte("Bericht") {
            SelectionContainer {
                Text(bericht, fontFamily = FontFamily.Monospace, fontSize = 11.sp)
            }
        }
        Karte("Fehlercodes") {
            FEHLERCODES.forEach { (c, t) -> Text("$c  $t", style = MaterialTheme.typography.bodySmall) }
        }
    }
}

@Composable
fun UeberScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var loeschenOffen by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }

    Seite("Über", onBack, scroll) {
        Karte {
            Text("AI Snip", style = MaterialTheme.typography.headlineSmall)
            Text("Version ${BuildConfig.VERSION_NAME} (Build ${BuildConfig.VERSION_CODE})")
            Text("Sammelt Nachrichten und News-Artikel und fasst sie mit KI nach deinen eigenen Anweisungen zusammen.")
        }
        Karte("Entwickelt von") { Text("Mishka Rockheart") }
        Karte("Datenschutz") {
            Text(
                "Nachrichten werden nur lokal auf diesem Handy gespeichert und nach der eingestellten Frist gelöscht. " +
                    "Nur beim Zusammenfassen werden die ausgewählten Texte an den gewählten KI-Anbieter gesendet. " +
                    "API-Keys liegen verschlüsselt auf dem Gerät."
            )
            TextButton(onClick = { oeffneUrl(ctx, "https://openai.com/policies/privacy-policy") }) {
                Text("Datenschutz OpenAI")
            }
            TextButton(onClick = { oeffneUrl(ctx, "https://policies.google.com/privacy") }) {
                Text("Datenschutz Google")
            }
        }
        Karte("Hinweis") {
            Text(
                "AI Snip ist kostenlos und ohne Gewähr. Zusammenfassungen können Fehler enthalten. " +
                    "Die Kosten der KI-Anbieter trägt der Inhaber des API-Keys."
            )
        }
        Karte("Updates") {
            OutlinedButton(onClick = {
                scope.launch {
                    meldung = "Suche …"
                    UpdateStand.pruefen(erzwingen = true)
                    val u = UpdateStand.info
                    if (u != null) Einst.updateWeg = ""
                    meldung = if (u != null) "Neue Version ${u.version} verfügbar – oben auf „Installieren“ tippen" else "Keine neuere Version gefunden"
                }
            }) { Text("Nach Updates suchen") }
            val m = meldung
            if (m != null) Text(m, style = MaterialTheme.typography.bodySmall)
        }
        Button(
            onClick = { loeschenOffen = true },
            colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.error),
            modifier = Modifier.fillMaxWidth()
        ) { Text("Alle Daten löschen") }
    }

    if (loeschenOffen) {
        AlertDialog(
            onDismissRequest = { loeschenOffen = false },
            title = { Text("Alle Daten löschen?") },
            text = { Text("Gelöscht werden alle gesammelten Nachrichten, News-Artikel, Merkliste, Verlauf, Zusammenfassungen, das Protokoll und das Hintergrundbild. Profile, Quellen und Einstellungen bleiben.") },
            confirmButton = {
                TextButton(onClick = {
                    Db.get(ctx).loescheAlle()
                    DevLog.loeschen()
                    Einst.loescheCaches()
                    Ueberblick.loeschen()
                    File(ctx.filesDir, "hintergrund.jpg").delete()
                    if (Einst.hgTyp == "foto") Einst.hgTyp = "standard"
                    Live.rev++
                    loeschenOffen = false
                    meldung = "Alle Daten gelöscht"
                }) { Text("Löschen") }
            },
            dismissButton = { TextButton(onClick = { loeschenOffen = false }) { Text("Abbrechen") } }
        )
    }
}


/** Einstellungen des Video-Players (erreichbar über ⚙ im Player und unter Einstellungen). */
val QUALI_STUFEN = listOf(0, 1080, 720, 480, 360)

fun qualiName(p: Int) = if (p == 0) "Auto" else "${p}p"

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun QualiWahl(wert: Int, setzen: (Int) -> Unit) {
    var w by remember { mutableIntStateOf(wert) }
    FlowRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
        QUALI_STUFEN.forEach { p ->
            FilterChip(selected = w == p, onClick = { w = p; setzen(p) }, label = { Text(qualiName(p)) })
        }
    }
}

@Composable
fun VideoPlayerKarte() {
    Karte("🎬 Video-Player") {
        Text("Alles, was der Player kann – einzeln ein- und ausschaltbar.", style = MaterialTheme.typography.bodySmall)
        Schalter("Doppeltippen links/rechts = ±10 s", Einst.videoDoppeltipp) { Einst.videoDoppeltipp = it }
        Schalter("Wischen: rechts Lautstärke, links Helligkeit", Einst.videoWischen) { Einst.videoWischen = it }
        Schalter("Gedrückt halten = 2× Geschwindigkeit", Einst.videoHalten) { Einst.videoHalten = it }
        Schalter("Nach unten wischen = Mini-Player", Einst.videoRunter) { Einst.videoRunter = it }
        Schalter("Mini-Player beim Verlassen der Seite", Einst.videoMini) { Einst.videoMini = it }
        Schalter("Stelle merken und weiterschauen", Einst.videoMerken) { Einst.videoMerken = it }
        Schalter("Steuerung in Benachrichtigung & Sperrbildschirm", Einst.videoBenachrichtigung) { Einst.videoBenachrichtigung = it }
        Text("Standard-Auflösung im WLAN", style = MaterialTheme.typography.labelLarge, modifier = Modifier.padding(top = 8.dp))
        QualiWahl(Einst.videoQualiWlan) { Einst.videoQualiWlan = it }
        Text("Standard-Auflösung mobil (spart Datenvolumen)", style = MaterialTheme.typography.labelLarge, modifier = Modifier.padding(top = 4.dp))
        QualiWahl(Einst.videoQualiMobil) { Einst.videoQualiMobil = it }
        Text(
            "Im Player wechselst du jederzeit über „HD ▾“. Manche Seiten bieten nur eine Auflösung an.",
            style = MaterialTheme.typography.bodySmall
        )
        Text(
            "Ohne Benachrichtigung kann Android den Ton im Hintergrund beenden.",
            style = MaterialTheme.typography.bodySmall
        )
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiExtras.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiExtras.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.ScrollState
import androidx.compose.material3.Button
import androidx.compose.material3.FilterChip
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Ein Suchtreffer aus Feed, Merkliste oder Verlauf. */
private data class Treffer(val art: String, val titel: String, val quelle: String, val ts: Long, val url: String, val text: String = "")

/** Suche in Feed, Gemerkt und Verlauf (Titel, Kurztext, Zusammenfassungen). */
@Composable
fun SucheScreen(onBack: () -> Unit, zeigeArtikel: (String) -> Unit) {
    val ctx = LocalContext.current
    val db = Db.get(ctx)
    var frage by remember { mutableStateOf("") }
    var bereich by remember { mutableStateOf("alle") }
    var offen by remember { mutableStateOf<Treffer?>(null) }
    var treffer by remember { mutableStateOf<List<Treffer>>(emptyList()) }
    val fokus = remember { FocusRequester() }
    val fmt = remember { SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY) }
    LaunchedEffect(Unit) {
        try {
            fokus.requestFocus()
        } catch (_: Exception) {
        }
    }
    LaunchedEffect(frage, bereich, Live.rev) {
        val f = frage.trim()
        if (f.length < 2) {
            treffer = emptyList()
            return@LaunchedEffect
        }
        kotlinx.coroutines.delay(250)
        val woerter = f.lowercase().split(Regex("\\s+")).filter { it.isNotBlank() }
        fun passt(vararg t: String): Boolean {
            val s = t.joinToString(" ").lowercase()
            return woerter.all { s.contains(it) }
        }
        treffer = withContext(Dispatchers.IO) {
            val out = mutableListOf<Treffer>()
            if (bereich == "alle" || bereich == "feed") {
                db.feed(1500).filter { passt(it.titel, it.beschreibung, it.anzeige) }.take(60).forEach {
                    out += Treffer("📰 Feed", it.titel, it.anzeige, it.ts, it.original.ifBlank { it.link })
                }
            }
            if (bereich == "alle" || bereich == "gemerkt") {
                db.merkliste().filter { passt(it.titel, it.quelle) }.forEach {
                    out += Treffer("★ Gemerkt", it.titel, it.quelle, it.ts, it.url)
                }
            }
            if (bereich == "alle" || bereich == "verlauf") {
                db.verlauf().filter { passt(it.titel, it.quelle, it.text) }.forEach {
                    out += Treffer("🕘 Verlauf", it.titel, it.quelle, it.ts, it.url, it.text)
                }
            }
            out.sortedByDescending { it.ts }.take(100)
        }
    }

    Seite("Suchen", onBack) {
        OutlinedTextField(
            value = frage, onValueChange = { frage = it },
            label = { Text("Suchbegriff, z. B. Rente Heizung") },
            singleLine = true,
            modifier = Modifier.fillMaxWidth().focusRequester(fokus)
        )
        Umbruch(6.dp) {
            listOf("alle" to "Alles", "feed" to "Feed", "gemerkt" to "Gemerkt", "verlauf" to "Verlauf").forEach { (k, n) ->
                FilterChip(selected = bereich == k, onClick = { bereich = k }, label = { Text(n) })
            }
        }
        if (frage.trim().length >= 2) {
            Text(
                if (treffer.isEmpty()) "Keine Treffer" else "${treffer.size} Treffer",
                style = MaterialTheme.typography.labelMedium
            )
        }
        treffer.forEach { t ->
            Karte {
                Column(
                    Modifier.fillMaxWidth().clickable {
                        when {
                            t.text.isNotBlank() -> offen = if (offen == t) null else t
                            t.url.isNotBlank() -> zeigeArtikel(t.url)
                        }
                    },
                    verticalArrangement = Arrangement.spacedBy(4.dp)
                ) {
                    Text("${t.art} · ${t.quelle} · ${fmt.format(Date(t.ts))}", style = MaterialTheme.typography.labelSmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
                    Text(t.titel, style = titelStil())
                }
                Aufklappen(offen == t) {
                    Formatiert(t.text)
                    TextAktionen(t.text, t.titel)
                    if (t.url.isNotBlank()) Button(onClick = { zeigeArtikel(t.url) }) { Text("Artikel öffnen") }
                }
            }
        }
    }
}

/** Das letzte Morgen-Briefing – mit Vorlesen und „Jetzt erstellen“. */
@Composable
fun BriefingScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var text by remember { mutableStateOf(Briefing.text(ctx)) }
    var zeit by remember { mutableStateOf(Briefing.zeit(ctx)) }
    var laeuft by remember { mutableStateOf(false) }
    var fehler by remember { mutableStateOf<String?>(null) }
    val id = textId(text)

    fun erstellen() {
        scope.launch {
            laeuft = true
            fehler = null
            try {
                text = Briefing.erstellen(ctx)
                zeit = System.currentTimeMillis()
            } catch (e: Exception) {
                fehler = fehlerText(e)
            } finally {
                laeuft = false
            }
        }
    }

    // Aus der Benachrichtigung „🔊 Vorlesen“
    LaunchedEffect(Unit) {
        if (Start.vorlesen && text.isNotBlank()) {
            Start.vorlesen = false
            Sprecher.vorlesen(ctx, id, "Morgen-Briefing", text)
        }
    }

    Seite("☀️ Morgen-Briefing", onBack, scroll) {
        if (text.isBlank()) {
            Text("Noch kein Briefing erstellt. Die Uhrzeit stellst du unter Einstellungen → Morgen-Briefing ein.", style = MaterialTheme.typography.bodyMedium)
        } else {
            Text("Stand: " + SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY).format(Date(zeit)) + " Uhr", style = MaterialTheme.typography.labelMedium)
            Karte {
                Formatiert(text)
                TextAktionen(text, "Morgen-Briefing", id)
            }
        }
        val f = fehler
        if (f != null) FehlerKarte(f) { erstellen() }
        Button(onClick = { erstellen() }, enabled = !laeuft, modifier = Modifier.fillMaxWidth()) {
            Text(if (laeuft) warteText("Briefing wird erstellt …") else "↻ Jetzt erstellen")
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiHilfe.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiHilfe.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import androidx.compose.foundation.ScrollState
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Clear
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.AssistChip
import androidx.compose.material3.Button
import androidx.compose.material3.Icon
import androidx.compose.material3.FloatingActionButton
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInRoot
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch

val HILFE = listOf(
    "Erste Schritte" to listOf(
        "1. Beim ersten Start zustimmen.",
        "2. Auf „Zugriff freigeben“ tippen und AI Snip einschalten. Ist der Schalter grau: „App-Info“ → ⋮ oben rechts → „Eingeschränkte Einstellungen zulassen“.",
        "Anbieter: OpenAI, Google Gemini, Anthropic Claude, Groq, Cerebras oder ein eigener (OpenAI-kompatibler) Dienst. Kostenlos nutzbar: Gemini, Groq und Cerebras (mit Tageslimit).",
        "3. Einstellungen → KI-Anbieter → „🔑 API-Key holen“: Die Seite öffnet sich direkt. Schlüssel erstellen, kopieren, in der App „📋 Einfügen“ und „Key prüfen“ antippen. Google Gemini bietet ein kostenloses Kontingent, OpenAI braucht Guthaben."
    ),
    "Chats" to listOf(
        "Jeder Chat ist eine einklappbare Karte mit Profilbild. Aufgeklappt siehst du die Nachrichten als Sprechblasen – Fotos aus Benachrichtigungen inklusive (Tipp darauf vergrößert).",
        "„Diesen Chat zusammenfassen“ fasst nur diesen einen Chat zusammen – mit Vorlesen.",
        "Discord wird automatisch erkannt. Tipp: wichtige Kanäle in Discord auf „Alle Nachrichten“ benachrichtigen lassen.",
        "Einstellungen → „Bilder aus Chats an die KI senden“: Die KI versteht dann auch Fotos (kostet mehr, nur OpenAI, Gemini, Claude)."
    ),
    "Artikel-Chat" to listOf(
        "Unter jeder Artikel-Zusammenfassung: Fragen stellen und weiter recherchieren. Die KI merkt sich das Gespräch.",
        "Jede Antwort zeigt ihre Herkunft: 📄 Artikel, 🧠 Allgemeinwissen oder 🌐 Websuche (mit Quellen-Links).",
        "„🌐 Web“ schaltet die Websuche für die nächste Frage ein: Die KI sucht dann wirklich im Web (nicht nur im Artikel) und nennt Quellen. Geht mit Groq (kostenlos), Gemini oder Claude. Dauerhaft: Einstellungen.",
        "Ist die Websuche gerade nirgends möglich (Limit), kommt trotzdem eine Antwort – mit dem Hinweis „⚠ Ohne Websuche“.",
        "Unter jeder Antwort steht, wer geantwortet hat, z. B. „— via Groq 🌐“. Nachfragen schicken nur Zusammenfassung und passende Artikel-Absätze mit – das spart Tokens und Limits.",
        "Der Chat wird gespeichert und beim erneuten Öffnen des Artikels fortgesetzt."
    ),
    "Reiter „Chats“" to listOf(
        "Hier sammelt AI Snip neue Nachrichten aus WhatsApp, SMS, Telegram usw. – nur ab der Installation und nur auf deinem Handy.",
        "Zeitraum wählen (Letzte X, Heute, Seit letztem Mal) und „Zusammenfassen“ tippen. Zusammengefasst werden nur ungelesene Nachrichten – immer kurz. Danach gelten sie als gelesen.",
        "Gibt es nichts Neues, erscheint „Keine neuen Nachrichten“ – mit „Trotzdem alles zusammenfassen“ geht es dann doch.",
        "Drei Ebenen: Messenger (WhatsApp, Discord …) → Chats → Nachrichten. Tipp auf eine Messenger-Gruppe klappt sie auf, darin jeder Chat als eigene Karte.",
        "Ungelesen = hell mit Balken und „● 3 neu“. Ein Chat gilt als gelesen, sobald du ihn aufklappst; die Messenger-Gruppe erst, wenn alle Chats darin gelesen sind. Im Chat zeigt eine Linie „── 3 ungelesene Nachrichten ──“, was neu war.",
        "Beim Runterlesen bleibt die Kopfzeile des Chats oben stehen – ▲ klappt jederzeit zu. Unten: „▲ Einklappen“ (der nächste Chat steht dann oben) oder „Nächster ungelesener ▶“.",
        "„Alle als gelesen“ gibt es oben für alles und in jeder offenen Messenger-Gruppe („Gelesen“).",
        "Chat nach rechts wischen = Chat samt Fotos löschen, Messenger-Gruppe wischen = alle Chats dieser App löschen (Profilbilder bleiben). 5 Sekunden lang geht „Rückgängig“.",
        "🗑 oben 1 Sekunde gedrückt halten = alle Chats auf einmal löschen: Die Tonne wird rot, ein roter Punkt wächst, dann vibriert das Handy. Auch hier gibt es 5 Sekunden „Rückgängig“. Ein kurzer Tipp zeigt nur den Hinweis.",
        "Der Zähler am Symbol „Chats“ zeigt, wie viele Nachrichten neu sind.",
        "Fotos aus Chats siehst du schon auf der zugeklappten Karte – antippen vergrößert sie.",
        "In einer Neu-Karte fasst „Neue Nachrichten zusammenfassen“ nur das Ungelesene zusammen, in der normalen Karte „Diesen Chat zusammenfassen“ den ganzen Chat. Die Zusammenfassung oben lässt sich mit dem Pfeil einklappen.",
        "Welche Apps und Chats gesammelt werden, stellst du unter Einstellungen → Apps & Chats ein.",
        "Eine Karte pro Messenger, eine pro Chat. Aufklappen = gelesen: der Chat wird blass, rutscht nach unten, und seine Android-Benachrichtigung verschwindet (abschaltbar unter Einstellungen → Speicher).",
        "Gelesene Chats löschen: Sofort, nach 1 h (Standard), 24 h, 3 Tagen oder Nie – Einstellungen → Speicher. Offene Chats und Profilbilder bleiben.",
        "Auch im Messenger als gelesen markieren (blaue Haken): Einstellungen → Apps & Chats, pro App. Standard aus.",
        "Beim Tippen einer Antwort rückt das Feld über die Tastatur, die Reiter unten machen solange Platz.",
        "Aufklappen springt direkt zur Linie „x ungelesene Nachrichten“ – darunter sofort weiterlesen.",
        "Offener Chat: Antwortfeld und Knöpfe (Zusammenfassen, ▲ Zu, Nächster ▶) liegen fest unten – egal wie lang der Chat ist. ⤒/⤓ am Rand springen zum Anfang bzw. Ende.",
        "Lange Chats zeigen die letzten 20 Nachrichten – „⤒ ältere anzeigen“ holt mehr.",
        "Fotos/Videos, die WhatsApp nicht mitliefert, erscheinen als Kachel „im Messenger ansehen“ – antippen öffnet den Chat."
    ),
    "Antworten aus AI Snip" to listOf(
        "Die Antwortleiste unten ist schmal: oben das Feld (✨ darin = KI-Antwortvorschläge, die seitlich wischbar darüber aufgleiten), darunter 💬 Chat · ✓ Gelesen · 📝 Zusammenfassen · ▲ Zu · ▶ Nächster. Beim Hochscrollen (ältere Nachrichten lesen) und bei offener Tastatur gleiten die Knöpfe weg – mehr Platz für den Chat.",
        "Chat aufklappen → unten „Antwort …“ eintippen und senden. ↩ an der Karte = die Antwort geht direkt raus (über das Antwortfeld der Benachrichtigung, wie bei einer Smartwatch).",
        "💬 an der Karte = die Benachrichtigung ist nicht mehr frisch. Dann öffnet AI Snip den Messenger: WhatsApp-Einzelchats und SMS mit fertigem Text (nur noch Senden tippen), sonst den Chat bzw. die App – dein Text liegt in der Zwischenablage.",
        "„💬 Zum Chat“ springt jederzeit in den Messenger. „✓ Als gelesen“ markiert den Chat auch dort als gelesen (wenn der Messenger das anbietet).",
        "„✨ Antwortvorschläge“: Die KI schlägt 3 passende kurze Antworten vor – antippen übernimmt sie ins Feld (kostet ein paar Tokens).",
        "😊 links im Feld öffnet alle Emojis wie bei WhatsApp (zuletzt benutzte oben, Hautton per langem Druck), ⌨ holt die Tastatur zurück.",
        "Discord: „In den Kanal“ schreibt normal in den Kanal bzw. Unterkanal. „@User antworten“ setzt eine Erwähnung davor (mit Ping, wenn Discord die Nutzer-ID mitschickt). Eine echte Antwort mit Zitat geht nur in Discord: „💬 In Discord“ öffnet den Kanal, Text einfügen."
    ),
    "Automatisch senden" to listOf(
        "↩ an der Chat-Karte: Antwort geht direkt raus. Nach einem Neustart holt AI Snip das Antwortfeld aus noch vorhandenen Benachrichtigungen zurück.",
        "💬: AI Snip öffnet den Messenger. WhatsApp-Einzelchats: Mit „📇 Kontakte erlauben“ steht dein Text direkt im Eingabefeld.",
        "Sende-Helfer: Einstellungen → Apps & Chats → 🤖 pro App „Nur einfügen“ (du drückst nur noch Senden) oder „Einfügen & senden“ (komplett automatisch). Einmal in Android unter Bedienungshilfen einschalten.",
        "Discord: Kanal/Unterkanal und „@User antworten“ klappen mit dem Helfer, solange die Benachrichtigung noch da ist. Die echte Antwort mit Zitat geht nur in Discord selbst."
    ),
    "Profile" to listOf(
        "Ein Profil ist deine Anweisung an die KI, z. B. deine ChatGPT-Projektanweisungen.",
        "★ = Standard für Chats und die Schnellkachel, 📰 = Standard für Artikel.",
        "Mit „Exportieren“ kannst du Profile an Freunde schicken, mit „Importieren“ übernehmen."
    ),
    "Reiter „News“" to listOf(
        "Über ✏️ Quellen hinzufügen: einfach die Adresse eingeben (z. B. welt.de, epochtimes.de) oder einen Vorschlag antippen. Der Feed wird automatisch gefunden.",
        "Mit ⟳ aktualisieren – „⟳ 4/34 Quellen“ zeigt live den Fortschritt, danach kurz das Ergebnis und welche Seiten nicht erreichbar waren (antippen). Ein Tipp auf Foto oder Überschrift fasst den Artikel zusammen. Oben rechts an jeder Karte: ♡ = Merken, ⇥ = im Browser öffnen.",
        "Artikel nach rechts wischen = ausblenden (kommt auch beim Aktualisieren nicht wieder). Damit beim Scrollen nichts versehentlich verschwindet, zählt nur eine deutlich waagerechte Bewegung, und gelöscht wird erst ab halber Kartenbreite – die Karte bekommt dabei eine rote Umrandung. 5 Sekunden lang geht „Rückgängig“.",
        "Google-News-Artikel löst AI Snip im Hintergrund zur echten Seite auf: Dann gibt es ein Vorschaubild und die Zusammenfassung direkt in der App. Seiten, die Bilder sperren (z. B. BILD), liefern ihr Vorschaubild über den unsichtbaren Browser. „Ersatzbilder nur im WLAN“ findest du unter ✏️ Quellen.",
        "„+ … abonnieren“ kommt in eine Warteschlange: weiterscrollen, oben rechts zeigt „Abos: 2 in Arbeit“ den Stand (antippen für die Liste). Seiten ohne eigenen Feed werden standardmäßig über Google gefolgt – umstellbar unter ✏️ Quellen → „Seiten ohne eigenen Feed“.",
        "„Überblick über die Schlagzeilen“ fasst alle ungelesenen Meldungen günstig in einem Text zusammen.",
        "Filter: nur bestimmte Themen zeigen oder Themen ausblenden (Wörter mit Komma trennen).",
        "Reihenfolge im Feed: 🔴 Eilmeldungen ganz oben, dann neue Artikel deiner ★ Favoriten, dann alle übrigen – gemischt, höchstens 2 Artikel einer Quelle hintereinander.",
        "Favoriten: unter ✏️ → Meine Quellen den Stern ☆ antippen (wird gelb ★).",
        "Vielschreiber begrenzen (✏️ → Vielschreiber): höchstens 5–25 Artikel pro Quelle und Tag, Standard 15.",
        "Seiten ohne eigenen Feed: AI Snip sucht automatisch eine News-Sitemap. Gibt es auch die nicht, kannst du der Seite über Google News folgen.",
        "▶ Video-Einträge (z. B. tagesschau-Sendungen) spielen direkt in AI Snip – siehe „Videos“.",
        "Neue Artikel verschieben deine Leseposition nicht – oben erscheint „↑ neue Artikel“. Ein Tipp auf den aktiven Reiter unten springt nach oben.",
        "Google News zeigt die echte Zeitung samt Logo. Mit „… abonnieren“ fügst du diese Zeitung direkt als Quelle hinzu – dann kommen ihre Artikel mit Foto, und doppelte Google-Einträge werden ausgeblendet.",
        "Google-News-Artikel öffnen sich im Browser – dort über ⋮ → Teilen → AI Snip zusammenfassen.",
        "🏷 Themen-Leiste (unter Alle/Regionen): Politik, Wirtschaft, Sport … mit Anzahl – mehrere antippbar, gilt je Reiter. Blasse Themen haben gerade keine Artikel. Einordnung: Rubrik der Seite → Adresse → KI (50 Titel je Anfrage, einmalig).",
        "Themen ausblenden, sortieren oder eigene anlegen (z. B. Bitcoin): ⚙ neben den Reitern → „🏷 Themen“. Dort auch der Schalter „KI-Einordnung“.",
        "📰 „3 Quellen · vergleichen“: Gleiche Meldung aus mehreren Seiten wird zu einer Karte gebündelt. Antippen zeigt alle Berichte und „Berichte vergleichen“ (was jede Quelle betont oder weglässt).",
        "🔍 Suche oben in News, Gemerkt und Verlauf: findet Schlagzeilen, gemerkte Artikel und alte Zusammenfassungen.",
        "🔓 „Ohne Bezahlartikel“ (vorne in der Themen-Leiste): Artikel mit SPIEGEL+, Z+, BILDplus, WELTplus, F+, SZ Plus usw. werden gar nicht erst aufgenommen – kein Bild, keine KI. Erkannt an Adresse, Titel, Rubrik und am Seitenkopf. Ausschalten holt die übersprungenen der letzten 24 Stunden zurück, ältere nicht.",
        "Aktualisieren: nach unten ziehen – den Fortschritt zeigt die schmale Anzeige unter der Uhr.",
        "Bezahlartikel: Neue Artikel von Verlagen mit Abo-Angebot (SPIEGEL, kicker, Ruhr Nachrichten …) werden vor dem Anzeigen kurz geprüft. Kürzel wie (k+), RN+ oder Z+ werden erkannt. Wo einmal eine Bezahlschranke war, prüft die App künftig automatisch.",
        "▶ Videoseiten erkennt die App und spielt sie direkt ab – auch, wenn ein Artikel statt Text nur ein Video enthält.",
        "Beim Aktualisieren zeigt der ⟳-Knopf oben den Fortschritt („25/26“), weggescrollt die schmale Anzeige unter der Uhr.",
        "📷 „Mit Bild holen“ (bei Artikeln über Google News): Die Seite wird als eigene Quelle aufgenommen – ihre Artikel kommen danach direkt, mit Bild und schneller. Doppelte (Google + direkt) blendet die App aus."
    ),
    "Artikel aus anderen Apps" to listOf(
        "Im Browser oder Google-Feed einen Artikel öffnen → ⋮ → Teilen → AI Snip. Die Zusammenfassung erscheint als Fenster über dem Artikel.",
        "Bei Bezahlschranken: Text im Browser markieren → im Menü „AI Snip“ wählen.",
        "Blockt eine Seite den Abruf (z. B. zeit.de, Fehler E454), versucht AI Snip es automatisch über einen unsichtbaren Browser. Klappt das nicht: „🌐 Im App-Browser öffnen“, Cookie-Hinweis bestätigen (oder mit Abo anmelden) und „✂ Zusammenfassen“ tippen. Die Bestätigung bleibt gespeichert.",
        "Länge wählbar: Kurz, Mittel oder Ausführlich. Unten kannst du Rückfragen zum Artikel stellen."
    ),
    "Fotos & Querformat" to listOf(
        "Artikel zeigen ihr Originalfoto. Fehlt eins, erscheint eine Themenkarte. Die 🔍-Lupe öffnet das Foto im Vollbild – mit zwei Fingern oder Doppeltippen zoomen, Teilen oder Speichern.",
        "Einstellungen → Bilder im News-Feed: Immer, Nur im WLAN oder Aus.",
        "Hat ein Artikel kein Titelbild, nimmt der Feed das erste passende Foto aus dem Text (ohne Logos, Werbung und Mini-Bilder).",
        "📷 Collage im Artikel: Hat ein Artikel mehrere Fotos, erscheinen sie beim Öffnen als Collage – oben groß, darunter Kacheln. Kachel antippen = wird zum großen Bild. 🔍 öffnet die Galerie: oben groß und zoombar, unten die Bilderleiste zum Wischen. Doppeltippen aufs große Foto = ganz allein im Vollbild (nochmal doppeltippen = zurück).",
        "Einstellungen → 📷 Artikelfotos: Immer, Nur im WLAN (Standard – mobil erscheint „📷 Fotos laden“) oder Aus. Geladen wird erst beim Öffnen eines Artikels.",
        "Handy quer halten: schmale Navigation rechts. Im Feed steht ein Artikel pro Bildschirm – Foto links, Text rechts – und rastet beim Wischen sanft in der Mitte ein. Die News-Leiste oben verschwindet beim Scrollen (✏️ ⟳ ⚙ wandern dann in die rechte Leiste) und kommt ganz oben wieder.",
        "Geöffnete Artikel im Querformat: links Foto, Titel und alle Knöpfe, rechts die Zusammenfassung mit viel Platz zum Lesen."
    ),
    "Artikel öffnen & Originaltext" to listOf(
        "Im Feed öffnet ein Tipp auf das Foto oder die Überschrift den Artikel und startet die Zusammenfassung. Die 🔍-Lupe vergrößert nur das Foto.",
        "In der Artikelansicht gibt es den eingeklappten Bereich „📄 Originaltext“: der komplette Artikel ohne Werbung und Banner – auch zum Vorlesen."
    ),
    "Als Karte teilen" to listOf(
        "Unter jeder Artikel-Zusammenfassung (und im Verlauf) „Als Karte teilen“ antippen.",
        "Format (Chat 4:5 oder Status 9:16), Stil (Dunkel, Hell, Akzentfarbe) und Foto an/aus wählen, Vorschau prüfen, dann z. B. an WhatsApp senden. Überschrift und Link werden mitgeschickt."
    ),
    "Sichern & Wiederherstellen" to listOf(
        "Einstellungen → Sichern & Wiederherstellen: Profile, Quellen, Filter und Einstellungen als Datei sichern oder direkt an Freunde senden.",
        "„Wiederherstellen“ liest eine Sicherung ein. API-Keys werden nie gesichert – die trägt jeder selbst ein.",
        "Automatisch: jede Woche eine Sicherung in Downloads/AI Snip (die letzten 4, ohne API-Keys). Abschaltbar in derselben Karte."
    ),
    "Reiter „Gemerkt“" to listOf(
        "Hier landen Artikel, die du mit „Merken“ gespeichert hast.",
        "📚 „Paket erstellen“ fasst bis zu 10 ungelesene gemerkte Artikel zusammen: jeder bekommt eine Kurz-Zusammenfassung, dazu ein gemeinsamer Überblick. Die Artikel gelten dann als gelesen und klappen mit dem Überblick in eine Paketkarte.",
        "Neue gemerkte Artikel? „Weitere zusammenfassen“ macht daraus ein neues Paket.",
        "Oben für alle Pakete: „▶ Gesamtüberblick“ liest eine Zusammenfassung über alle Artikel (z. B. 20 aus 2 Paketen), „▶ Einzeln“ liest jede Artikel-Zusammenfassung nacheinander.",
        "Auf jeder Paketkarte dieselben zwei Knöpfe – nur für dieses Paket. Beim Einzeln-Vorlesen springt ⏩ zum nächsten Artikel, ⏪ zum Anfang bzw. zum vorherigen.",
        "Paket nach rechts wischen = löschen. „↩ Zurück in die Liste“ macht die Artikel wieder ungelesen.",
        "Herz im Feed: rot = gemerkt (antippen entfernt ihn aus Gemerkt, auch aus einem Paket), gelb umrandet = schon einmal gemerkt, leer = noch nie.",
        "📴 Gemerkte Artikel werden samt Text gespeichert – ohne Netz öffnet sich die Offline-Kopie („offline lesbar“)."
    ),
    "Reiter „Scans“" to listOf(
        "📷 Scannen: Kamera oder Galerie (auch mehrere Seiten). Oder in jeder App ein Bild teilen → „AI Snip“ (derselbe Eintrag wie für Links – kein zusätzliches Symbol). App-Symbol lange drücken → „Scannen“ öffnet direkt die Kamera.",
        "✂ Zuschneiden: AI Snip sucht den Artikel im Foto automatisch (Überschrift + zugehörige Spalte, ohne Menüs und Werbung). Ecken ziehen – eine Lupe hilft beim genauen Setzen; schräg gezogene Ecken werden gerade entzerrt. ✨ Auto · ⟳ Drehen · ⬚ Ganzes Bild · ☀ Lesbar (mehr Kontrast für Papierfotos).",
        "Typ oben wählen: 📰 Artikel oder 📄 Dokument (Brief, Rechnung, Bescheid) – AI Snip schlägt ihn selbst vor. Mehrere Seiten: ➕ Seite, ◀ ▶ zum Umsortieren, 🗑 zum Entfernen.",
        "Die Texterkennung läuft auf dem Handy (Google ML Kit) – das Foto verlässt das Handy nicht, nur der erkannte Text geht an die KI.",
        "Artikel: Zusammenfassung wie im Feed. „🔎 Artikel im Netz suchen“ sucht über Google News (kostenlos) und zeigt bis zu 3 Funde als aufklappbare Unterkarten – aufgeklappt wie ein Artikel aus dem Feed, mit „⚖ Vergleichen“ (Foto gegen Online-Fassung). Findet Google News nichts, sucht die KI im Web.",
        "Dokument: Das Wichtigste – wer will was, was ist zu tun, Fristen und Beträge. Fristen lassen sich mit einem Tipp in den Kalender übernehmen.",
        "Filter oben: Alle · Artikel · Dokumente · Online gefunden. Scan nach rechts wischen = löschen (Fotos werden mit gelöscht)."
    ),
    "Reiter „Verlauf“" to listOf(
        "Die letzten 50 Artikel-Zusammenfassungen und Überblicke. Antippen zum Lesen, Vorlesen oder Teilen.",
        "Wird derselbe Artikel erneut zusammengefasst, kommt das Ergebnis kostenlos aus dem Verlauf."
    ),
    "Vorlesen" to listOf(
        "„🔊 Vorlesen“ nutzt die Sprachausgabe deines Handys – kostenlos. Der gelesene Satz ist farbig markiert, der Text scrollt mit.",
        "Die dunkle Vorlese-Leiste ist unten angeheftet: ⏮ / ⏭ = Satz zurück/vor, ⏸ / ▶ = Pause/Weiter, Schieberegler = beliebige Stelle, Tempo 0,75× bis 2×, ✕ = beenden.",
        "Scrollst du selbst oder ziehst den Regler, pausiert das Mitscrollen. „↧ Zur Stelle“ springt zurück zum gelesenen Satz.",
        "Ein Tipp auf einen Satz im Text liest ab dort vor.",
        "Im Hintergrund und auf dem Sperrbildschirm steuerst du über den Medien-Player in den Benachrichtigungen – auch per Kopfhörer-Taste. Kopfhörer abziehen pausiert.",
        "Stimme, Tempo und Mitscrollen: Einstellungen → Vorlesen. „Weitere Stimmen laden“ öffnet die Android-Sprachausgabe."
    ),
    "KI-Stimme" to listOf(
        "Einstellungen → 🎙 KI-Stimme: Google Gemini oder OpenAI wählen – klingt deutlich natürlicher als die Handy-Stimme.",
        "Stimme (z. B. Kore, Charon) und Stil (Nachrichtensprecher, Ruhig, Freundlich, Lebendig) wählen und mit „▶ Probe anhören“ testen.",
        "Gemini ist im kostenlosen Kontingent enthalten (kleines Limit), OpenAI kostet etwa 1,5 Cent pro Minute und wird am 6. Januar 2027 eingestellt.",
        "Fertige Audios werden gespeichert: Dieselbe Zusammenfassung nochmal vorlesen kostet nichts. „Leeren“ gibt den Speicher frei.",
        "Beim ersten Satz dauert es kurz („Stimme wird erzeugt …“). Fehlt der Key oder gibt es einen Fehler, liest automatisch die Handy-Stimme weiter.",
        "Achtung: Zu viele Anfragen kurz hintereinander (z. B. mehrmals „Probe anhören“ oder schnelles Springen beim Vorlesen) lösen den Fehler E202 aus. Dann kurz warten – solange liest die Handy-Stimme weiter."
    ),
    "Weitere Handy-Stimmen installieren" to listOf(
        "Die kostenlosen Handy-Stimmen kommen von Google. Im Play Store heißt die App „Speech Recognition & Synthesis“ (Google LLC) – auf Deutsch auch „Sprachdienste von Google“. Installieren bzw. aktualisieren.",
        "1. AI Snip → Einstellungen → Vorlesen → „Weitere Stimmen laden“. Die Sprachausgabe von Android öffnet sich.",
        "2. Als bevorzugtes Modul „Sprachdienste von Google“ wählen.",
        "3. Auf das ⚙ Zahnrad daneben → „Sprachdaten installieren“ → „Deutsch (Deutschland)“ → Stimmen herunterladen (am besten im WLAN).",
        "4. Zurück in AI Snip: „Stimme wählen“, mit „▶ Probe“ anhören und die beste übernehmen. ⭐ = höchste Qualität.",
        "Samsung-Handys nutzen oft die Samsung-Sprachausgabe – für mehr deutsche Stimmen auf Google umstellen."
    ),
    "Videos" to listOf(
        "▶ Video-Einträge im Feed spielen direkt in AI Snip. YouTube-Videos öffnen sich in der YouTube-App. Der rote Balken auf der Karte zeigt, wie weit du schon geschaut hast.",
        "Steuerung liegt auf dem Video: einmal tippen = ein-/ausblenden. ⏪ ▶ ⏩ in der Mitte, unten Zeitleiste, Tempo und ⛶ Vollbild, oben ▣ Bild-im-Bild und ⚙ Player-Einstellungen.",
        "Gesten: Doppeltippen links/rechts = 10 s zurück/vor (weiter tippen = 20 s, 30 s …). Rechts wischen = Lautstärke, links = Helligkeit. Gedrückt halten = 2×. Nach unten wischen = Mini-Player.",
        "Mini-Player: Verlässt du die Seite, läuft das Video klein über den Reitern weiter – antippen holt es groß zurück, ✕ beendet (Ton klingt kurz aus, die Leiste gleitet weg).",
        "Auflösung: oben im Player „HD ▾“ – Auto oder feste Stufe (1080p, 720p, 480p …), Wechsel ohne Neustart an derselben Stelle. Standard getrennt für WLAN und mobile Daten unter ⚙. Manche Seiten bieten nur eine Auflösung an.",
        "Wechsel zu Feed, Mini-Player oder Vollbild läuft ohne Hänger und ohne Rücksprung weiter.",
        "WDR, ARD-Mediathek und tagesschau: AI Snip liest den Player der Seite aus und spielt genau den Clip der Karte. Sind auf einer Seite mehrere Videos und ist unklar welches, öffnet sich die Seite im Browser.",
        "Führen zwei Karten zum selben Video oder zur selben Seite, werden sie zu einer Karte („📰 2 Quellen“).",
        "Nach ✕ zeigt das Video ein großes ▶ – es geht an derselben Stelle weiter. Die Stelle bleibt auch für später gemerkt.",
        "Home-Taste oder ▣: Das Video schwebt als kleines Fenster über anderen Apps weiter. Steuerung auch in der Benachrichtigung und auf dem Sperrbildschirm.",
        "Jede Funktion lässt sich unter ⚙ im Player (oder Einstellungen → 🎬 Video-Player) einzeln abschalten."
    ),
    "News-Überblick" to listOf(
        "„Überblick über die Schlagzeilen“ erstellt eine Übersicht mit einem Foto pro Thema. Ein Tipp aufs Foto öffnet den Artikel.",
        "Der Überblick lässt sich einklappen (▴/▾) und bleibt gespeichert, bis du einen neuen erstellst. Liest er gerade vor, erscheint ⏸ in der eingeklappten Leiste."
    ),
    "Darstellung & Textstil" to listOf(
        "Zusammenfassungen beginnen mit dem Kasten „Auf einen Blick“, danach Abschnitte mit Überschriften und am Ende das Fazit.",
        "Textstil wählbar: Gemischt (Fließtext mit einzelnen Stichpunkten), Fließtext oder Stichpunkte – im Artikel-Fenster oder in den Einstellungen.",
        "Keine Wiederholungen: Jede Aussage steht nur einmal – oben die Kernaussage, dann nur Neues, am Ende eine Einordnung statt Wiederholung.",
        "▶ neben dem Aufklapp-Pfeil (Chat-Zusammenfassung, News-Überblick, Verlauf) und oben im Artikel liest sofort vor, auch zugeklappt; während des Vorlesens wird er zu ⏸.",
        "Kopieren und Teilen wandeln Fettdruck automatisch ins WhatsApp-Format um."
    ),
    "Ausweich-Anbieter" to listOf(
        "Ist ein Anbieter überlastet, am Tageslimit oder nicht erreichbar, wechselt AI Snip automatisch zum nächsten in deiner Reihenfolge (Einstellungen → Ausweich-Anbieter, mit Pfeilen sortieren).",
        "Genutzt werden nur Anbieter mit eingetragenem Key (✓). Unter jeder Zusammenfassung steht, wer sie geschrieben hat.",
        "Tipp: Mehrere kostenlose Anbieter einrichten (z. B. Gemini → Groq → Cerebras) – dann reicht das Gratis-Kontingent fast immer.",
        "Oben in jedem Reiter zeigt der Chip „⚡ Groq ▾“ den aktiven Anbieter (⟳ = arbeitet gerade, ⏳ = Limit-Pause). Antippen: schnell wechseln, 🌐 = kann im Web suchen, ⏳ mit Restzeit.",
        "Am Limit wechselt AI Snip sofort zum nächsten Anbieter und fragt den pausierten erst nach der gemeldeten Wartezeit wieder. Bei einem Limit-Fehler erscheint „⚡ Zu … wechseln & nochmal“."
    ),
    "Modell wählen" to listOf(
        "Einstellungen → KI-Anbieter → „Verfügbare Modelle anzeigen“ listet alle Modelle, die dein Key nutzen darf. Antippen zum Übernehmen.",
        "Bei Überlastung (Fehler E202/E203) versucht AI Snip es automatisch bis zu 3-mal. Danach hilft „↻ Erneut versuchen“.",
        "Anfragelimit (E202): Ist ein Ausweich-Anbieter eingerichtet, wechselt AI Snip sofort dorthin. Sonst wartet die App so lange, wie der Anbieter vorgibt („⏳ neuer Versuch in 20 s …“), und versucht es dann erneut."
    ),
    "Schnellkachel" to listOf(
        "Statusleiste zweimal herunterziehen → Stift → Kachel „AI Snip“ in die aktiven Kacheln ziehen.",
        "Ein Tippen fasst die Chats sofort mit deinem Standard-Profil zusammen."
    ),
    "Regional-Feed" to listOf(
        "Im Reiter News oben rechts auf ⚙ tippen. Dort „📍 Mein Standort“ wählen oder eine Stadt, ein Bundesland oder einen Staat eintippen (z. B. Mainz, Bayern, Österreich).",
        "Jede Region bekommt oben einen eigenen Reiter: „Alle“ | „📍 Mainz“ | … Mehrere Regionen sind möglich, mit ↑ ↓ sortieren, mit 🗑 löschen.",
        "Interessen (z. B. Verkehr, Polizei, Veranstaltungen oder eigene wie „Fastnacht“) gelten nur für diesen Regional-Feed: AI Snip sucht gezielt danach, passende Artikel bekommen ein Abzeichen (z. B. 🚗 Verkehr).",
        "„Nur meine Interessen zeigen“ blendet in dieser Region alles andere aus.",
        "Die Meldungen kommen über Google News plus Artikel aus deinen eigenen Quellen, in denen die Region vorkommt. Google-Artikel öffnen sich im Browser – mit „+ … abonnieren“ kommen sie künftig direkt mit Zusammenfassung.",
        "Unten in den Optionen führt „Weitere Feed-Einstellungen →“ zu Quellen, Filtern, Vielschreibern und Stichwort-Alarm."
    ),
    "Stichwort-Alarm" to listOf(
        "Unter News → ✏️ einschalten und Stichwörter eintragen (z. B. Rente, Heizung, Nvidia).",
        "AI Snip prüft etwa stündlich und meldet neue passende Artikel. Das kostet keine KI-Gebühren.",
        "Jeder Treffer kommt als eigene Benachrichtigung: aufklappen zeigt Foto, Überschrift und Anfang des Artikels. Antippen oder „✂ Zusammenfassen“ öffnet direkt die Zusammenfassung, „♡ Merken“ speichert ihn für später.",
        "Mehrere Treffer werden gebündelt. Eilmeldungen erscheinen genauso, mit 🔴."
    ),
    "Morgen-Briefing" to listOf(
        "Einstellungen → ☀️ Morgen-Briefing: einschalten und Uhrzeit wählen.",
        "Zur Uhrzeit kommt eine Benachrichtigung mit den Top 5 aus Feed und Regionen und was in deinen Chats los war. „🔊 Vorlesen“ liest es direkt vor.",
        "„Briefing öffnen / jetzt erstellen“ zeigt das letzte Briefing oder erstellt sofort ein neues. Kostet eine kleine KI-Anfrage."
    ),
    "Widget" to listOf(
        "Startbildschirm lange drücken → Widgets → AI Snip „Stichwörter“.",
        "Zeigt die neuesten Schlagzeilen zu deinen Alarm-Stichwörtern (News → ✏️) und ungelesene Chats. Schlagzeile antippen = Zusammenfassung."
    ),
    "Datenschutz" to listOf(
        "Alle gesammelten Nachrichten, Fotos und Profilbilder liegen nur auf deinem Handy – AI Snip hat keinen eigenen Server.",
        "Nur wenn du zusammenfassen lässt, gehen die Texte (und auf Wunsch Fotos) an den gewählten KI-Anbieter.",
        "Chat nach rechts wischen: Alle Nachrichten dieses Chats und die Fotos daraus werden sofort vom Handy gelöscht. Profilbilder bleiben erhalten, weil sie auch zu anderen Chats derselben Person gehören können – sie werden nach der eingestellten Anzahl Tage automatisch gelöscht. Nach 5 Sekunden ist das endgültig – vorher geht „Rückgängig“.",
        "🗑 oben im Reiter Chats 1 Sekunde gedrückt halten löscht alle Chats und Fotos auf einmal (Profilbilder bleiben).",
        "Zum Auflösen von Google-News-Links öffnet AI Snip den Google-Link kurz in einem unsichtbaren Browser und bricht ab, sobald die echte Adresse feststeht. Dabei wird Googles Cookie-Hinweis automatisch bestätigt.",
        "Regional-Feed mit „Mein Standort“: Der ungefähre Standort wird nur einmal zum Ermitteln des Ortsnamens genutzt und nicht gespeichert oder gesendet – gesucht wird nur mit dem Ortsnamen.",
        "Ältere Nachrichten und Bilder löscht AI Snip automatisch nach der eingestellten Anzahl Tage.",
        "Einstellungen → Über → „Alle Daten löschen“ entfernt alles auf einmal. API-Keys landen nie in Sicherungen oder Fehlerberichten."
    ),
    "Kosten" to listOf(
        "Kostenlos nutzbar: Google Gemini, Groq und Cerebras – jeweils mit Tageslimit. OpenAI und Claude brauchen Guthaben.",
        "Jede Zusammenfassung zeigt Tokens und ungefähre Kosten. Die Preise kannst du in den Einstellungen anpassen.",
        "Mit dem Kostenlimit legst du einen Höchstbetrag pro Monat fest. Danach blockiert die App weitere Anfragen."
    ),
    "Aussehen & Sicherheit" to listOf(
        "Einstellungen → Aussehen: oben die Live-Vorschau. Farbstil Rosé, Salbei, Lavendel, Mokka oder Klassik – jeweils hell und dunkel.",
        "„🍃 Jahreszeit“ (Standard) wechselt den Stil automatisch: Frühling Salbei, Sommer Rosé, Herbst Mokka, Winter Lavendel – die Zuordnung ist änderbar.",
        "Hintergrund-Muster mit Tiefe: Wellen, Lichtpunkte, Hügel, Kreise oder schlicht. Mit „Bewegter Hintergrund“ wandert es beim Scrollen leicht mit. Eigenes Foto geht weiterhin.",
        "Verzierungen (einzeln abschaltbar): Begrüßung mit deinem Namen, Zweig-Ornament, Zier-Trennlinien, Initiale, Zitat-Schmuck, Eckverzierungen, Jahreszeiten-Deko und eine kleine Belohnung bei „Alles gelesen“.",
        "Buchschrift für Titel und Lesetext – abschaltbar unter Aussehen → Schrift.",
        "Im Feed erscheint beim Herunterscrollen unten rechts ein ↑ – springt an den Anfang und zeigt neue Artikel als Zahl.",
        "App-Sperre: Fingerabdruck oder PIN. Erneut gesperrt wird erst nach der gewählten Zeit (Standard 2 Min.) – danach bist du wieder genau dort, wo du warst.",
        "Bei aktiver Sperre zeigt die App-Übersicht keine Vorschau deiner Inhalte. API-Keys werden verschlüsselt gespeichert."
    ),
    "Keine Nachrichten?" to listOf(
        "Reiter „Chats“ zeigt E100? Dann fehlt der Zugriff auf Benachrichtigungen: „Zugriff freigeben“ antippen und AI Snip einschalten.",
        "AI Snip sieht nur Nachrichten, die als Benachrichtigung erscheinen – und erst ab der Installation. Ältere Nachrichten gibt es nicht.",
        "Im Messenger müssen Benachrichtigungen an sein (auch für Gruppen). Stummgeschaltete Chats liefern oft nichts.",
        "Einstellungen → Apps & Chats: Ist die App (z. B. WhatsApp, Discord) eingeschaltet?",
        "Manche Handys beenden Apps im Hintergrund: Android-Einstellungen → Apps → AI Snip → Akku → „Nicht eingeschränkt“."
    ),
    "Häufige Fehler" to listOf(
        "E100 – Zugriff auf Benachrichtigungen fehlt (siehe „Keine Nachrichten?“).",
        "E200 – Kein API-Key eingetragen. E201 – Key falsch oder ohne Berechtigung: neu kopieren und „Key prüfen“.",
        "E202 – Anfrage- oder Tageslimit erreicht. AI Snip wartet automatisch oder wechselt zum Ausweich-Anbieter.",
        "E203 – Anbieter überlastet, gleich nochmal versuchen. E206 – Modell nicht gefunden: „Verfügbare Modelle anzeigen“ und eins antippen.",
        "E300 – Keine Internetverbindung. E301 – Seite antwortet zu langsam: AI Snip versucht es automatisch nochmal mit mehr Zeit und dann über den Browser-Kern. E454 – Seite blockt: „🌐 Im App-Browser öffnen“. E462 – Seite hat keinen Feed: über Google News folgen.",
        "Alle Codes stehen im Entwickler-Bereich."
    ),
    "Probleme melden" to listOf(
        "Fehler zeigen einen Code (z. B. E201). Die Bedeutung steht im Entwickler-Bereich.",
        "Einstellungen → Entwickler-Bereich → „Bericht kopieren“ und an den Entwickler schicken. Keys und Nachrichteninhalte sind nicht enthalten.",
        "Ist AI Snip abgestürzt, fragt die App beim nächsten Start: „Bericht kopieren“ – einfach an den Entwickler schicken."
    ),
    "Updates" to listOf(
        "Gibt es eine neue Version, erscheint oben in allen Bereichen die Leiste „⬆ Update verfügbar“.",
        "„Installieren“ lädt das Update direkt in der App und öffnet die Installation. Beim ersten Mal fragt Android nach der Erlaubnis „Apps aus dieser Quelle installieren“.",
        "„Neu ▾“ zeigt, was sich geändert hat. ✕ blendet den Hinweis bis zur nächsten Version aus.",
        "Die neue Version installiert sich über die alte, alle Daten bleiben erhalten.",
        "AI Snip sucht beim Zurückholen der App (höchstens alle 15 Minuten) und alle 6 Stunden im Hintergrund nach Updates – eine neue Version meldet eine Benachrichtigung. Nach dem Hochladen braucht GitHub etwa 5–10 Minuten zum Bauen."
    )
)

/** Häufige Fragen zur Einrichtung: Frage → Abschnitt der Hilfe. */
private val SCHNELLFRAGEN = listOf(
    "Wie bekomme ich einen API-Key?" to "Erste Schritte",
    "Was ist kostenlos?" to "Kosten",
    "Wie richte ich die Chats ein?" to "Reiter „Chats“",
    "Warum sehe ich keine Nachrichten?" to "Keine Nachrichten?",
    "Wie füge ich News-Quellen hinzu?" to "Reiter „News“",
    "Was bedeutet ein Fehlercode?" to "Häufige Fehler",
    "Wie richte ich einen Ausweich-Anbieter ein?" to "Ausweich-Anbieter",
    "Wie bekomme ich eine schönere Stimme?" to "KI-Stimme",
    "Wie installiere ich weitere Stimmen?" to "Weitere Handy-Stimmen installieren",
    "Wie lösche ich einen Chat samt Bildern?" to "Datenschutz",
    "Wie richte ich meinen Regional-Feed ein?" to "Regional-Feed",
    "Wie antworte ich aus AI Snip?" to "Antworten aus AI Snip",
    "Wie sendet AI Snip automatisch?" to "Automatisch senden",
    "Wie filtere ich nach Themen?" to "Reiter „News“",
    "Wie richte ich das Morgen-Briefing ein?" to "Morgen-Briefing",
    "Wie bekomme ich das Widget?" to "Widget",
    "Wie bediene ich den Video-Player?" to "Videos",
    "Wie scanne ich einen Artikel oder Brief?" to "Reiter „Scans“",
    "Wie stelle ich die Video-Auflösung ein?" to "Videos",
    "Wie ändere ich Farben und Verzierungen?" to "Aussehen & Sicherheit",
    "Was tun bei Anfragelimit?" to "Ausweich-Anbieter",
    "Wie blende ich Bezahlartikel aus?" to "Reiter „News“"
)

/** Gesamter Hilfetext – Grundlage für „KI fragen“. */
fun hilfeAlsText(): String = HILFE.joinToString("\n\n") { (t, z) -> "## $t\n" + z.joinToString("\n") { "- $it" } }

/** Text mit markierten Suchtreffern. */
private fun markiert(text: String, q: String, farbe: Color): AnnotatedString = buildAnnotatedString {
    if (q.length < 2) {
        append(text)
        return@buildAnnotatedString
    }
    var start = 0
    while (true) {
        val i = text.indexOf(q, start, ignoreCase = true)
        if (i < 0) break
        append(text.substring(start, i))
        withStyle(SpanStyle(background = farbe, fontWeight = FontWeight.Bold)) { append(text.substring(i, i + q.length)) }
        start = i + q.length
    }
    append(text.substring(start))
}

@Composable
fun HilfeScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val scope = rememberCoroutineScope()
    val fokus = LocalFocusManager.current
    var suche by remember { mutableStateOf("") }
    var nr by remember { mutableIntStateOf(0) }
    var anker by remember { mutableStateOf<LayoutCoordinates?>(null) }
    val orte = remember { mutableMapOf<String, LayoutCoordinates>() }
    var hervor by remember { mutableStateOf<String?>(null) }
    var kiAntwort by remember { mutableStateOf<String?>(null) }
    var kiFehler by remember { mutableStateOf<String?>(null) }
    var kiLaeuft by remember { mutableStateOf(false) }
    val sucheFeld = remember { FocusRequester() }

    val q = suche.trim()
    val treffer = remember(q) {
        if (q.length < 2) emptyList() else HILFE.flatMapIndexed { i, (titel, zeilen) ->
            (if (titel.contains(q, ignoreCase = true)) listOf("$i/-1") else emptyList()) +
                zeilen.mapIndexedNotNull { j, z -> if (z.contains(q, ignoreCase = true)) "$i/$j" else null }
        }
    }
    val aktuell = treffer.getOrNull(nr)

    fun springe(key: String) {
        val a = anker ?: return
        val o = orte[key] ?: return
        if (!a.isAttached || !o.isAttached) return
        val y = o.positionInRoot().y - a.positionInRoot().y
        scope.launch { scroll.animateScrollTo((y - 40f).toInt().coerceAtLeast(0)) }
    }

    LaunchedEffect(q) {
        nr = 0
        kiAntwort = null
        kiFehler = null
    }
    LaunchedEffect(q, nr) {
        delay(120)
        aktuell?.let { springe(it) }
    }

    fun kiFragen() {
        if (kiLaeuft || q.isEmpty()) return
        fokus.clearFocus()
        kiLaeuft = true
        kiFehler = null
        kiAntwort = null
        scope.launch {
            try {
                kiAntwort = Ai.hilfeFrage(q, hilfeAlsText()).text
            } catch (e: AiFehler) {
                kiFehler = "${e.code}: ${e.message}"
            } catch (e: Exception) {
                kiFehler = "E999: ${e.javaClass.simpleName}"
            } finally {
                kiLaeuft = false
            }
        }
    }

    // Pfeil nach oben, sobald man nach unten gescrollt hat
    val pfeil: @Composable () -> Unit = {
        if (scroll.value > 600) {
            FloatingActionButton(onClick = { scope.launch { scroll.animateScrollTo(0) } }) {
                Icon(Icons.Default.KeyboardArrowUp, contentDescription = "Nach oben zu den häufigen Fragen")
            }
        }
    }

    Seite("Hilfe", onBack, scroll, knopf = pfeil) {
        Box(Modifier.height(0.dp).onGloballyPositioned { anker = it })
        Text("So nutzt du AI Snip", style = MaterialTheme.typography.titleLarge)

        // ---- Suche ----
        OutlinedTextField(
            value = suche,
            onValueChange = {
                suche = it
                hervor = null
            },
            label = { Text("Hilfe durchsuchen …") },
            singleLine = true,
            leadingIcon = { Icon(Icons.Default.Search, contentDescription = null) },
            trailingIcon = {
                if (suche.isNotEmpty()) IconButton(onClick = { suche = "" }) { Icon(Icons.Default.Clear, contentDescription = "Suche löschen") }
            },
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
            keyboardActions = KeyboardActions(onSearch = {
                if (treffer.isEmpty()) kiFragen() else fokus.clearFocus()
            }),
            modifier = Modifier.fillMaxWidth().focusRequester(sucheFeld)
        )
        if (q.length >= 2) {
            if (treffer.isNotEmpty()) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(
                        "Treffer ${nr + 1} von ${treffer.size}",
                        style = MaterialTheme.typography.labelLarge,
                        modifier = Modifier.weight(1f)
                    )
                    IconButton(onClick = { nr = if (nr == 0) treffer.lastIndex else nr - 1 }) {
                        Icon(Icons.Default.KeyboardArrowUp, contentDescription = "Vorheriger Treffer")
                    }
                    IconButton(onClick = { nr = (nr + 1) % treffer.size }) {
                        Icon(Icons.Default.KeyboardArrowDown, contentDescription = "Nächster Treffer")
                    }
                }
            } else {
                Karte("Nichts gefunden") {
                    Text("Zu „$q“ steht nichts in der Hilfe. Die KI kann deine Frage anhand der Hilfe beantworten.")
                    Button(onClick = { kiFragen() }, enabled = !kiLaeuft) {
                        Text(if (kiLaeuft) warteText("KI denkt nach …") else "🤖 KI fragen")
                    }
                }
            }
        }
        if (q.isNotEmpty() && treffer.isNotEmpty() && kiAntwort == null) {
            OutlinedButton(onClick = { kiFragen() }, enabled = !kiLaeuft) {
                Text(if (kiLaeuft) warteText("KI denkt nach …") else "🤖 Lieber die KI fragen")
            }
        }
        kiFehler?.let { FehlerKarte(it) { kiFragen() } }
        kiAntwort?.let { antwort ->
            Karte("🤖 Antwort der KI") {
                Formatiert(antwort, id = "hilfe-ki")
                Text("Die Antwort stammt aus dem Hilfetext und kann Fehler enthalten.", style = MaterialTheme.typography.bodySmall)
            }
        }

        // ---- Schnellfragen ----
        if (q.isEmpty()) {
            Text("Häufige Fragen", style = MaterialTheme.typography.titleMedium)
            Umbruch(6.dp) {
                SCHNELLFRAGEN.forEach { (frage, abschnitt) ->
                    AssistChip(
                        onClick = {
                            val i = HILFE.indexOfFirst { it.first == abschnitt }
                            if (i >= 0) {
                                hervor = "$i/-1"
                                springe("$i/-1")
                            }
                        },
                        label = { Text(frage) }
                    )
                }
            }
        }

        androidx.compose.material3.OutlinedButton(onClick = { Einst.einrichtungFertig = false }) {
            Text("🧭 Einrichtung erneut starten")
        }

        // ---- Inhalt ----
        val gelb = Color(0x66FFC107)
        val primaer = MaterialTheme.colorScheme.primary
        HILFE.forEachIndexed { i, (titel, zeilen) ->
            val karte = "$i/-1"
            val rahmen = hervor == karte || aktuell == karte
            Box(
                Modifier
                    .onGloballyPositioned { orte[karte] = it }
                    .then(if (rahmen) Modifier.border(2.dp, primaer, RoundedCornerShape(14.dp)) else Modifier)
            ) {
                Karte(null) {
                    Text(markiert(titel, q, gelb), style = MaterialTheme.typography.titleMedium)
                    zeilen.forEachIndexed { j, z ->
                        val key = "$i/$j"
                        Text(
                            markiert(z, q, gelb),
                            style = MaterialTheme.typography.bodyMedium,
                            modifier = Modifier
                                .onGloballyPositioned { orte[key] = it }
                                .then(
                                    if (aktuell == key) Modifier
                                        .background(primaer.copy(alpha = 0.15f), RoundedCornerShape(6.dp))
                                        .padding(4.dp)
                                    else Modifier
                                )
                        )
                    }
                }
            }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiNews.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiNews.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class, androidx.compose.foundation.ExperimentalFoundationApi::class)

package com.mishkarockheart.aisnip

import android.Manifest
import android.os.Build
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.ScrollState
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.lazy.grid.LazyGridState
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.GridItemSpan
import androidx.compose.foundation.lazy.grid.LazyGridItemSpanScope
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.horizontalScroll
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import androidx.compose.ui.platform.LocalConfiguration
import android.widget.Toast
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
import android.content.res.Configuration
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.gestures.ScrollableDefaults
import androidx.compose.foundation.gestures.snapping.SnapLayoutInfoProvider
import androidx.compose.foundation.gestures.snapping.SnapPosition
import androidx.compose.foundation.gestures.snapping.rememberSnapFlingBehavior
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.unit.Dp
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.DisposableEffect
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material.icons.automirrored.filled.ExitToApp
import androidx.compose.material3.LocalContentColor
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.Refresh
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.draw.clip
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.material.icons.filled.Search
import androidx.compose.runtime.mutableStateMapOf

fun fehlerText(e: Exception): String =
    if (e is AiFehler) {
        DevLog.log(e.code, e.message ?: "")
        "${e.code}: ${e.message}"
    } else {
        DevLog.log("E999", "Unbekannter Fehler", e)
        "E999: Unbekannter Fehler (${e.javaClass.simpleName})"
    }

@Composable
fun FehlerKarte(text: String, nochmal: (() -> Unit)? = null) {
    Card(
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.errorContainer),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(12.dp)) {
            Text(text, color = MaterialTheme.colorScheme.onErrorContainer)
            if (nochmal != null) {
                TextButton(onClick = nochmal) { Text("↻ Erneut versuchen") }
                // Anfragelimit: direkt zu einem freien Anbieter wechseln
                LimitWechsel(text, nochmal)
            }
        }
    }
}

@Composable
fun Laedt(text: String) {
    Row(verticalAlignment = Alignment.CenterVertically) {
        CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
        Spacer(Modifier.width(10.dp))
        Text(warteText(text))
    }
}

/** Zeigt bei Anfragelimit den Countdown bis zum nächsten Versuch statt des normalen Textes. */
fun warteText(normal: String): String =
    if (Live.warteSek > 0) "⏳ Anfragelimit – neuer Versuch in ${Live.warteSek} s …" else normal

// ======================= News =======================

/** Zustand der News-Kopfleiste im Querformat (für die schmale Leiste rechts). */
object FeedLeiste {
    var versteckt by mutableStateOf(false)
    var neuLaden: (() -> Unit)? = null
}

/** Merkt sich den obersten Artikel, um neue Artikel zu zählen. */
object NewsMerker {
    var oben: String? = null
}

@Composable
fun istBreit(): Boolean = LocalConfiguration.current.screenWidthDp >= 600

/** Dialog: Seite ohne Feed über Google News folgen. */
@Composable
fun GoogleAusweg(adresse: String, name: String, fertig: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    AlertDialog(
        onDismissRequest = fertig,
        title = { Text("Kein eigener Feed") },
        text = {
            Text(
                "„$name“ bietet keinen eigenen News-Feed an. Stattdessen alle Artikel dieser Seite über Google News anzeigen? " +
                    "(Dann ohne Foto und mit „Öffnen & teilen“.)"
            )
        },
        confirmButton = {
            TextButton(onClick = {
                val n = Feeds.ueberGoogle(ctx, adresse, name)
                Toast.makeText(ctx, "„$n“ hinzugefügt", Toast.LENGTH_SHORT).show()
                scope.launch {
                    try {
                        Feeds.aktualisieren(ctx)
                    } catch (_: Exception) {
                    }
                }
                fertig()
            }) { Text("Über Google folgen") }
        },
        dismissButton = { TextButton(onClick = fertig) { Text("Abbrechen") } }
    )
}

@Composable
fun FeedKarte(
    a: FeedArtikel, fmt: SimpleDateFormat, zeigeArtikel: (String) -> Unit, favoriten: Set<String> = emptySet(),
    quer: Boolean = false, kartenHoehe: Dp = 0.dp
) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val db = Db.get(ctx)
    // Herz: 2 = gemerkt (rot), 1 = schon einmal gemerkt (gelb umrandet), 0 = noch nie
    val merkRev = Live.rev
    val merkStatus = remember(a.link, a.original, merkRev) {
        maxOf(db.merkStatus(a.link), db.merkStatus(a.original), db.merkStatus(GoogleAufloeser.original(a.link) ?: ""))
    }
    val gemerkt = merkStatus == 2
    var quellenOffen by remember(a.link) { mutableStateOf(false) }
    if (quellenOffen) QuellenVergleich(a, zeigeArtikel) { quellenOffen = false }
    // Google-Artikel: im Hintergrund zur echten Seite auflösen (Bild + Zusammenfassung in der App)
    val ziel = GoogleAufloeser.ziele[a.link]
    val echt = a.original.ifBlank { ziel?.original ?: "" }
    val bildUrl = if (a.bild.startsWith("http")) a.bild else ziel?.bild?.takeIf { it.isNotBlank() } ?: a.bild
    if (a.istGoogle && echt.isBlank()) {
        LaunchedEffect(a.link) { GoogleAufloeser.anstossen(ctx, a.link) }
    }
    val googleOffen = a.istGoogle && echt.isBlank()
    val schonAbo = remember(a.herkunftUrl, Live.rev) {
        a.herkunftUrl.isNotBlank() && Feeds.domain(a.herkunftUrl) in Feeds.abonniert(ctx)
    }
    val eil = Feeds.istEil(a)
    val fav = a.quelle in favoriten
    val oeffnen: () -> Unit = {
        db.gelesen(a.link)
        when {
            googleOffen -> {
                Toast.makeText(ctx, "Im Browser: ⋮ → Teilen → AI Snip", Toast.LENGTH_LONG).show()
                oeffneUrl(ctx, a.link)
            }
            a.istGoogle -> zeigeArtikel(echt)
            a.video -> {
                Video.auswahl(a.titel, if (a.bild.startsWith("http")) a.bild else "")
                zeigeArtikel("video:" + a.link)
            }
            else -> zeigeArtikel(a.link)
        }
    }
    // Kopfzeile mit Quelle, Zeit und kompakten Knöpfen (Merken, im Browser öffnen)
    val kopfzeile: @Composable () -> Unit = {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
            if (eil) Abzeichen("EIL", Color(0xFFD32F2F))
            if (a.video) Abzeichen("▶ Video", MaterialTheme.colorScheme.primary, MaterialTheme.colorScheme.onPrimary)
            if (a.interesse.isNotBlank()) Abzeichen(Regionen.symbol(a.interesse) + " " + a.interesse, MaterialTheme.colorScheme.tertiary, MaterialTheme.colorScheme.onTertiary)
            val thema = Themen.von(a)
            if (thema != Themen.SONST) Abzeichen(Themen.symbol(thema) + if (quer) "" else " $thema", MaterialTheme.colorScheme.secondaryContainer, MaterialTheme.colorScheme.onSecondaryContainer)
            QuellenLogo(a.logoLink)
            if (quer) {
                // Schmale Spalte: Quelle und Zeit in zwei Zeilen
                Column(Modifier.weight(1f)) {
                    Text(
                        (if (fav) "★ " else "") + a.anzeige + (if (a.istGoogle) " · via Google" else ""),
                        style = MaterialTheme.typography.labelMedium,
                        color = if (fav) Color(0xFFFFB300) else Color.Unspecified,
                        maxLines = 1, overflow = TextOverflow.Ellipsis
                    )
                    Text(fmt.format(Date(a.ts)), style = MaterialTheme.typography.labelSmall, maxLines = 1)
                }
            } else {
                Text(
                    (if (fav) "★ " else "") + a.anzeige + (if (a.istGoogle) " · via Google" else "") + " · ${fmt.format(Date(a.ts))}",
                    style = MaterialTheme.typography.labelSmall,
                    color = if (fav) Color(0xFFFFB300) else Color.Unspecified,
                    maxLines = 1, overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.weight(1f)
                )
            }
            IconButton(
                onClick = {
                    if (gemerkt) {
                        listOf(a.link, a.original, echt).filter { it.isNotBlank() }.distinct().forEach { db.entferneMerk(it) }
                        Toast.makeText(ctx, "Aus Gemerkt entfernt", Toast.LENGTH_SHORT).show()
                    } else {
                        db.merke(echt.ifBlank { a.link }, a.titel, a.anzeige, if (bildUrl.startsWith("http")) bildUrl else "")
                        Toast.makeText(ctx, "Gemerkt ✓", Toast.LENGTH_SHORT).show()
                    }
                },
                modifier = Modifier.size(36.dp)
            ) {
                Icon(
                    if (gemerkt) Icons.Default.Favorite else Icons.Default.FavoriteBorder,
                    contentDescription = when (merkStatus) {
                        2 -> "Gemerkt – antippen zum Entfernen"
                        1 -> "Schon einmal gemerkt – erneut merken"
                        else -> "Merken"
                    },
                    tint = when (merkStatus) {
                        2 -> Color(0xFFE53935)
                        1 -> Color(0xFFFFB300)
                        else -> LocalContentColor.current
                    },
                    modifier = Modifier.size(20.dp)
                )
            }
            if (!googleOffen) {
                IconButton(
                    onClick = {
                        db.gelesen(a.link)
                        oeffneUrl(ctx, echt.ifBlank { a.link })
                    },
                    modifier = Modifier.size(36.dp)
                ) {
                    Icon(Icons.AutoMirrored.Filled.ExitToApp, contentDescription = "Im Browser öffnen", modifier = Modifier.size(20.dp))
                }
            }
        }
    }
    // Abonnieren über die Warteschlange im Hintergrund – man kann weiterscrollen
    val abonnieren: @Composable () -> Unit = {
        if (a.weitere.isNotEmpty()) {
            OutlinedButton(
                onClick = { quellenOffen = true },
                contentPadding = PaddingValues(horizontal = 12.dp, vertical = 2.dp),
                modifier = Modifier.height(32.dp)
            ) { Text("📰 ${a.weitere.size + 1} Quellen · vergleichen", style = MaterialTheme.typography.labelLarge) }
        }
        if (a.istGoogle && a.herkunftUrl.isNotBlank() && !schonAbo) {
            val e = AboSchlange.stand(a.herkunftUrl)
            TextButton(
                onClick = {
                    AboSchlange.hinzu(ctx, a.herkunftUrl, a.anzeige)
                    // Beim ersten Mal kurz erklären, was der Knopf macht
                    if (!Einst.bildHolenErklaert) {
                        Einst.bildHolenErklaert = true
                        android.widget.Toast.makeText(ctx, "Ab jetzt kommen alle Artikel von ${a.anzeige} direkt – mit Bild und schneller.", android.widget.Toast.LENGTH_LONG).show()
                    }
                },
                enabled = e == null || e.stand == "fehler"
            ) { Text(AboSchlange.knopfText(e, a.anzeige)) }
        }
    }

    // Video-Karte: ▶ auf dem Bild und roter Balken, wie weit schon geschaut wurde
    val videoMarke: @Composable androidx.compose.foundation.layout.BoxScope.() -> Unit = {
        if (a.video) {
            Box(
                Modifier.align(Alignment.Center).size(56.dp).clip(androidx.compose.foundation.shape.CircleShape)
                    .background(Color.Black.copy(alpha = 0.55f)),
                contentAlignment = Alignment.Center
            ) { Text("▶", color = Color.White, style = MaterialTheme.typography.headlineSmall) }
            val fort = remember(a.link, Live.rev) { videoFortschritt(ctx, a.link) }
            if (fort != null) {
                Box(Modifier.align(Alignment.BottomStart).fillMaxWidth(fort).height(4.dp).background(Color(0xFFE53935)))
            }
        }
    }

    Card(
        modifier = Modifier
            .fillMaxWidth()
            .then(if (quer && kartenHoehe > 0.dp) Modifier.height(kartenHoehe) else Modifier)
            .alpha(if (a.gelesen) 0.65f else 1f)
    ) {
        if (quer) {
            // Querformat: Bild links (zwei Drittel), Text rechts (ein Drittel)
            Row(Modifier.fillMaxSize()) {
                Box(Modifier.weight(2f).fillMaxHeight()) {
                    ArtikelBild(
                        bildUrl, a.link, a.titel, a.anzeige, hoehe = Dp.Unspecified, nachladen = !a.istGoogle, onKlick = oeffnen,
                        modifier = Modifier.fillMaxSize(), ecken = 0.dp
                    )
                    videoMarke()
                }
                Column(
                    Modifier
                        .weight(1f)
                        .fillMaxHeight()
                        .verticalScroll(rememberScrollState())
                        .padding(12.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    kopfzeile()
                    Text(a.titel, style = titelStil(), modifier = Modifier.clickable { oeffnen() })
                    if (a.beschreibung.isNotBlank() && !a.istGoogle) {
                        Text(a.beschreibung, maxLines = 10, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.bodyMedium)
                    }
                    abonnieren()
                }
            }
        } else {
            Column {
                Box {
                    ArtikelBild(bildUrl, a.link, a.titel, a.anzeige, nachladen = !a.istGoogle, onKlick = oeffnen, ecken = 0.dp)
                    videoMarke()
                }
                Column(Modifier.padding(start = 12.dp, end = 6.dp, top = 6.dp, bottom = 12.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    kopfzeile()
                    Text(a.titel, style = titelStil(), modifier = Modifier.clickable { oeffnen() })
                    if (a.beschreibung.isNotBlank() && !a.istGoogle) {
                        Text(a.beschreibung, maxLines = 3, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.bodySmall)
                    }
                    abonnieren()
                }
            }
        }
    }
}

@Composable
fun NewsScreen(
    oeffne: (String) -> Unit,
    zeigeArtikel: (String) -> Unit,
    gridState: LazyGridState = rememberLazyGridState()
) {
    ParallaxMelden(gridState)
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val rev = Live.rev + Einst.rev
    val db = Db.get(ctx)
    val quellen = remember(rev) { db.quellen() }
    val wahl = Einst.feedWahl
    // Weggewischte Artikel: 5 Sekunden „Rückgängig“, dann ausgeblendet
    var weggewischt by remember { mutableStateOf(setOf<String>()) }
    val hinweis = remember { androidx.compose.material3.SnackbarHostState() }
    val artikelAlle = remember(rev, wahl) { Feeds.liste(ctx, wahl) }
    val artikelVorThema = artikelAlle.filter { it.link !in weggewischt }
    val themenWahl = Themen.wahl(wahl)
    val artikel = if (themenWahl.isEmpty()) artikelVorThema else artikelVorThema.filter { Themen.von(it) in themenWahl }
    var optionenOffen by remember { mutableStateOf(false) }
    val favoriten = remember(rev) { Feeds.favoriten(ctx) }
    var neueOben by remember { mutableIntStateOf(0) }
    LaunchedEffect(artikel) {
        val alt = NewsMerker.oben
        if (alt != null && gridState.firstVisibleItemIndex > 0) {
            val i = artikel.indexOfFirst { it.link == alt }
            if (i > 0) neueOben = i
        }
        NewsMerker.oben = artikel.firstOrNull()?.link
    }
    var laedt by remember { mutableStateOf(false) }
    var fasst by remember { mutableStateOf(false) }
    var ubInfo by remember { mutableStateOf<String?>(null) }
    var fehler by remember { mutableStateOf<String?>(null) }
    var nochmal by remember { mutableStateOf<(() -> Unit)?>(null) }
    val fmt = remember { SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY) }
    // Querformat: ein Artikel pro Bildschirm, sanft mittig einrastend
    val quer = LocalConfiguration.current.orientation == Configuration.ORIENTATION_LANDSCAPE
    val spalten = if (!quer && istBreit()) 2 else 1
    val rand = with(LocalDensity.current) { 1.toDp() }
    val einrasten = rememberSnapFlingBehavior(SnapLayoutInfoProvider(gridState, SnapPosition.Center))

    fun neuLaden() {
        scope.launch {
            laedt = true
            fehler = null
            try {
                Feeds.aktualisieren(ctx)
            } catch (e: Exception) {
                fehler = fehlerText(e)
                nochmal = null
            } finally {
                laedt = false
            }
        }
    }

    fun ueberblickStarten() {
        scope.launch {
            fasst = true
            fehler = null
            try {
                val auswahl = artikel.filter { !it.gelesen }.ifEmpty { artikel }
                val r = Ai.ueberblickFeed(ctx, auswahl)
                ubInfo = "${r.anzahl} Schlagzeilen · ca. ${"%.4f".format(r.kosten)} $" + r.herkunft
                Einst.ueberblickOffen = true
            } catch (e: Exception) {
                fehler = fehlerText(e)
                nochmal = { ueberblickStarten() }
            } finally {
                fasst = false
            }
        }
    }

    LaunchedEffect(Unit) {
        if (db.quellen().isNotEmpty() && System.currentTimeMillis() - Einst.letzteAktualisierung > 15 * 60_000L) neuLaden()
    }

    // Querformat: Kopfleiste verschwindet beim Scrollen und kommt erst ganz oben wieder
    val amAnfang by remember { derivedStateOf { gridState.firstVisibleItemIndex == 0 && gridState.firstVisibleItemScrollOffset == 0 } }
    // Titelleiste nur ganz oben – in Hoch- und Querformat
    val leisteWeg = !amAnfang
    LaunchedEffect(leisteWeg, quer) { FeedLeiste.versteckt = leisteWeg && quer }
    DisposableEffect(Unit) {
        FeedLeiste.neuLaden = { neuLaden() }
        onDispose {
            FeedLeiste.neuLaden = null
            FeedLeiste.versteckt = false
        }
    }

    fun ausblenden(a: FeedArtikel) {
        weggewischt = weggewischt + a.link
        scope.launch {
            hinweis.currentSnackbarData?.dismiss()
            val r = kotlinx.coroutines.withTimeoutOrNull(5_000) {
                hinweis.showSnackbar("Artikel ausgeblendet", actionLabel = "Rückgängig", duration = androidx.compose.material3.SnackbarDuration.Indefinite)
            }
            if (r == androidx.compose.material3.SnackbarResult.ActionPerformed) {
                weggewischt = weggewischt - a.link
            } else {
                db.feedAusblenden(a.link, true)
                Live.rev++
                weggewischt = weggewischt - a.link
            }
        }
    }

    TabGeruest(
        titel = if (wahl.isEmpty()) "News" else "📍 " + (Regionen.get(wahl)?.name ?: "News"),
        oeffneEinst = { oeffne("einstellungen") },
        leisteZeigen = !leisteWeg,
        hinweis = hinweis,
        aktionen = {
            // Enger zusammen: mehr Platz für lange Ortsnamen
            IconButton(onClick = { oeffne("suche") }, modifier = Modifier.size(40.dp)) { Icon(Icons.Default.Search, contentDescription = "Suchen") }
            IconButton(onClick = { oeffne("quellen") }, modifier = Modifier.size(40.dp)) { Icon(Icons.Default.Edit, contentDescription = "Quellen") }
            // Fortschritt direkt im ⟳-Knopf
            FeedFortschritt(kompakt = true, aktualisieren = { if (!laedt) neuLaden() })
        }
    ) { pad ->
        Box(Modifier.fillMaxSize()) {
        val ziehen = androidx.compose.material3.pulltorefresh.rememberPullToRefreshState()
        val leisteJetzt = LocalLeisteJetzt.current
        PullToRefreshBox(
            isRefreshing = laedt,
            onRefresh = { neuLaden() },
            modifier = Modifier.fillMaxSize().padding(top = pad.calculateTopPadding()),
            state = ziehen,
            // Kein Ladekreis – den Fortschritt zeigt die schmale Anzeige unter der Uhr
            indicator = {}
        ) {
            BoxWithConstraints(Modifier.fillMaxSize()) {
            val kartenHoehe = maxHeight - 16.dp
            LazyVerticalGrid(
                state = gridState,
                columns = GridCells.Fixed(spalten),
                modifier = Modifier.fillMaxSize(),
                flingBehavior = if (quer) einrasten else ScrollableDefaults.flingBehavior(),
                contentPadding = PaddingValues(start = rand, end = rand, top = 4.dp + LocalLeisteFrei.current, bottom = if (quer) 8.dp else untenFrei()),
                verticalArrangement = Arrangement.spacedBy(10.dp),
                horizontalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                val voll: LazyGridItemSpanScope.() -> GridItemSpan = { GridItemSpan(maxLineSpan) }
                // Feed-Auswahl: Alle | 📍 Regionen | ⚙ Optionen
                // Begrüßung je nach Tageszeit (nicht im Querformat – dort zählt der Platz)
                if (Einst.begruessung && !quer) item(span = voll, key = "gruss") { Begruessung() }
                item(span = voll, key = "feedwahl") {
                    FeedWahlLeiste(optionenOffen) { optionenOffen = !optionenOffen }
                }
                item(span = voll, key = "regionoptionen") {
                    Aufklappen(optionenOffen, abstand = 10.dp) {
                        RegionOptionen(
                            weitere = { oeffne("quellen") },
                            geaendert = { neuLaden() }
                        )
                    }
                }
                // Themen-Filter (je Tab eigene Auswahl)
                item(span = voll, key = "themen") { ThemenLeiste(artikelVorThema) }
                if (quellen.isEmpty() && wahl.isEmpty()) {
                    item(span = voll) {
                        Karte("Noch keine Quellen") {
                            Text("Füge Nachrichtenseiten wie Welt, Tagesschau oder Epoch Times hinzu. Ihre neuen Artikel erscheinen dann hier.")
                            Button(onClick = { oeffne("quellen") }) { Text("Quellen hinzufügen") }
                        }
                    }
                } else {
                    item(span = voll) {
                        Karte {
                            Chips(
                                listOf("alle" to "Alle", "neu" to "Ungelesen"),
                                if (Einst.nurUngelesen) "neu" else "alle"
                            ) { Einst.nurUngelesen = it == "neu" }
                            if (Einst.filterNur.isNotBlank() || Einst.filterOhne.isNotBlank()) {
                                Text("Filter aktiv (bearbeiten über ✏️)", style = MaterialTheme.typography.bodySmall)
                            }
                            val vorhanden = Ueberblick.text().isNotBlank()
                            if (vorhanden && !Einst.ueberblickOffen && !fasst) {
                                // Eingeklappter Überblick sitzt im Überblick-Knopf
                                Button(
                                    onClick = { Einst.ueberblickOffen = true },
                                    modifier = Modifier.fillMaxWidth()
                                ) {
                                    Text("📰 Überblick von " + SimpleDateFormat("HH:mm", Locale.GERMANY).format(Date(Ueberblick.zeit())) + " öffnen")
                                    Spacer(Modifier.width(6.dp))
                                    Icon(Icons.Default.KeyboardArrowDown, contentDescription = null)
                                }
                                TextButton(
                                    onClick = { ueberblickStarten() },
                                    enabled = artikel.isNotEmpty()
                                ) { Text("↻ Neuen Überblick erstellen") }
                            } else {
                                Button(
                                    onClick = { ueberblickStarten() },
                                    enabled = !fasst && artikel.isNotEmpty(),
                                    modifier = Modifier.fillMaxWidth()
                                ) { Text(if (fasst) warteText("Überblick wird erstellt …") else if (vorhanden) "↻ Neuen Überblick erstellen" else "Überblick über die Schlagzeilen") }
                            }
                            Text("Zum Aktualisieren nach unten ziehen.", style = MaterialTheme.typography.labelSmall)
                        }
                    }
                }

                val f = fehler
                if (f != null) item(span = voll) { FehlerKarte(f, nochmal) }

                val ubText = Ueberblick.text()
                if (ubText.isNotBlank() && Einst.ueberblickOffen) item(span = voll, key = "ueberblick") {
                    UeberblickKarte(
                        text = ubText,
                        offen = true,
                        info = ubInfo,
                        umschalten = { Einst.ueberblickOffen = false },
                        neu = { ueberblickStarten() },
                        entfernen = { Ueberblick.loeschen() },
                        zeigeArtikel = zeigeArtikel
                    )
                }

                if ((quellen.isNotEmpty() || wahl.isNotEmpty()) && artikel.isEmpty() && !laedt) item(span = voll) {
                    Karte {
                        Text(
                            if (wahl.isNotEmpty()) "Noch keine Meldungen für diese Region. Zum Aktualisieren nach unten ziehen – oder in den Optionen (⚙) Interessen anpassen."
                            else "Keine Artikel. Zum Aktualisieren nach unten ziehen oder die Filter prüfen."
                        )
                    }
                }

                items(artikel, key = { it.link }) { a ->
                    WischWeg(onWeg = { ausblenden(a) }, text = "Ausblenden", deckkraft = 0.3f, modifier = Modifier.animateItem()) {
                        FeedKarte(a, fmt, zeigeArtikel, favoriten, quer, kartenHoehe)
                    }
                }
            }
            }
            // Abo-Warteschlange
            AboLeiste(Modifier.align(Alignment.TopEnd).padding(top = 8.dp + leisteJetzt, end = 8.dp))
            // ↑ Sprungpfeil: erscheint beim Herunterscrollen, zeigt neue Artikel als Zahl
            androidx.compose.animation.AnimatedVisibility(
                visible = !amAnfang,
                enter = androidx.compose.animation.fadeIn() + androidx.compose.animation.scaleIn(),
                exit = androidx.compose.animation.fadeOut() + androidx.compose.animation.scaleOut(),
                modifier = Modifier.align(Alignment.BottomEnd)
                    .padding(end = 16.dp, bottom = if (quer) 12.dp else spielerPlatz(100.dp, 18.dp))
            ) {
                androidx.compose.material3.SmallFloatingActionButton(
                    onClick = {
                        neueOben = 0
                        scope.launch {
                            if (gridState.firstVisibleItemIndex > 30) gridState.scrollToItem(0) else gridState.animateScrollToItem(0)
                        }
                    },
                    containerColor = MaterialTheme.colorScheme.primary,
                    contentColor = MaterialTheme.colorScheme.onPrimary
                ) {
                    Text(if (neueOben > 0) "↑ $neueOben" else "↑", style = MaterialTheme.typography.titleMedium, modifier = Modifier.padding(horizontal = 6.dp))
                }
            }
        }
        // Live-Fortschritt: schmal, halbtransparent, direkt unter der Statusleiste
        FeedFortschritt(Modifier.align(Alignment.TopCenter).statusBarsPadding().padding(top = 2.dp), zeigen = leisteWeg)
        }
    }
}

/** Einklappbarer News-Überblick mit Fotos je Thema und Vorlesen. */
@Composable
fun UeberblickKarte(
    text: String,
    offen: Boolean,
    info: String?,
    umschalten: () -> Unit,
    neu: () -> Unit,
    entfernen: () -> Unit,
    zeigeArtikel: (String) -> Unit
) {
    val ctx = LocalContext.current
    val id = textId(text)
    val liest = Sprecher.textId == id
    val zeit = SimpleDateFormat("HH:mm", Locale.GERMANY).format(Date(Ueberblick.zeit()))
    val vorschau = remember(text) {
        val b = Md.bloecke(text)
        (b.firstOrNull { it.gruppe == "blick" && it.typ != "h" } ?: b.firstOrNull { it.typ != "h" })?.text?.text ?: ""
    }
    val artikel = remember(text) { Ueberblick.artikel() }
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier.fillMaxWidth().clickable { umschalten() }
            ) {
                Column(Modifier.weight(1f)) {
                    Text("📰 News-Überblick", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    Text("$zeit · " + Md.lesezeit(text), style = MaterialTheme.typography.labelSmall)
                }
                VorleseKnopf(text, "News-Überblick", id = id)
                Box(
                    Modifier
                        .size(44.dp)
                        .clip(CircleShape)
                        .background(MaterialTheme.colorScheme.primaryContainer)
                        .clickable { umschalten() },
                    contentAlignment = Alignment.Center
                ) {
                    KlappPfeil(offen, MaterialTheme.colorScheme.onPrimaryContainer, 32.dp)
                }
            }
            Aufklappen(!offen) {
                Text(vorschau, maxLines = 2, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.bodyMedium)
            }
            Aufklappen(offen) {
                Formatiert(text, id = id) { verweise ->
                    val e = verweise.mapNotNull { artikel.getOrNull(it - 1) }
                        .let { l -> l.firstOrNull { it.bild.isNotBlank() } ?: l.firstOrNull { !it.google } }
                    if (e != null) {
                        Column(
                            Modifier.clickable { if (e.google) oeffneUrl(ctx, e.link) else zeigeArtikel(e.link) },
                            verticalArrangement = Arrangement.spacedBy(4.dp)
                        ) {
                            ArtikelBild(e.bild, e.link, e.titel, e.quelle, hoehe = 150.dp, nachladen = !e.google)
                            Text("${e.quelle}: ${e.titel}", style = MaterialTheme.typography.labelSmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
                        }
                    }
                }
                if (info != null) Text(info, style = MaterialTheme.typography.bodySmall)
                TextAktionen(text, "News-Überblick", id = id)
                Umbruch {
                    TextButton(onClick = neu) { Text("↻ Neu erstellen") }
                    TextButton(onClick = umschalten) { Text("Einklappen ▴") }
                    TextButton(onClick = entfernen) { Text("Entfernen") }
                }
            }
        }
    }
}

// ======================= Quellen & Filter =======================

@Composable
fun QuellenScreen(onBack: () -> Unit, scroll: ScrollState = rememberScrollState()) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val rev = Live.rev + Einst.rev
    val db = Db.get(ctx)
    val quellen = remember(rev) { db.quellen() }
    var eingabe by remember { mutableStateOf("") }
    var suche by remember { mutableStateOf("") }
    var laedt by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }
    var ausweg by remember { mutableStateOf<Pair<String, String>?>(null) }
    val erlaubnis = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { ok ->
        if (!ok) meldung = "Ohne Erlaubnis für Benachrichtigungen kann der Alarm nichts anzeigen."
    }

    fun hinzu(adresse: String, name: String? = null) {
        scope.launch {
            laedt = true
            meldung = null
            try {
                val n = Feeds.hinzufuegen(ctx, adresse, name)
                meldung = "„$n“ hinzugefügt"
                eingabe = ""
                suche = ""
                Feeds.aktualisieren(ctx)
            } catch (e: Exception) {
                if (e is AiFehler && e.code == "E462") {
                    meldung = null
                    ausweg = adresse to (name ?: ArtikelLeser.host(if (adresse.startsWith("http")) adresse else "https://$adresse"))
                } else {
                    meldung = fehlerText(e)
                }
            } finally {
                laedt = false
            }
        }
    }

    val aw = ausweg
    if (aw != null) GoogleAusweg(if (aw.first.startsWith("http")) aw.first else "https://" + aw.first, aw.second) { ausweg = null }

    Seite("News-Quellen & Filter", onBack, scroll) {
        Karte("Quelle hinzufügen") {
            Text("Adresse der Seite eingeben, z. B. epochtimes.de – der Feed wird automatisch gesucht.", style = MaterialTheme.typography.bodySmall)
            androidx.compose.material3.OutlinedTextField(
                value = eingabe, onValueChange = { eingabe = it },
                label = { Text("Webseite oder Feed-Link") }, singleLine = true, modifier = Modifier.fillMaxWidth()
            )
            Button(onClick = { hinzu(eingabe) }, enabled = !laedt && eingabe.isNotBlank()) { Text("Hinzufügen") }
            if (laedt) Laedt("Feed wird gesucht …")
            val m = meldung
            if (m != null) Text(m, style = MaterialTheme.typography.bodySmall)
        }

        Karte("Vorschläge") {
            val vorhanden = quellen.map { it.name }
            val offen = Feeds.VORSCHLAEGE.filter { it.first !in vorhanden }
            if (offen.isEmpty()) Text("Alle Vorschläge sind bereits hinzugefügt.")
            offen.chunked(3).forEach { reihe ->
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    reihe.forEach { (name, adr) ->
                        OutlinedButton(onClick = { hinzu(adr, name) }, enabled = !laedt) { Text(name) }
                    }
                }
            }
        }

        Karte("Google News zu einem Thema") {
            androidx.compose.material3.OutlinedTextField(
                value = suche, onValueChange = { suche = it },
                label = { Text("Suchwort, z. B. Energiepreise") }, singleLine = true, modifier = Modifier.fillMaxWidth()
            )
            Button(onClick = { hinzu(Feeds.googleSuche(suche), "Google: ${suche.trim()}") }, enabled = !laedt && suche.isNotBlank()) {
                Text("Thema hinzufügen")
            }
            Text(
                "Hinweis: Google-News-Artikel lassen sich nicht direkt zusammenfassen – „Öffnen“ und dann teilen.",
                style = MaterialTheme.typography.bodySmall
            )
        }

        if (quellen.isNotEmpty()) {
            Karte("Meine Quellen") {
                Text("★ = Favorit: neue Artikel erscheinen im Feed zuerst.", style = MaterialTheme.typography.bodySmall)
                quellen.forEachIndexed { i, q ->
                    if (i > 0) HorizontalDivider()
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        IconButton(onClick = { db.quelleFav(q.url, !q.fav) }) {
                            Text(if (q.fav) "★" else "☆", fontSize = 22.sp, color = if (q.fav) Color(0xFFFFB300) else MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Text(q.name, modifier = Modifier.weight(1f))
                        Switch(checked = q.aktiv, onCheckedChange = { db.quelleAktiv(q.url, it) })
                        IconButton(onClick = { db.quelleLoeschen(q) }) { Icon(Icons.Default.Delete, contentDescription = "Löschen") }
                    }
                }
            }
        }

        Karte("Vielschreiber begrenzen") {
            Text(
                "Höchstens so viele Artikel pro Quelle und Tag im Feed. Es bleiben immer die neuesten; Eilmeldungen werden nie ausgeblendet.",
                style = MaterialTheme.typography.bodySmall
            )
            Chips(
                listOf("5" to "5", "10" to "10", "15" to "15", "25" to "25", "0" to "Unbegrenzt"),
                Einst.vielschreiber.toString()
            ) { Einst.vielschreiber = it.toInt() }
        }

        Karte("Filter") {
            Text("Mehrere Wörter mit Komma trennen.", style = MaterialTheme.typography.bodySmall)
            Feld("Nur Artikel mit diesen Wörtern", Einst.filterNur) { Einst.filterNur = it }
            Feld("Artikel mit diesen Wörtern ausblenden", Einst.filterOhne) { Einst.filterOhne = it }
        }

        Karte("Seiten ohne eigenen Feed") {
            Text(
                "Was soll beim Abonnieren passieren, wenn eine Seite keinen eigenen News-Feed hat?",
                style = MaterialTheme.typography.bodySmall
            )
            Chips(
                listOf("google" to "Immer über Google folgen", "skip" to "Immer überspringen", "sammeln" to "Sammeln und am Ende fragen"),
                Einst.ohneFeed
            ) { Einst.ohneFeed = it }
            Schalter("Ersatzbilder nur im WLAN", Einst.googleNurWlan) { Einst.googleNurWlan = it }
            Text(
                "Google-News-Artikel werden im Hintergrund zur echten Seite aufgelöst. Sperrt eine Seite den Bildabruf (z. B. BILD), holt ein unsichtbarer Browser das Vorschaubild. Mit dem Schalter passiert beides nur im WLAN.",
                style = MaterialTheme.typography.bodySmall
            )
        }
        Karte("Eilmeldungen") {
            Text("Eilmeldungen stehen im Feed immer ganz oben (rot markiert, bis zu 6 Stunden).", style = MaterialTheme.typography.bodySmall)
            Schalter("Bei Eilmeldungen benachrichtigen", Einst.eilAlarm) { an ->
                Einst.eilAlarm = an
                if (an && Build.VERSION.SDK_INT >= 33) erlaubnis.launch(Manifest.permission.POST_NOTIFICATIONS)
                Alarm.planen(ctx)
            }
        }

        Karte("Stichwort-Alarm") {
            Schalter("Benachrichtigen bei neuen Treffern", Einst.alarmAn) { an ->
                Einst.alarmAn = an
                if (an && Build.VERSION.SDK_INT >= 33) erlaubnis.launch(Manifest.permission.POST_NOTIFICATIONS)
                Alarm.planen(ctx)
            }
            Feld("Alarm-Stichwörter, z. B. Rente, Heizung", Einst.alarmWoerter) { Einst.alarmWoerter = it }
            Text("AI Snip prüft etwa stündlich im Hintergrund. Das kostet keine KI-Gebühren.", style = MaterialTheme.typography.bodySmall)
        }
    }
}

// ======================= Gemerkt =======================

@Composable
fun GemerktScreen(
    oeffne: (String) -> Unit,
    zeigeArtikel: (String) -> Unit,
    listState: LazyListState = rememberLazyListState()
) {
    ParallaxMelden(listState)
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val rev = Live.rev + Einst.rev
    val db = Db.get(ctx)
    val liste = remember(rev) { db.merkliste() }
    val pakete = remember(rev) { db.pakete() }
    val offenePakete = remember { mutableStateMapOf<Long, Boolean>() }

    TabGeruest(
        titel = "Gemerkt", oeffneEinst = { oeffne("einstellungen") }, leisteZeigen = ganzOben(listState),
        aktionen = { IconButton(onClick = { oeffne("suche") }) { Icon(Icons.Default.Search, contentDescription = "Suchen") } }
    ) { pad ->
        LazyColumn(
            state = listState,
            modifier = Modifier.fillMaxSize().padding(top = pad.calculateTopPadding()),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp + LocalLeisteFrei.current, bottom = untenFrei()),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            item(key = "paketkopf") { PaketKopf(liste.size, pakete) { db.merklisteLeeren() } }
            val f = PaketBau.fehler
            if (f != null) item(key = "paketfehler") { FehlerKarte(f) { PaketBau.erstellen(ctx) } }
            if (liste.isEmpty() && pakete.isEmpty()) item(key = "leer") {
                LeerHinweis("Noch nichts gemerkt", "Tippe bei einem Artikel auf ♡ – er wartet dann hier auf dich, auch offline.")
            }
            if (liste.isNotEmpty() && pakete.isNotEmpty()) item(key = "kopf_lose") {
                Text("Ungelesen (${liste.size})", style = MaterialTheme.typography.titleMedium, modifier = Modifier.padding(top = 4.dp))
            }
            items(liste, key = { it.url }) { m ->
                Box(Modifier.animateItem()) {
                    Karte {
                        ArtikelBild(m.bild, m.url, m.titel, m.quelle, hoehe = 150.dp, nachladen = false)
                        Text(m.titel, style = titelStil())
                        Text(m.quelle + if (m.offline) " · 📴 offline lesbar" else "", style = MaterialTheme.typography.bodySmall)
                        Row {
                            TextButton(onClick = { zeigeArtikel(m.url) }) { Text("Zusammenfassen") }
                            TextButton(onClick = { oeffneUrl(ctx, m.url) }) { Text("Öffnen") }
                            TextButton(onClick = { db.entferneMerk(m.url) }) { Text("Entfernen") }
                        }
                    }
                }
            }
            if (pakete.isNotEmpty()) item(key = "kopf_pakete") {
                Text("Gelesen · ${pakete.size} Paket" + (if (pakete.size == 1) "" else "e"), style = MaterialTheme.typography.titleMedium, modifier = Modifier.padding(top = 4.dp))
            }
            pakete.forEachIndexed { i, p ->
                item(key = "paket_${p.id}") {
                    WischWeg(onWeg = { db.paketLoeschen(p.id) }, text = "Paket löschen", modifier = Modifier.animateItem()) {
                        PaketKarte(
                            p, pakete.size - i, offenePakete[p.id] == true,
                            umschalten = { offenePakete[p.id] = offenePakete[p.id] != true },
                            zeigeArtikel = zeigeArtikel
                        )
                    }
                }
            }
        }
    }
}
// ======================= Verlauf =======================

@Composable
fun VerlaufScreen(oeffne: (String) -> Unit, listState: LazyListState = rememberLazyListState()) {
    ParallaxMelden(listState)
    val ctx = LocalContext.current
    val rev = Live.rev
    val db = Db.get(ctx)
    val liste = remember(rev) { db.verlauf() }
    var offen by remember { mutableStateOf<VerlaufEintrag?>(null) }
    var karte by remember { mutableStateOf<VerlaufEintrag?>(null) }
    var leeren by remember { mutableStateOf(false) }
    val fmt = remember { SimpleDateFormat("dd.MM.yyyy HH:mm", Locale.GERMANY) }

    TabGeruest(
        titel = "Verlauf",
        leisteZeigen = ganzOben(listState),
        oeffneEinst = { oeffne("einstellungen") },
        aktionen = {
            IconButton(onClick = { oeffne("suche") }) { Icon(Icons.Default.Search, contentDescription = "Suchen") }
            if (liste.isNotEmpty()) {
                IconButton(onClick = { leeren = true }) { Icon(Icons.Default.Delete, contentDescription = "Verlauf leeren") }
            }
        }
    ) { pad ->
        LazyColumn(
            state = listState,
            modifier = Modifier.fillMaxSize().padding(top = pad.calculateTopPadding()),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp + LocalLeisteFrei.current, bottom = untenFrei()),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            if (liste.isEmpty()) item {
                Karte { Text("Hier erscheinen deine letzten 50 Artikel-Zusammenfassungen und Überblicke.") }
            }
            items(liste, key = { it.id }) { v ->
                Card(modifier = Modifier.fillMaxWidth().clickable { offen = v }) {
                    Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Column(Modifier.weight(1f)) {
                                Text("${v.quelle} · ${fmt.format(Date(v.ts))}", style = MaterialTheme.typography.labelSmall)
                                Text(v.titel, style = titelStil())
                            }
                            VorleseKnopf(v.text, v.titel)
                        }
                        Text(v.text, maxLines = 3, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.bodySmall)
                    }
                }
            }
        }
    }

    val o = offen
    if (o != null) {
        AlertDialog(
            onDismissRequest = { offen = null },
            title = { Text(o.titel) },
            text = {
                Column(Modifier.verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Formatiert(o.text)
                    TextAktionen(o.text, o.titel)
                    OutlinedButton(onClick = {
                        karte = o
                        offen = null
                    }) { Text("Als Karte teilen") }
                    if (o.url.isNotEmpty()) {
                        TextButton(onClick = { oeffneUrl(ctx, o.url) }) { Text("Original öffnen") }
                    }
                }
            },
            confirmButton = {
                TextButton(onClick = { offen = null }) { Text("Schließen") }
            },
            dismissButton = {
                TextButton(onClick = {
                    db.verlaufLoeschen(o.id)
                    offen = null
                }) { Text("Löschen") }
            }
        )
    }

    val k = karte
    if (k != null) KartenDialog(k.titel, k.quelle, k.url, "", k.text) { karte = null }

    if (leeren) {
        AlertDialog(
            onDismissRequest = { leeren = false },
            title = { Text("Verlauf leeren?") },
            text = { Text("Alle gespeicherten Zusammenfassungen werden gelöscht.") },
            confirmButton = {
                TextButton(onClick = {
                    db.verlaufLeeren()
                    leeren = false
                }) { Text("Leeren") }
            },
            dismissButton = { TextButton(onClick = { leeren = false }) { Text("Abbrechen") } }
        )
    }
}

/** Gleiche Meldung aus mehreren Quellen: Liste der Berichte und KI-Vergleich. */
@Composable
fun QuellenVergleich(a: FeedArtikel, zeigeArtikel: (String) -> Unit, schliessen: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val alle = listOf(a) + a.weitere
    var ergebnis by remember { mutableStateOf<String?>(null) }
    var laeuft by remember { mutableStateOf(false) }
    var fehler by remember { mutableStateOf<String?>(null) }
    fun adresse(x: FeedArtikel): String = if (x.istGoogle) (x.original.ifBlank { GoogleAufloeser.original(x.link) ?: "" }) else x.link
    AlertDialog(
        onDismissRequest = schliessen,
        title = { Text("📰 ${alle.size} Quellen") },
        text = {
            Column(Modifier.weichGroesse().verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                alle.forEach { x ->
                    Column(Modifier.fillMaxWidth().clickable {
                        val u = adresse(x)
                        schliessen()
                        if (u.isNotBlank()) zeigeArtikel(u) else oeffneUrl(ctx, x.link)
                    }) {
                        Text(x.anzeige, style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
                        Text(x.titel, style = MaterialTheme.typography.bodyMedium, maxLines = 3, overflow = TextOverflow.Ellipsis)
                    }
                }
                HorizontalDivider()
                val e = ergebnis
                when {
                    e != null -> Formatiert(e)
                    laeuft -> Text(warteText("Berichte werden geladen und verglichen …"))
                    fehler != null -> Text(fehler ?: "", color = MaterialTheme.colorScheme.error)
                }
            }
        },
        confirmButton = {
            if (ergebnis == null) {
                Button(enabled = !laeuft, onClick = {
                    scope.launch {
                        laeuft = true
                        fehler = null
                        try {
                            val texte = alle.mapNotNull { x ->
                                val u = adresse(x)
                                val t = if (u.isBlank()) null else try {
                                    ArtikelLeser.lade(u).text
                                } catch (_: Exception) {
                                    null
                                }
                                x.anzeige to (t ?: (x.titel + "\n" + x.beschreibung))
                            }
                            val r = Ai.vergleichen(texte)
                            ergebnis = r.text
                            Db.get(ctx).verlaufSpeichere(sha("vg|" + a.link), a.link, "Vergleich: " + a.titel, "${alle.size} Quellen", r.text)
                        } catch (ex: Exception) {
                            fehler = fehlerText(ex)
                        } finally {
                            laeuft = false
                        }
                    }
                }) { Text("Berichte vergleichen") }
            }
        },
        dismissButton = { TextButton(onClick = schliessen) { Text("Schließen") } }
    )
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiRegion.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiRegion.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.Manifest
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.IntrinsicSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.ui.draw.alpha
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.material.icons.filled.Refresh

/** Feed-Auswahl oben: Alle | 📍 Region … und rechts ⚙ für die Optionen. */
@Composable
fun FeedWahlLeiste(optionenOffen: Boolean, umschalten: () -> Unit) {
    val regionen = Regionen.alle()
    val wahl = Einst.feedWahl
    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth().padding(start = 8.dp)) {
        Row(
            Modifier.weight(1f).horizontalScroll(rememberScrollState()),
            horizontalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            FilterChip(selected = wahl.isEmpty(), onClick = { Einst.feedWahl = "" }, label = { Text("Alle") })
            regionen.forEach { r ->
                FilterChip(selected = wahl == r.id, onClick = { Einst.feedWahl = r.id }, label = { Text("📍 " + r.name) })
            }
            if (regionen.isEmpty()) {
                FilterChip(selected = false, onClick = umschalten, label = { Text("📍 + Region") })
            }
        }
        IconButton(onClick = umschalten) {
            Icon(
                if (optionenOffen) Icons.Default.KeyboardArrowUp else Icons.Default.Settings,
                contentDescription = if (optionenOffen) "Optionen schließen" else "Regional-Feed einrichten"
            )
        }
    }
}

/** Optionen des Regional-Feeds: Regionen anlegen (Standort oder Eingabe), Interessen, sortieren, löschen. */
@Composable
fun RegionOptionen(weitere: () -> Unit, geaendert: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var eingabe by remember { mutableStateOf("") }
    var sucht by remember { mutableStateOf(false) }
    var neuesInteresse by remember { mutableStateOf("") }
    var loeschFrage by remember { mutableStateOf<Region?>(null) }
    val regionen = Regionen.alle()
    val aktiv = Regionen.get(Einst.feedWahl)

    fun anlegen(name: String) {
        if (name.isBlank()) return
        val r = Regionen.hinzufuegen(name)
        Einst.feedWahl = r.id
        eingabe = ""
        geaendert()
    }

    fun standort() {
        scope.launch {
            sucht = true
            val ort = Regionen.ortVomStandort(ctx)
            sucht = false
            if (ort != null) anlegen(ort)
            else Toast.makeText(ctx, "Standort nicht ermittelbar – bitte den Ort eintippen", Toast.LENGTH_LONG).show()
        }
    }

    val erlaubnis = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { ok ->
        if (ok) standort() else Toast.makeText(ctx, "Ohne Standort-Erlaubnis bitte den Ort eintippen", Toast.LENGTH_LONG).show()
    }

    Karte("📍 Regional-Feed") {
        Text(
            "Lege Regionen an – per Standort oder als Stadt, Bundesland oder Staat. Jede Region bekommt oben einen eigenen Feed.",
            style = MaterialTheme.typography.bodySmall
        )
        OutlinedButton(
            onClick = { if (Regionen.hatStandortRecht(ctx)) standort() else erlaubnis.launch(Manifest.permission.ACCESS_COARSE_LOCATION) },
            enabled = !sucht
        ) { Text(if (sucht) "Standort wird ermittelt …" else "📍 Mein Standort") }
        Row(verticalAlignment = Alignment.CenterVertically) {
            OutlinedTextField(
                value = eingabe, onValueChange = { eingabe = it },
                label = { Text("Stadt, Bundesland oder Staat") },
                singleLine = true, modifier = Modifier.weight(1f)
            )
            TextButton(onClick = { anlegen(eingabe) }, enabled = eingabe.isNotBlank()) { Text("Hinzufügen") }
        }

        if (regionen.isNotEmpty()) {
            HorizontalDivider()
            Text("Deine Regionen", style = MaterialTheme.typography.labelLarge)
            regionen.forEachIndexed { i, r ->
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(
                        (if (r.id == Einst.feedWahl) "● " else "") + r.name,
                        modifier = Modifier.weight(1f).clickable { Einst.feedWahl = r.id }
                    )
                    IconButton(onClick = { Regionen.verschieben(r.id, -1) }, enabled = i > 0) {
                        Icon(Icons.Default.KeyboardArrowUp, contentDescription = "Nach oben")
                    }
                    IconButton(onClick = { Regionen.verschieben(r.id, 1) }, enabled = i < regionen.lastIndex) {
                        Icon(Icons.Default.KeyboardArrowDown, contentDescription = "Nach unten")
                    }
                    IconButton(onClick = { loeschFrage = r }) { Icon(Icons.Default.Delete, contentDescription = "Region löschen") }
                }
            }
        }

        // Interessen der gewählten Region (gelten nur im Regional-Feed)
        if (aktiv != null) {
            HorizontalDivider()
            var name by remember(aktiv.id) { mutableStateOf(aktiv.name) }
            Row(verticalAlignment = Alignment.CenterVertically) {
                OutlinedTextField(
                    value = name, onValueChange = { name = it },
                    label = { Text("Name der Region") }, singleLine = true, modifier = Modifier.weight(1f)
                )
                TextButton(
                    onClick = {
                        Regionen.aendern(aktiv.copy(name = name.trim()))
                        geaendert()
                    },
                    enabled = name.isNotBlank() && name.trim() != aktiv.name
                ) { Text("Umbenennen") }
            }
            Text("Interessen für „${aktiv.name}“", style = MaterialTheme.typography.labelLarge)
            Text("Nur für diesen Regional-Feed: AI Snip sucht gezielt danach und markiert passende Artikel.", style = MaterialTheme.typography.bodySmall)
            Umbruch(6.dp) {
                (Regionen.VORSCHLAEGE + aktiv.interessen).distinct().forEach { w ->
                    val an = w in aktiv.interessen
                    FilterChip(
                        selected = an,
                        onClick = {
                            Regionen.aendern(aktiv.copy(interessen = if (an) aktiv.interessen - w else aktiv.interessen + w))
                            geaendert()
                        },
                        label = { Text(Regionen.symbol(w) + " " + w) }
                    )
                }
            }
            Row(verticalAlignment = Alignment.CenterVertically) {
                OutlinedTextField(
                    value = neuesInteresse, onValueChange = { neuesInteresse = it },
                    label = { Text("Eigenes Interesse, z. B. Fastnacht") }, singleLine = true, modifier = Modifier.weight(1f)
                )
                TextButton(
                    onClick = {
                        val w = neuesInteresse.trim()
                        if (w.isNotEmpty() && w !in aktiv.interessen) {
                            Regionen.aendern(aktiv.copy(interessen = aktiv.interessen + w))
                            geaendert()
                        }
                        neuesInteresse = ""
                    },
                    enabled = neuesInteresse.isNotBlank()
                ) { Text("Dazu") }
            }
            Schalter("Nur meine Interessen zeigen", aktiv.nurInteressen) {
                Regionen.aendern(aktiv.copy(nurInteressen = it))
                geaendert()
            }
        }

        HorizontalDivider()
        TextButton(onClick = weitere) { Text("Weitere Feed-Einstellungen →") }
    }
    ThemenOptionen()

    val lf = loeschFrage
    if (lf != null) {
        AlertDialog(
            onDismissRequest = { loeschFrage = null },
            title = { Text("„${lf.name}“ löschen?") },
            text = { Text("Die Region und ihre Meldungen werden entfernt.") },
            confirmButton = {
                Button(onClick = {
                    Regionen.loeschen(ctx, lf.id)
                    loeschFrage = null
                    Live.rev++
                }) { Text("Löschen") }
            },
            dismissButton = { TextButton(onClick = { loeschFrage = null }) { Text("Abbrechen") } }
        )
    }
}

/** „⟳ 4/34 Quellen“ während des Aktualisierens, danach kurz das Ergebnis. */
@Composable
fun FeedFortschritt(
    modifier: Modifier = Modifier,
    /** In der Titelleiste: kleiner Ring mit „25/26“ an Stelle des ⟳-Knopfs. */
    kompakt: Boolean = false,
    /** Schwebende Anzeige nur, wenn die Titelleiste weggescrollt ist. */
    zeigen: Boolean = true,
    aktualisieren: () -> Unit = {}
) {
    var ergebnisZeigen by remember { mutableStateOf(false) }
    var liste by remember { mutableStateOf(false) }
    val ende = FeedStand.ende
    LaunchedEffect(ende) {
        if (ende == 0L) return@LaunchedEffect
        ergebnisZeigen = true
        delay(if (FeedStand.fehler.isEmpty()) 3_000 else 6_000)
        ergebnisZeigen = false
    }
    if (kompakt) {
        when {
            FeedStand.laeuft -> Row(
                verticalAlignment = Alignment.CenterVertically,
                modifier = modifier.padding(horizontal = 6.dp)
            ) {
                val anteil = if (FeedStand.gesamt > 0) FeedStand.fertig.toFloat() / FeedStand.gesamt else 0f
                androidx.compose.material3.CircularProgressIndicator(
                    progress = { anteil }, modifier = Modifier.size(20.dp), strokeWidth = 2.5.dp
                )
                Text(" ${FeedStand.fertig}/${FeedStand.gesamt}", style = MaterialTheme.typography.labelMedium)
            }
            ergebnisZeigen -> TextButton(
                onClick = { if (FeedStand.fehler.isNotEmpty()) liste = true else aktualisieren() },
                modifier = modifier,
                contentPadding = PaddingValues(horizontal = 6.dp)
            ) {
                Text(
                    "✓ ${FeedStand.neu}" + if (FeedStand.fehler.isNotEmpty()) " · ${FeedStand.fehler.size}⚠" else "",
                    style = MaterialTheme.typography.labelMedium
                )
            }
            else -> IconButton(onClick = aktualisieren, modifier = modifier.size(40.dp)) {
                Icon(Icons.Default.Refresh, contentDescription = "Aktualisieren")
            }
        }
    } else AnimatedVisibility(zeigen && (FeedStand.laeuft || ergebnisZeigen), modifier = modifier, enter = fadeIn(), exit = fadeOut()) {
        Surface(
            color = MaterialTheme.colorScheme.secondaryContainer.copy(alpha = 0.75f),
            contentColor = MaterialTheme.colorScheme.onSecondaryContainer,
            shape = RoundedCornerShape(12.dp)
        ) {
            Column(Modifier.width(IntrinsicSize.Max).padding(horizontal = 10.dp, vertical = 4.dp)) {
                if (FeedStand.laeuft) {
                    Text("⟳ ${FeedStand.fertig}/${FeedStand.gesamt}", style = MaterialTheme.typography.labelMedium)
                    val anteil = if (FeedStand.gesamt > 0) FeedStand.fertig.toFloat() / FeedStand.gesamt else 0f
                    Box(
                        Modifier.fillMaxWidth().padding(top = 2.dp).height(3.dp)
                            .background(MaterialTheme.colorScheme.onSecondaryContainer.copy(alpha = 0.2f), RoundedCornerShape(2.dp))
                    ) {
                        Box(Modifier.fillMaxWidth(anteil).fillMaxHeight().background(MaterialTheme.colorScheme.primary, RoundedCornerShape(2.dp)))
                    }
                } else {
                    Text("✓ ${FeedStand.neu} neu", style = MaterialTheme.typography.labelMedium)
                    if (FeedStand.fehler.isNotEmpty()) {
                        Text(
                            "${FeedStand.fehler.size} Fehler ›",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.error,
                            modifier = Modifier.clickable { liste = true }
                        )
                    }
                }
            }
        }
    }
    if (liste) {
        AlertDialog(
            onDismissRequest = { liste = false },
            title = { Text("Nicht erreichbar") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
                    FeedStand.fehler.forEach { Text("• $it") }
                    Text("Meist liegt es an der Seite selbst. Beim nächsten Aktualisieren wird es erneut versucht.", style = MaterialTheme.typography.bodySmall)
                }
            },
            confirmButton = { TextButton(onClick = { liste = false }) { Text("OK") } }
        )
    }
}

/** Einrichtungs-Assistent: Region per Standort oder Eingabe, dazu Interessen antippen. Überspringbar. */
@Composable
fun RegionAssistent() {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var eingabe by remember { mutableStateOf("") }
    var sucht by remember { mutableStateOf(false) }
    val region = Regionen.alle().firstOrNull()

    fun anlegen(name: String) {
        if (name.isBlank()) return
        Einst.feedWahl = ""
        Regionen.hinzufuegen(name)
        eingabe = ""
    }

    fun standort() {
        scope.launch {
            sucht = true
            val ort = Regionen.ortVomStandort(ctx)
            sucht = false
            if (ort != null) anlegen(ort)
            else Toast.makeText(ctx, "Standort nicht ermittelbar – bitte den Ort eintippen", Toast.LENGTH_LONG).show()
        }
    }

    val erlaubnis = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { ok ->
        if (ok) standort()
    }

    Karte("📍 Deine Region (optional)") {
        Text(
            "Ein eigener Feed mit Meldungen aus deiner Stadt oder deinem Bundesland. Kannst du auch überspringen.",
            style = MaterialTheme.typography.bodySmall
        )
        if (region == null) {
            OutlinedButton(
                onClick = { if (Regionen.hatStandortRecht(ctx)) standort() else erlaubnis.launch(Manifest.permission.ACCESS_COARSE_LOCATION) },
                enabled = !sucht
            ) { Text(if (sucht) "Standort wird ermittelt …" else "📍 Mein Standort") }
            Row(verticalAlignment = Alignment.CenterVertically) {
                OutlinedTextField(
                    value = eingabe, onValueChange = { eingabe = it },
                    label = { Text("Stadt, Bundesland oder Staat") }, singleLine = true, modifier = Modifier.weight(1f)
                )
                TextButton(onClick = { anlegen(eingabe) }, enabled = eingabe.isNotBlank()) { Text("OK") }
            }
        } else {
            Text("✅ Region: ${region.name}", color = MaterialTheme.colorScheme.primary)
            Text("Was interessiert dich dort?", style = MaterialTheme.typography.labelLarge)
            Umbruch(6.dp) {
                Regionen.VORSCHLAEGE.forEach { w ->
                    val an = w in region.interessen
                    FilterChip(
                        selected = an,
                        onClick = { Regionen.aendern(region.copy(interessen = if (an) region.interessen - w else region.interessen + w)) },
                        label = { Text(Regionen.symbol(w) + " " + w) }
                    )
                }
            }
            Text("Mehr Regionen und Einstellungen später im News-Reiter über ⚙.", style = MaterialTheme.typography.bodySmall)
        }
    }
}

/** Zweite Chip-Reihe: Themen mit Zählern, Mehrfachauswahl. Themen ohne Artikel sind blass. */
@Composable
fun ThemenLeiste(artikel: List<FeedArtikel>) {
    val tab = Einst.feedWahl
    val wahl = Themen.wahl(tab)
    val zaehler = remember(artikel, Einst.rev) { artikel.groupingBy { Themen.von(it) }.eachCount() }
    Row(
        Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()).padding(horizontal = 8.dp),
        horizontalArrangement = Arrangement.spacedBy(6.dp)
    ) {
        // Hervorgehoben: Bezahlartikel gar nicht erst aufnehmen
        val ctx = LocalContext.current
        val ohne = Einst.ohneBezahl
        val uebersprungen = remember(Live.rev, ohne) { if (ohne) Bezahl.uebersprungen(ctx) else 0 }
        FilterChip(
            selected = ohne,
            onClick = { Bezahl.umschalten(ctx, !ohne) },
            label = { Text(if (ohne) "🔓 Ohne Bezahlartikel · $uebersprungen übersprungen" else "🔓 Ohne Bezahlartikel") },
            colors = FilterChipDefaults.filterChipColors(
                containerColor = MaterialTheme.colorScheme.tertiaryContainer,
                labelColor = MaterialTheme.colorScheme.onTertiaryContainer,
                selectedContainerColor = MaterialTheme.colorScheme.tertiary,
                selectedLabelColor = MaterialTheme.colorScheme.onTertiary
            ),
            border = null
        )
        FilterChip(selected = wahl.isEmpty(), onClick = { Themen.setzeWahl(tab, emptySet()) }, label = { Text("Alle Themen") })
        Themen.sichtbar().forEach { t ->
            val n = zaehler[t] ?: 0
            val an = t in wahl
            if (n == 0 && t == Themen.SONST && !an) return@forEach
            FilterChip(
                selected = an,
                onClick = { Themen.setzeWahl(tab, if (an) wahl - t else wahl + t) },
                label = { Text("${Themen.symbol(t)} $t $n") },
                modifier = Modifier.alpha(if (n == 0 && !an) 0.4f else 1f)
            )
        }
    }
}

/** Themen in den ⚙-Optionen: KI-Einordnung, Reihenfolge, ausblenden, eigene Themen. */
@Composable
fun ThemenOptionen() {
    val ctx = LocalContext.current
    var neu by remember { mutableStateOf("") }
    val reihe = Themen.reihe()
    val aus = Themen.ausgeblendet()
    Karte("🏷 Themen") {
        Text(
            "Die Themen-Leiste filtert den Feed (mehrere wählbar). Eingeordnet wird nach Rubrik der Seite, dann Adresse, dann KI.",
            style = MaterialTheme.typography.bodySmall
        )
        Schalter("KI-Einordnung (50 Titel je Anfrage)", Einst.kiThemen) {
            Einst.kiThemen = it
            if (it) Themen.imHintergrund(ctx)
        }
        reihe.forEachIndexed { i, t ->
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    "${Themen.symbol(t)} $t",
                    modifier = Modifier.weight(1f).alpha(if (t in aus) 0.4f else 1f).clickable { Themen.umschalten(t) }
                )
                TextButton(onClick = { Themen.umschalten(t) }) { Text(if (t in aus) "Zeigen" else "Ausblenden") }
                IconButton(onClick = { Themen.verschieben(t, -1) }, enabled = i > 0) {
                    Icon(Icons.Default.KeyboardArrowUp, contentDescription = "Nach oben")
                }
                IconButton(onClick = { Themen.verschieben(t, 1) }, enabled = i < reihe.lastIndex) {
                    Icon(Icons.Default.KeyboardArrowDown, contentDescription = "Nach unten")
                }
                if (t !in Themen.STANDARD) {
                    IconButton(onClick = { Themen.entfernen(t) }) { Icon(Icons.Default.Delete, contentDescription = "Thema löschen") }
                }
            }
        }
        Row(verticalAlignment = Alignment.CenterVertically) {
            OutlinedTextField(
                value = neu, onValueChange = { neu = it },
                label = { Text("Eigenes Thema, z. B. Bitcoin") }, singleLine = true, modifier = Modifier.weight(1f)
            )
            TextButton(onClick = { Themen.hinzufuegen(ctx, neu); neu = "" }, enabled = neu.isNotBlank()) { Text("Dazu") }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiScan.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiScan.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.content.Intent
import android.graphics.PointF
import android.provider.CalendarContract
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.core.animateOffsetAsState
import androidx.compose.animation.core.snap
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExtendedFloatingActionButton
import androidx.compose.material3.FilledTonalButton
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.FilterQuality
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import androidx.core.content.FileProvider
import coil.compose.AsyncImage
import coil.request.ImageRequest
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

private val SCAN_DATUM = SimpleDateFormat("dd.MM.yy HH:mm", Locale.GERMANY)

fun scanTypName(t: String) = when (t) {
    "artikel" -> "📰 Artikel"
    "dokument" -> "📄 Dokument"
    else -> "📝 Text"
}

/** Kamera und Galerie für Scans – liefert die Fotos als Dateien in [ScanWerk.eingang]. */
class ScanStarter(val kamera: () -> Unit, val galerie: () -> Unit)

@Composable
fun rememberScanStarter(weiter: () -> Unit, abbruch: () -> Unit = {}): ScanStarter {
    val ctx = LocalContext.current
    var kameraDatei by remember { mutableStateOf<File?>(null) }
    val kamera = rememberLauncherForActivityResult(ActivityResultContracts.TakePicture()) { ok ->
        val f = kameraDatei
        if (ok && f != null && f.length() > 0) {
            ScanWerk.eingang = ScanWerk.eingang + f.absolutePath
            weiter()
        } else abbruch()
    }
    val galerie = rememberLauncherForActivityResult(ActivityResultContracts.PickMultipleVisualMedia(10)) { uris ->
        if (uris.isNotEmpty()) {
            ScanWerk.eingang = ScanWerk.eingang + ScanWerk.kopieren(ctx, uris)
            weiter()
        } else abbruch()
    }
    return remember {
        ScanStarter(
            kamera = {
                try {
                    val f = File(ScanWerk.eingangOrdner(ctx), "kamera_${System.currentTimeMillis()}.jpg")
                    kameraDatei = f
                    kamera.launch(FileProvider.getUriForFile(ctx, "com.mishkarockheart.aisnip.dateien", f))
                } catch (e: Exception) {
                    DevLog.log("E720", "Kamera nicht verfügbar", e)
                    Toast.makeText(ctx, "E720: Kamera nicht verfügbar", Toast.LENGTH_SHORT).show()
                }
            },
            galerie = { galerie.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly)) }
        )
    }
}

// ======================= Reiter „Scans“ =======================

@Composable
fun ScansScreen(oeffne: (String) -> Unit, zeigeScan: (Long) -> Unit, listState: LazyListState = rememberLazyListState()) {
    val ctx = LocalContext.current
    val db = Db.get(ctx)
    val rev = Live.rev
    val alle = remember(rev) { db.scans() }
    var filter by remember { mutableStateOf("alle") }
    var menue by remember { mutableStateOf(false) }
    val starter = rememberScanStarter(weiter = { oeffne("scannen") })
    val liste = when (filter) {
        "artikel" -> alle.filter { it.typ == "artikel" }
        "dokument" -> alle.filter { it.typ == "dokument" }
        "online" -> alle.filter { it.funde.isNotEmpty() }
        else -> alle
    }
    TabGeruest(titel = "Scans", oeffneEinst = { oeffne("einstellungen") }, leisteZeigen = ganzOben(listState)) { pad ->
        Box(Modifier.fillMaxSize()) {
            LazyColumn(
                state = listState,
                modifier = Modifier.fillMaxSize().padding(top = pad.calculateTopPadding()),
                contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp + LocalLeisteFrei.current, bottom = untenFrei() + 80.dp),
                verticalArrangement = Arrangement.spacedBy(12.dp)
            ) {
                if (alle.isNotEmpty()) item(key = "filter") {
                    Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        listOf(
                            "alle" to "Alle (${alle.size})",
                            "artikel" to "📰 Artikel",
                            "dokument" to "📄 Dokumente",
                            "online" to "🔎 Online gefunden"
                        ).forEach { (k, l) -> FilterChip(selected = filter == k, onClick = { filter = k }, label = { Text(l) }) }
                    }
                }
                if (ScanWerk.laeuft) item(key = "laeuft") {
                    Card(colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.secondaryContainer)) {
                        Row(Modifier.fillMaxWidth().padding(14.dp), verticalAlignment = Alignment.CenterVertically) {
                            CircularProgressIndicator(Modifier.size(22.dp), strokeWidth = 2.dp)
                            Spacer(Modifier.width(12.dp))
                            Text(ScanWerk.stand.ifBlank { "Scan wird ausgewertet …" })
                        }
                    }
                }
                ScanWerk.fehler?.let { f -> item(key = "fehler") { FehlerKarte(f) } }
                if (alle.isEmpty() && !ScanWerk.laeuft) item(key = "leer") {
                    LeerHinweis(
                        "Noch nichts gescannt",
                        "Fotografiere einen Zeitungsartikel, einen Brief oder mach einen Screenshot – AI Snip schneidet zu, " +
                            "liest den Text und fasst ihn zusammen. Auch über „Teilen → AI Snip“ aus jeder App."
                    )
                }
                items(liste, key = { it.id }) { s ->
                    WischWeg(onWeg = { db.scanLoeschen(s.id) }, text = "Scan löschen", modifier = Modifier.animateItem()) {
                        ScanKarte(s) { zeigeScan(s.id) }
                    }
                }
            }
            Box(Modifier.align(Alignment.BottomEnd).padding(end = 16.dp, bottom = 16.dp + spielerPlatz(130.dp, 0.dp))) {
                ExtendedFloatingActionButton(
                    onClick = { menue = true },
                    icon = { Text("📷") },
                    text = { Text("Scannen") }
                )
                DropdownMenu(expanded = menue, onDismissRequest = { menue = false }) {
                    DropdownMenuItem(text = { Text("📷  Kamera") }, onClick = { menue = false; starter.kamera() })
                    DropdownMenuItem(text = { Text("🖼  Galerie (auch mehrere Seiten)") }, onClick = { menue = false; starter.galerie() })
                }
            }
        }
    }
}

/** Karte wie im Feed: Foto, Abzeichen, Titel, Quelle und Vorschau. */
@Composable
fun ScanKarte(s: Scan, onClick: () -> Unit) {
    val ctx = LocalContext.current
    Card(modifier = Modifier.fillMaxWidth().clickable { onClick() }) {
        Column {
            s.fotos.firstOrNull()?.let { f ->
                Box(Modifier.fillMaxWidth().height(160.dp)) {
                    AsyncImage(
                        model = ImageRequest.Builder(ctx).data(File(f)).size(900).crossfade(true).build(),
                        contentDescription = s.titel,
                        contentScale = ContentScale.Crop,
                        alignment = Alignment.TopCenter,
                        modifier = Modifier.fillMaxSize()
                    )
                    if (s.fotos.size > 1) {
                        Text(
                            "📄 ${s.fotos.size} Seiten",
                            color = Color.White,
                            style = MaterialTheme.typography.labelMedium,
                            modifier = Modifier
                                .align(Alignment.TopStart)
                                .padding(10.dp)
                                .background(Color.Black.copy(alpha = 0.45f), RoundedCornerShape(50))
                                .padding(horizontal = 10.dp, vertical = 4.dp)
                        )
                    }
                }
            }
            Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) {
                    Abzeichen(scanTypName(s.typ))
                    if (s.funde.isNotEmpty()) Abzeichen("🔎 ${s.funde.size} online")
                    if (s.fristen.isNotEmpty()) Abzeichen("📅 ${s.fristen.size} Frist" + if (s.fristen.size > 1) "en" else "")
                }
                Text(s.titel, style = titelStil(), maxLines = 3, overflow = TextOverflow.Ellipsis)
                Text(
                    listOf(s.quelle, s.datum, "gescannt " + SCAN_DATUM.format(Date(s.ts))).filter { it.isNotBlank() }.joinToString(" · "),
                    style = MaterialTheme.typography.labelMedium
                )
                Text(vorschauZeile(s.zf), style = MaterialTheme.typography.bodySmall, maxLines = 2, overflow = TextOverflow.Ellipsis)
            }
        }
    }
}

@Composable
private fun Abzeichen(text: String) {
    Text(
        text,
        style = MaterialTheme.typography.labelMedium,
        color = MaterialTheme.colorScheme.onSecondaryContainer,
        modifier = Modifier
            .background(MaterialTheme.colorScheme.secondaryContainer, RoundedCornerShape(50))
            .padding(horizontal = 10.dp, vertical = 3.dp)
    )
}

// ======================= Kamera direkt (App-Symbol lange drücken) =======================

@Composable
fun ScanKameraStart(onBack: () -> Unit, weiter: () -> Unit) {
    val starter = rememberScanStarter(weiter = weiter, abbruch = onBack)
    LaunchedEffect(Unit) { starter.kamera() }
    Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) { CircularProgressIndicator() }
}

// ======================= Zuschneiden =======================

@Composable
fun ScanNeuScreen(onBack: () -> Unit, onFertig: (Long) -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val seiten = remember { mutableStateListOf<Pair<String, ScanSeite>>() }
    var aktiv by remember { mutableIntStateOf(0) }
    var typ by remember { mutableStateOf("artikel") }
    var typGewaehlt by remember { mutableStateOf(false) }
    var sucht by remember { mutableStateOf(false) }
    var hinzu by remember { mutableStateOf(false) }
    val starter = rememberScanStarter(weiter = {})

    suspend fun auto(s: ScanSeite, ersteSeite: Boolean) {
        sucht = true
        val z = ScanWerk.zeilen(s.bild)
        if (ersteSeite && !typGewaehlt) typ = ScanWerk.typVorschlag(z)
        val r = ScanWerk.artikelRahmen(z, s.bild.width, s.bild.height)
        s.ecken = if (r != null) listOf(PointF(r.left, r.top), PointF(r.right, r.top), PointF(r.right, r.bottom), PointF(r.left, r.bottom))
        else ScanSeite.ganz(s.bild)
        sucht = false
    }

    // Neue Fotos übernehmen (vom Teilen, der Kamera oder der Galerie) und gleich den Artikel suchen
    LaunchedEffect(ScanWerk.eingang) {
        val neu = ScanWerk.eingang.filter { p -> seiten.none { it.first == p } }
        for (p in neu) {
            val b = withContext(Dispatchers.IO) { ScanWerk.laden(p) } ?: continue
            val s = ScanSeite(b)
            seiten.add(p to s)
            aktiv = seiten.lastIndex
            auto(s, seiten.size == 1)
        }
    }
    // Abbrechen (Zurück): nicht übernommene Fotos verwerfen
    androidx.compose.runtime.DisposableEffect(Unit) {
        ScanWerk.fehler = null
        onDispose { if (!ScanWerk.laeuft) ScanWerk.eingang = emptyList() }
    }
    LaunchedEffect(ScanWerk.fertig) {
        ScanWerk.fertig?.let {
            ScanWerk.fertig = null
            onFertig(it)
        }
    }

    Surface(color = MaterialTheme.colorScheme.surface, modifier = Modifier.fillMaxSize()) {
        Box(Modifier.fillMaxSize()) {
            Column(Modifier.fillMaxSize().statusBarsPadding().navigationBarsPadding()) {
                // Kopf
                Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth().padding(end = 12.dp)) {
                    IconButton(onClick = onBack) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Zurück") }
                    Column(Modifier.weight(1f)) {
                        Text("✂ Zuschneiden", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        Text(
                            when {
                                sucht -> "✨ Artikel wird gesucht …"
                                seiten.size > 1 -> "Seite ${aktiv + 1} von ${seiten.size} · Ecken ziehen"
                                else -> "Ecken ziehen – auch schräg, wird gerade entzerrt"
                            },
                            style = MaterialTheme.typography.labelMedium
                        )
                    }
                }
                // Typ
                Row(
                    Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()).padding(horizontal = 12.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    listOf("artikel" to "📰 Artikel", "dokument" to "📄 Dokument").forEach { (k, l) ->
                        FilterChip(selected = typ == k, onClick = { typ = k; typGewaehlt = true }, label = { Text(l) })
                    }
                    if (!typGewaehlt && seiten.isNotEmpty()) Text("✨ Vorschlag", style = MaterialTheme.typography.labelSmall)
                }
                // Seiten
                Row(
                    Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()).padding(horizontal = 12.dp, vertical = 8.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    seiten.forEachIndexed { i, (_, s) ->
                        val bild = remember(s.bild, s.version) { s.bild.asImageBitmap() }
                        Box(
                            Modifier
                                .size(52.dp)
                                .clip(RoundedCornerShape(10.dp))
                                .then(if (i == aktiv) Modifier.border(2.dp, MaterialTheme.colorScheme.primary, RoundedCornerShape(10.dp)) else Modifier)
                                .clickable { aktiv = i }
                        ) {
                            androidx.compose.foundation.Image(bild, null, contentScale = ContentScale.Crop, modifier = Modifier.fillMaxSize())
                            Text(
                                "${i + 1}", color = Color.White, style = MaterialTheme.typography.labelSmall,
                                modifier = Modifier.align(Alignment.BottomEnd).background(Color.Black.copy(alpha = 0.5f)).padding(horizontal = 4.dp)
                            )
                        }
                    }
                    Box {
                        OutlinedButton(onClick = { hinzu = true }, contentPadding = PaddingValues(horizontal = 12.dp)) { Text("➕ Seite") }
                        DropdownMenu(expanded = hinzu, onDismissRequest = { hinzu = false }) {
                            DropdownMenuItem(text = { Text("📷  Kamera") }, onClick = { hinzu = false; starter.kamera() })
                            DropdownMenuItem(text = { Text("🖼  Galerie") }, onClick = { hinzu = false; starter.galerie() })
                        }
                    }
                    if (seiten.size > 1) {
                        TextButton(onClick = {
                            if (aktiv > 0) {
                                val x = seiten.removeAt(aktiv); seiten.add(aktiv - 1, x); aktiv--
                            }
                        }, enabled = aktiv > 0) { Text("◀") }
                        TextButton(onClick = {
                            if (aktiv < seiten.lastIndex) {
                                val x = seiten.removeAt(aktiv); seiten.add(aktiv + 1, x); aktiv++
                            }
                        }, enabled = aktiv < seiten.lastIndex) { Text("▶") }
                        TextButton(onClick = {
                            val p = seiten.removeAt(aktiv).first
                            ScanWerk.eingang = ScanWerk.eingang - p
                            aktiv = aktiv.coerceAtMost((seiten.size - 1).coerceAtLeast(0))
                        }) { Text("🗑") }
                    }
                }
                // Editor
                Box(Modifier.weight(1f).fillMaxWidth().padding(horizontal = 12.dp)) {
                    val s = seiten.getOrNull(aktiv)?.second
                    if (s != null) {
                        ZuschnittEditor(s)
                    } else {
                        Column(Modifier.align(Alignment.Center), horizontalAlignment = Alignment.CenterHorizontally) {
                            LeerHinweis("Kein Foto", "Nimm ein Foto auf oder wähle eines aus der Galerie.")
                            Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                                Button(onClick = { starter.kamera() }) { Text("📷 Kamera") }
                                FilledTonalButton(onClick = { starter.galerie() }) { Text("🖼 Galerie") }
                            }
                        }
                    }
                }
                // Werkzeuge
                val s = seiten.getOrNull(aktiv)?.second
                if (s != null) {
                    Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 8.dp), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        LeistenKnopf("✨", "Auto", aktiv = !sucht) { scope.launch { auto(s, aktiv == 0) } }
                        LeistenKnopf("⟳", "Drehen", aktiv = !sucht) {
                            scope.launch {
                                s.bild = withContext(Dispatchers.Default) { ScanWerk.drehen(s.bild) }
                                s.version++
                                auto(s, false)
                            }
                        }
                        LeistenKnopf("⬚", "Ganzes Bild") { s.ecken = ScanSeite.ganz(s.bild) }
                        LeistenKnopf("☀", if (s.kontrast) "Lesbar ✓" else "Lesbar", hervor = s.kontrast) { s.kontrast = !s.kontrast }
                    }
                    Row(Modifier.fillMaxWidth().padding(start = 12.dp, end = 12.dp, bottom = 10.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                        if (aktiv < seiten.lastIndex) {
                            OutlinedButton(onClick = { aktiv++ }, modifier = Modifier.weight(1f).height(52.dp)) { Text("Weiter ▶") }
                        }
                        Button(
                            onClick = { ScanWerk.auswerten(ctx, seiten.map { it.second }, typ) },
                            enabled = !ScanWerk.laeuft && !sucht,
                            modifier = Modifier.weight(1.4f).height(52.dp)
                        ) { Text(if (seiten.size > 1) "✓ ${seiten.size} Seiten übernehmen" else "✓ Übernehmen", maxLines = 1) }
                    }
                }
                ScanWerk.fehler?.let { f ->
                    Text(f, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall, modifier = Modifier.padding(horizontal = 16.dp, vertical = 6.dp))
                }
            }
            // Auswertung läuft: sanfter Schleier mit Fortschritt
            androidx.compose.animation.AnimatedVisibility(
                visible = ScanWerk.laeuft,
                enter = androidx.compose.animation.fadeIn(tween(250)),
                exit = androidx.compose.animation.fadeOut(tween(250))
            ) {
                Box(
                    Modifier.fillMaxSize().background(Color.Black.copy(alpha = 0.55f)).clickable(enabled = false) {},
                    contentAlignment = Alignment.Center
                ) {
                    Card(shape = RoundedCornerShape(24.dp)) {
                        Column(
                            Modifier.padding(horizontal = 28.dp, vertical = 24.dp),
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(14.dp)
                        ) {
                            CircularProgressIndicator()
                            Text(ScanWerk.stand.ifBlank { "Einen Moment …" }, style = MaterialTheme.typography.bodyLarge)
                            Text("Du kannst die Seite verlassen – der Scan erscheint im Reiter „Scans“.", style = MaterialTheme.typography.bodySmall)
                        }
                    }
                }
            }
        }
    }
}

/** Foto mit Rahmen: 4 Ecken ziehen (Lupe hilft beim genauen Setzen), Rahmen innen verschieben. */
@Composable
fun ZuschnittEditor(s: ScanSeite) {
    var groesse by remember { mutableStateOf(IntSize.Zero) }
    val bild = remember(s.bild, s.version) { s.bild.asImageBitmap() }
    val bw = s.bild.width.toFloat()
    val bh = s.bild.height.toFloat()
    val skala = if (groesse.width == 0) 1f else minOf(groesse.width / bw, groesse.height / bh)
    val ox = (groesse.width - bw * skala) / 2f
    val oy = (groesse.height - bh * skala) / 2f
    var zieht by remember { mutableIntStateOf(-1) }
    val farbe = MaterialTheme.colorScheme.primary

    fun zuAnsicht(p: PointF) = Offset(ox + p.x * skala, oy + p.y * skala)
    fun zuBild(o: Offset) = PointF(((o.x - ox) / skala).coerceIn(0f, bw), ((o.y - oy) / skala).coerceIn(0f, bh))

    // Ecken gleiten weich an ihren Platz (z. B. nach ✨ Auto); beim Ziehen folgen sie direkt dem Finger
    val anzeige = s.ecken.mapIndexed { i, p ->
        animateOffsetAsState(
            zuAnsicht(p),
            if (zieht >= 0 || groesse.width == 0) snap() else tween(350),
            label = "ecke$i"
        ).value
    }

    Canvas(
        Modifier
            .fillMaxSize()
            .onSizeChanged { groesse = it }
            .pointerInput(s, skala, ox, oy) {
                detectDragGestures(
                    onDragStart = { o ->
                        val e = s.ecken.map { zuAnsicht(it) }
                        val i = e.indices.minByOrNull { (e[it] - o).getDistance() } ?: 0
                        zieht = when {
                            (e[i] - o).getDistance() < 48.dp.toPx() -> i
                            o.x in minOf(e[0].x, e[3].x)..maxOf(e[1].x, e[2].x) && o.y in minOf(e[0].y, e[1].y)..maxOf(e[2].y, e[3].y) -> 4
                            else -> -1
                        }
                    },
                    onDragEnd = { zieht = -1 },
                    onDragCancel = { zieht = -1 },
                    onDrag = { change, d ->
                        change.consume()
                        when (zieht) {
                            in 0..3 -> {
                                val neu = s.ecken.toMutableList()
                                neu[zieht] = zuBild(change.position)
                                s.ecken = neu
                            }
                            4 -> {
                                val dx = d.x / skala
                                val dy = d.y / skala
                                val minX = s.ecken.minOf { it.x }
                                val maxX = s.ecken.maxOf { it.x }
                                val minY = s.ecken.minOf { it.y }
                                val maxY = s.ecken.maxOf { it.y }
                                val gx = dx.coerceIn(-minX, bw - maxX)
                                val gy = dy.coerceIn(-minY, bh - maxY)
                                s.ecken = s.ecken.map { PointF(it.x + gx, it.y + gy) }
                            }
                        }
                    }
                )
            }
    ) {
        if (groesse.width == 0) return@Canvas
        val bildB = (bw * skala).toInt()
        val bildH = (bh * skala).toInt()
        drawImage(
            bild, srcOffset = IntOffset.Zero, srcSize = IntSize(bild.width, bild.height),
            dstOffset = IntOffset(ox.toInt(), oy.toInt()), dstSize = IntSize(bildB, bildH), filterQuality = FilterQuality.Medium
        )
        val p = anzeige
        val rahmen = Path().apply {
            moveTo(p[0].x, p[0].y); lineTo(p[1].x, p[1].y); lineTo(p[2].x, p[2].y); lineTo(p[3].x, p[3].y); close()
        }
        // außerhalb abdunkeln
        clipPath(rahmen, clipOp = ClipOp.Difference) {
            drawRect(Color.Black.copy(alpha = 0.55f), topLeft = Offset(ox, oy), size = Size(bw * skala, bh * skala))
        }
        drawPath(rahmen, Color.White.copy(alpha = 0.9f), style = Stroke(4.dp.toPx()))
        drawPath(rahmen, farbe, style = Stroke(2.dp.toPx()))
        p.forEachIndexed { i, e ->
            val r = if (i == zieht) 14.dp.toPx() else 11.dp.toPx()
            drawCircle(Color.Black.copy(alpha = 0.25f), r + 2.dp.toPx(), e + Offset(0f, 2.dp.toPx()))
            drawCircle(Color.White, r, e)
            drawCircle(farbe, r, e, style = Stroke(3.dp.toPx()))
        }
        // Lupe beim Ziehen einer Ecke
        if (zieht in 0..3) {
            val ecke = s.ecken[zieht]
            val r = 56.dp.toPx()
            val rand = 14.dp.toPx()
            val links = zuAnsicht(ecke).x > size.width / 2
            val mitte = Offset(if (links) r + rand else size.width - r - rand, r + rand)
            val quelle = (2 * r / (skala * 2.5f)).toInt().coerceIn(8, minOf(bild.width, bild.height))
            val sx = (ecke.x - quelle / 2f).toInt().coerceIn(0, bild.width - quelle)
            val sy = (ecke.y - quelle / 2f).toInt().coerceIn(0, bild.height - quelle)
            val lupe = Path().apply { addOval(Rect(mitte, r)) }
            clipPath(lupe) {
                drawRect(Color.Black, topLeft = mitte - Offset(r, r), size = Size(2 * r, 2 * r))
                drawImage(
                    bild, srcOffset = IntOffset(sx, sy), srcSize = IntSize(quelle, quelle),
                    dstOffset = IntOffset((mitte.x - r).toInt(), (mitte.y - r).toInt()), dstSize = IntSize((2 * r).toInt(), (2 * r).toInt()),
                    filterQuality = FilterQuality.Medium
                )
            }
            drawCircle(Color.White, r, mitte, style = Stroke(3.dp.toPx()))
            val f = 2 * r / quelle
            val punkt = Offset(mitte.x - r + (ecke.x - sx) * f, mitte.y - r + (ecke.y - sy) * f)
            drawCircle(farbe, 5.dp.toPx(), punkt)
            drawCircle(Color.White, 5.dp.toPx(), punkt, style = Stroke(1.5f.dp.toPx()))
        }
    }
}

// ======================= Scan-Ansicht =======================

private fun inKalender(ctx: Context, frist: String, titel: String) {
    try {
        val teile = frist.split("|", limit = 2)
        val tag = java.time.LocalDate.parse(Regex("\\d{4}-\\d{2}-\\d{2}").find(teile[0])!!.value)
        val ms = tag.atStartOfDay(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli()
        val was = teile.getOrNull(1)?.trim()?.ifBlank { null } ?: titel
        ctx.startActivity(
            Intent(Intent.ACTION_INSERT, CalendarContract.Events.CONTENT_URI)
                .putExtra(CalendarContract.EXTRA_EVENT_BEGIN_TIME, ms)
                .putExtra(CalendarContract.EXTRA_EVENT_END_TIME, ms + 86_400_000L)
                .putExtra(CalendarContract.EXTRA_EVENT_ALL_DAY, true)
                .putExtra(CalendarContract.Events.TITLE, was)
                .putExtra(CalendarContract.Events.DESCRIPTION, "Aus AI Snip: $titel")
        )
    } catch (e: Exception) {
        DevLog.log("E725", "Kalender nicht verfügbar", e)
        Toast.makeText(ctx, "E725: Kalender nicht verfügbar", Toast.LENGTH_SHORT).show()
    }
}

private fun fristText(f: String): String {
    val d = Regex("(\\d{4})-(\\d{2})-(\\d{2})").find(f)
    val was = f.substringAfter("|", "").trim()
    val tag = d?.let { "${it.groupValues[3]}.${it.groupValues[2]}.${it.groupValues[1]}" } ?: f
    return "📅 $tag" + if (was.isNotBlank()) " · $was" else ""
}

@Composable
fun ScanAnsicht(id: Long, onBack: () -> Unit, zeigeArtikel: (String) -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val db = Db.get(ctx)
    val rev = Live.rev
    val s = remember(id, rev) { db.scan(id) }
    if (s == null) {
        Seite("Scan", onBack) { LeerHinweis("Scan nicht gefunden", "Er wurde vielleicht gelöscht.") }
        return
    }
    var textOffen by remember { mutableStateOf(false) }
    var sucht by remember { mutableStateOf(false) }
    var gesucht by remember(id) { mutableStateOf(s.funde.isNotEmpty()) }
    var webErgebnis by remember(id) { mutableStateOf<Ergebnis?>(null) }
    var suchFehler by remember { mutableStateOf<String?>(null) }
    val clip = androidx.compose.ui.platform.LocalClipboardManager.current
    val alsArtikel = remember(s) {
        ArtikelText(
            s.titel, s.quelle, "", s.text, false,
            bild = s.fotos.firstOrNull()?.let { "file://$it" } ?: "",
            fotos = s.fotos.drop(1).map { Foto("file://$it") }
        )
    }

    fun suchen() {
        sucht = true
        suchFehler = null
        scope.launch {
            try {
                val f = ScanWerk.onlineSuchen(s.titel, s.quelle)
                db.setScanFunde(s.id, f)
                if (f.isEmpty()) {
                    // Nichts bei Google News: KI-Websuche
                    webErgebnis = Ai.chat(
                        alsArtikel, emptyList(),
                        "Finde diesen Artikel im Internet. Nenne die passenden Fundstellen mit Titel, Quelle und Link " +
                            "und sag kurz, ob sie zum fotografierten Text passen.",
                        web = true
                    )
                }
            } catch (e: Exception) {
                suchFehler = fehlerText(e)
            } finally {
                sucht = false
                gesucht = true
            }
        }
    }

    Seite(scanTypName(s.typ), onBack) {
        if (s.fotos.isNotEmpty()) {
            ArtikelFotos(alsArtikel, hoehe = 260.dp, ecken = 16.dp, lokal = true)
        }
        Row(horizontalArrangement = Arrangement.spacedBy(6.dp), modifier = Modifier.horizontalScroll(rememberScrollState())) {
            Abzeichen(scanTypName(s.typ))
            if (s.fotos.size > 1) Abzeichen("📄 ${s.fotos.size} Seiten")
            Abzeichen("gescannt " + SCAN_DATUM.format(Date(s.ts)))
        }
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text(s.titel, style = titelStil().copy(fontSize = MaterialTheme.typography.headlineSmall.fontSize), modifier = Modifier.weight(1f))
            VorleseKnopf(s.zf, s.titel, bildUrl = alsArtikel.bild)
        }
        val unter = listOf(s.quelle, s.datum).filter { it.isNotBlank() }.joinToString(" · ")
        if (unter.isNotBlank()) Text(unter, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.primary)
        // Fristen → Kalender
        if (s.fristen.isNotEmpty()) {
            Karte("📅 Fristen") {
                s.fristen.forEach { f ->
                    FilledTonalButton(onClick = { inKalender(ctx, f, s.titel) }, modifier = Modifier.fillMaxWidth()) {
                        Text(fristText(f) + "  → Kalender", maxLines = 2, overflow = TextOverflow.Ellipsis)
                    }
                }
            }
        }
        Card(modifier = Modifier.fillMaxWidth()) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Formatiert(s.zf)
                TextAktionen(s.zf, s.titel, bildUrl = alsArtikel.bild)
            }
        }
        // Erkannter Text
        Card(modifier = Modifier.fillMaxWidth()) {
            Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth().clickable { textOffen = !textOffen }) {
                    Text("📄 Erkannter Text", style = MaterialTheme.typography.titleSmall, modifier = Modifier.weight(1f))
                    KlappPfeil(textOffen, MaterialTheme.colorScheme.onSurface)
                }
                Aufklappen(textOffen) {
                    Text(s.text, style = MaterialTheme.typography.bodyMedium)
                    TextButton(onClick = {
                        clip.setText(androidx.compose.ui.text.AnnotatedString(s.text))
                        Toast.makeText(ctx, "Text kopiert", Toast.LENGTH_SHORT).show()
                    }) { Text("Text kopieren") }
                }
            }
        }
        // Im Netz suchen
        if (s.typ == "artikel") {
            Text("🔎 Im Netz", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 6.dp))
            if (!gesucht || (s.funde.isEmpty() && webErgebnis == null && suchFehler == null && !sucht)) {
                Button(onClick = { suchen() }, enabled = !sucht, modifier = Modifier.fillMaxWidth().height(50.dp)) {
                    Text(if (sucht) "Wird gesucht …" else "🔎 Artikel im Netz suchen")
                }
            }
            if (sucht) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
                    Spacer(Modifier.width(10.dp))
                    Text("Google News wird durchsucht …", style = MaterialTheme.typography.bodySmall)
                }
            }
            s.funde.forEachIndexed { i, f ->
                FundKarte(f, s, alsArtikel, startOffen = i == 0, zeigeArtikel = zeigeArtikel)
            }
            webErgebnis?.let { e ->
                Card(modifier = Modifier.fillMaxWidth()) {
                    Column(Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text("🌐 KI-Websuche" + if (e.anbieter.isNotBlank()) " · via ${e.anbieter}" else "", style = MaterialTheme.typography.titleSmall)
                        Formatiert(e.text)
                    }
                }
            }
            suchFehler?.let { FehlerKarte(it) { suchen() } }
            if (gesucht && s.funde.isNotEmpty()) {
                TextButton(onClick = { suchen() }, enabled = !sucht) { Text("↻ Erneut suchen") }
            }
        }
        TextButton(onClick = { db.scanLoeschen(s.id); onBack() }) {
            Text("🗑 Scan löschen", color = MaterialTheme.colorScheme.error)
        }
        Spacer(Modifier.height(untenFrei()))
    }
}

/** Aufklappbare Unterkarte zu einem Online-Fund – aufgeklappt wie ein Artikel aus dem Feed. */
@Composable
private fun FundKarte(f: ScanFund, s: Scan, scanArtikel: ArtikelText, startOffen: Boolean, zeigeArtikel: (String) -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var offen by remember(f.link) { mutableStateOf(startOffen) }
    var a by remember(f.link) { mutableStateOf<ArtikelText?>(null) }
    var e by remember(f.link) { mutableStateOf<Ergebnis?>(null) }
    var echt by remember(f.link) { mutableStateOf(f.link) }
    var laedt by remember(f.link) { mutableStateOf(false) }
    var fehler by remember(f.link) { mutableStateOf<String?>(null) }
    var vergleich by remember { mutableStateOf<String?>(null) }
    var vergleicht by remember { mutableStateOf(false) }

    LaunchedEffect(offen) {
        if (offen && a == null && !laedt) {
            laedt = true
            fehler = null
            try {
                if (f.link.contains("news.google.")) echt = GoogleAufloeser.aufloesen(f.link) ?: f.link
                val t = withContext(Dispatchers.IO) { ArtikelLeser.lade(echt) }
                a = t
                e = Ai.artikel(ctx, t, Einst.artikelProfil(), Einst.laenge)
            } catch (x: Exception) {
                fehler = fehlerText(x)
            } finally {
                laedt = false
            }
        }
    }

    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.weichGroesse().padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth().clickable { offen = !offen }) {
                Column(Modifier.weight(1f)) {
                    Text(f.titel, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold, maxLines = 3, overflow = TextOverflow.Ellipsis)
                    Text(
                        listOf(f.quelle, if (f.ts > 0) SCAN_DATUM.format(Date(f.ts)) else "").filter { it.isNotBlank() }.joinToString(" · "),
                        style = MaterialTheme.typography.labelMedium
                    )
                }
                KlappPfeil(offen, MaterialTheme.colorScheme.onSurface)
            }
            Aufklappen(offen) {
                if (laedt) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
                        Spacer(Modifier.width(10.dp))
                        Text("Artikel wird geladen und zusammengefasst …", style = MaterialTheme.typography.bodySmall)
                    }
                }
                a?.let { t -> ArtikelFotos(t, hoehe = 180.dp, ecken = 12.dp) }
                e?.let { r ->
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("Zusammenfassung", style = MaterialTheme.typography.labelLarge, modifier = Modifier.weight(1f))
                        VorleseKnopf(r.text, a?.titel ?: f.titel, bildUrl = a?.bild ?: "")
                    }
                    Formatiert(r.text)
                    TextAktionen(r.text, a?.titel ?: f.titel, bildUrl = a?.bild ?: "")
                }
                fehler?.let { Text(it, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall) }
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedButton(onClick = { zeigeArtikel(echt) }, modifier = Modifier.weight(1f)) { Text("Ganzer Artikel", maxLines = 1) }
                    OutlinedButton(
                        onClick = {
                            val t = a ?: return@OutlinedButton
                            vergleicht = true
                            scope.launch {
                                vergleich = try {
                                    Ai.vergleichen(listOf("Dein Foto (${s.quelle.ifBlank { "Scan" }})" to scanArtikel.text, t.quelle to t.text)).text
                                } catch (x: Exception) {
                                    fehlerText(x)
                                } finally {
                                    vergleicht = false
                                }
                            }
                        },
                        enabled = a != null && !vergleicht,
                        modifier = Modifier.weight(1f)
                    ) { Text(if (vergleicht) "…" else "⚖ Vergleichen", maxLines = 1) }
                }
            }
        }
    }
    vergleich?.let { v ->
        AlertDialog(
            onDismissRequest = { vergleich = null },
            title = { Text("⚖ Foto vs. online") },
            text = { Column(Modifier.verticalScroll(rememberScrollState())) { Formatiert(v) } },
            confirmButton = { TextButton(onClick = { vergleich = null }) { Text("Schließen") } }
        )
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiStart.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiStart.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class, androidx.compose.foundation.ExperimentalFoundationApi::class)

package com.mishkarockheart.aisnip

import android.content.Intent
import android.net.Uri
import android.provider.Settings
import androidx.activity.compose.BackHandler
import androidx.compose.foundation.layout.Arrangement
import java.io.File
import coil.compose.AsyncImage
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.layout.ContentScale
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.Box
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.clickable
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.statusBars
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Lock
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.foundation.border
import androidx.compose.ui.graphics.compositeOver
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.SnackbarDuration
import androidx.compose.material3.SnackbarResult
import androidx.compose.material3.SwipeToDismissBox
import androidx.compose.material3.SwipeToDismissBoxValue
import androidx.compose.material3.rememberSwipeToDismissBoxState
import androidx.compose.material.icons.filled.Delete
import androidx.compose.ui.draw.drawBehind
import androidx.compose.material3.HorizontalDivider
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInRoot
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.animation.animateContentSize

@Composable
fun StartScreen(
    schnell: Boolean,
    schnellErledigt: () -> Unit,
    oeffne: (String) -> Unit,
    listState: LazyListState = rememberLazyListState()
) {
    ParallaxMelden(listState)
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val rev = Live.rev + Einst.rev
    val aktiv = remember(rev) { listenerAktiv(ctx) }
    val nachrichten = remember(rev) { Db.get(ctx).nachrichten(limit = 300) }
    var laeuft by remember { mutableStateOf(false) }
    // Letzte Gesamt-Zusammenfassung bleibt sichtbar (aus dem Speicher)
    var ergebnis by remember {
        mutableStateOf(Einst.standard()?.let { Einst.cache(it.id) }?.takeIf { it.second.isNotBlank() }?.let { Ergebnis(it.second, 0, 0, 0.0, true, 0) })
    }
    var fehler by remember { mutableStateOf<String?>(null) }
    var keineNeuen by remember { mutableStateOf(false) }
    /** Gewischte Chats, die nach 5 Sekunden endgültig gelöscht werden (bis dahin rückgängig machbar). */
    var weg by remember { mutableStateOf(setOf<String>()) }
    val hinweis = remember { SnackbarHostState() }
    val neuGesamt = Gelesen.anzahl(ctx, nachrichten)
    // Kleine Belohnung, wenn gerade der letzte ungelesene Chat gelesen wurde
    var belohnung by remember { mutableStateOf(0) }
    var vorherNeu by remember { mutableStateOf(-1) }
    LaunchedEffect(neuGesamt) {
        if (vorherNeu > 0 && neuGesamt == 0) belohnung++
        vorherNeu = neuGesamt
    }
    var auswahl by remember { mutableStateOf(false) }
    var letztes by remember { mutableStateOf<Profil?>(null) }
    val fmt = remember { SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY) }


    /** Fasst nur Ungelesenes zusammen (immer kurz). [alles] = trotzdem den ganzen Zeitraum. */
    fun starte(p: Profil, alles: Boolean = false) {
        letztes = p
        scope.launch {
            laeuft = true
            fehler = null
            keineNeuen = false
            try {
                val basis = kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) { Ai.auswahl(ctx) }
                val liste = if (alles) basis else basis.filter { Gelesen.istNeu(ctx, it) }
                if (liste.isEmpty()) {
                    if (alles) throw AiFehler("E400", "Keine Nachrichten im gewählten Zeitraum")
                    keineNeuen = true
                    return@launch
                }
                ergebnis = Ai.zusammenfassen(ctx, p, liste, kurz = true, gesamt = true)
                Einst.chatZfOffen = true
                Gelesen.markiere(ctx, liste)
                ChatPflege.gelesen(ctx, liste)
            } catch (e: AiFehler) {
                fehler = "${e.code}: ${e.message}"
                DevLog.log(e.code, e.message ?: "")
            } catch (e: Exception) {
                fehler = "E999: Unbekannter Fehler (${e.javaClass.simpleName})"
                DevLog.log("E999", "Unbekannter Fehler", e)
            } finally {
                laeuft = false
            }
        }
    }

    /** 🗑 gehalten: alle Chats ausblenden, 5 Sekunden „Rückgängig“, dann endgültig löschen (Profilbilder bleiben). */
    fun alleLoeschen() {
        val alle = nachrichten.map { "${it.app} · ${it.chat}" }.toSet()
        if (alle.isEmpty()) return
        weg = weg + alle
        val altesErgebnis = ergebnis
        ergebnis = null
        scope.launch {
            hinweis.currentSnackbarData?.dismiss()
            val r = kotlinx.coroutines.withTimeoutOrNull(5_000) {
                hinweis.showSnackbar("Alle Chats gelöscht", actionLabel = "Rückgängig", duration = SnackbarDuration.Indefinite)
            }
            if (r == SnackbarResult.ActionPerformed) {
                weg = weg - alle
                ergebnis = altesErgebnis
            } else {
                kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) {
                    Db.get(ctx).alleChatsLoeschen().forEach { java.io.File(it).delete() }
                }
                Einst.standard()?.let { Einst.setCache(it.id, "", "") }
                ChatZustand.offen.clear()
                ChatZustand.vorher.clear()
                weg = weg - alle
                Live.rev++
            }
        }
    }

    // Gelesene Chats nach der eingestellten Zeit löschen (auch direkt nach dem Zuklappen bei „Sofort“)
    val offeneChats = ChatZustand.offen.count { it.value }
    LaunchedEffect(offeneChats, rev) {
        kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) { ChatPflege.aufraeumen(ctx) }
    }

    LaunchedEffect(schnell) {
        if (schnell) {
            val p = Einst.standard()
            if (p != null) starte(p)
            schnellErledigt()
        }
    }

            // ---- Drei Ebenen: Messenger → Chats → Nachrichten ----
            // Gelesen-Logik von unten nach oben: Chat neu, bis aufgeklappt; Messenger-Gruppe neu, solange ein Chat neu ist.
            val sichtbar = nachrichten.filter { "${it.app} · ${it.chat}" !in weg }
            // Für die Reihenfolge zählt ein gerade geöffneter Chat weiter als „neu“ – er springt also nicht weg, solange er offen ist
            fun neuFuerSortierung(k: String, l: List<Msg>): Boolean {
                val m = ChatZustand.vorher[k] ?: Gelesen.bis(ctx, k)
                return l.any { it.ts > m && it.sender != "Ich" }
            }
            val appGruppen = sichtbar.groupBy { it.app }.map { (app, l) ->
                val chats = l.groupBy { "${it.app} · ${it.chat}" }.toList()
                    .sortedWith(compareByDescending<Pair<String, List<Msg>>> { neuFuerSortierung(it.first, it.second) }.thenByDescending { it.second.maxOf { m -> m.ts } })
                Triple(app, chats, Gelesen.anzahl(ctx, l))
            }.sortedWith(compareByDescending<Triple<String, List<Pair<String, List<Msg>>>, Int>> { t -> t.second.any { neuFuerSortierung(it.first, it.second) } }
                .thenByDescending { t -> t.second.maxOf { c -> c.second.maxOf { it.ts } } })

            /** Löschen mit 5 Sekunden „Rückgängig“ – einzelner Chat oder ganze Messenger-Gruppe. */
            val loeschen: (List<Pair<String, List<Msg>>>, String) -> Unit = { chats, text ->
                val keys = chats.map { it.first }
                weg = weg + keys
                scope.launch {
                    hinweis.currentSnackbarData?.dismiss()
                    val r = kotlinx.coroutines.withTimeoutOrNull(5_000) {
                        hinweis.showSnackbar(text, actionLabel = "Rückgängig", duration = SnackbarDuration.Indefinite)
                    }
                    if (r == SnackbarResult.ActionPerformed) {
                        weg = weg - keys.toSet()
                    } else {
                        // Endgültig: Nachrichten und Fotos vom Handy löschen (Profilbilder bleiben)
                        kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) {
                            chats.forEach { (_, l) -> Db.get(ctx).chatLoeschen(l.first().app, l.first().chat).forEach { java.io.File(it).delete() } }
                        }
                        keys.forEach {
                            ChatZustand.offen.remove(it)
                            ChatZustand.vorher.remove(it)
                        }
                        weg = weg - keys.toSet()
                        Live.rev++
                    }
                }
            }

            // Reihenfolge der Einträge (für Sprünge: Einklappen, nächster ungelesener)
            val eintraege = mutableListOf<ChatEintrag>()
            appGruppen.forEach { (app, chats, _) ->
                eintraege += ChatEintrag("app:$app", "app", app)
                if (ChatZustand.appOffen(app)) chats.forEach { c ->
                    if (ChatZustand.offen[c.first] == true) {
                        eintraege += ChatEintrag("kopf:${c.first}", "kopf", app, c)
                        eintraege += ChatEintrag("inhalt:${c.first}", "inhalt", app, c)
                    } else eintraege += ChatEintrag("zu:${c.first}", "zu", app, c)
                }
            }
            // Anzahl der Einträge oberhalb der Chats (für die Sprung-Berechnung)
            val oben = (if (Einst.begruessung) 1 else 0) + (if (!Einst.bereit(Einst.anbieter)) 1 else 0) + (if (!aktiv) 1 else 0) + 1 + (if (keineNeuen) 1 else 0) +
                (if (fehler != null) 1 else 0) + (if (ergebnis != null) 1 else 0) + 2
            val einklappen: (String) -> Unit = { k ->
                // Danach so springen, dass der Chat, der darunter folgte, oben steht
                val i = eintraege.indexOfFirst { it.key == "inhalt:$k" }
                val danach = eintraege.getOrNull(i + 1)?.key
                ChatZustand.offen[k] = false
                ChatZustand.vorher.remove(k)
                if (ChatZustand.aktiv == k) ChatZustand.aktiv = null
                ChatZustand.springen = danach ?: "zu:$k"
            }
            val naechster: (String) -> Unit = { k ->
                // Nächsten ungelesenen Chat (auch in der nächsten Messenger-Gruppe) öffnen
                val alle = appGruppen.flatMap { t -> t.second.map { t.first to it } }
                val pos = alle.indexOfFirst { it.second.first == k }
                val ziel = (alle.drop(pos + 1) + alle.take(pos.coerceAtLeast(0)))
                    .firstOrNull { it.second.first != k && Gelesen.anzahl(ctx, it.second.second) > 0 }
                ChatZustand.offen[k] = false
                ChatZustand.vorher.remove(k)
                if (ziel == null) {
                    if (ChatZustand.aktiv == k) ChatZustand.aktiv = null
                    ChatZustand.springen = "zu:$k"
                    scope.launch { hinweis.showSnackbar("Keine weiteren ungelesenen Chats ✓") }
                } else {
                    val (zApp, zChat) = ziel
                    ChatZustand.setzeAppOffen(zApp, true)
                    ChatZustand.vorher[zChat.first] = Gelesen.bis(ctx, zChat.first)
                    Gelesen.markiere(ctx, zChat.second)
                    ChatPflege.gelesen(ctx, zChat.second)
                    ChatZustand.offen[zChat.first] = true
                    ChatZustand.aktiv = zChat.first
                    ChatZustand.trennY.remove(zChat.first)
                    ChatZustand.inhaltY.remove(zChat.first)
                    ChatZustand.springen = "neu:${zChat.first}"
                }
            }
            // Nach Einklappen / „Nächster ungelesener“: zum Chat springen, sobald die Liste neu aufgebaut ist
            val sprungZiel = ChatZustand.springen
            val dichte = androidx.compose.ui.platform.LocalDensity.current.density
            LaunchedEffect(sprungZiel) {
                if (sprungZiel != null) {
                    kotlinx.coroutines.delay(80)
                    if (sprungZiel.startsWith("neu:")) {
                        // Erst zum Chat-Inhalt, dann so weit, dass die Trennlinie direkt unter der Kopfzeile steht
                        val k = sprungZiel.removePrefix("neu:")
                        val i = eintraege.indexOfFirst { it.key == "inhalt:$k" }
                        if (i >= 0) {
                            listState.scrollToItem(oben + i)
                            var versuche = 0
                            while ((ChatZustand.trennY[k] == null || ChatZustand.inhaltY[k] == null) && versuche < 10) {
                                kotlinx.coroutines.delay(30)
                                versuche++
                            }
                            kotlinx.coroutines.delay(30)
                            val t = ChatZustand.trennY[k]
                            val o = ChatZustand.inhaltY[k]
                            val y = if (t != null && o != null) t - o else null
                            if (y != null) {
                                val abstand = (y - ChatZustand.kopfHoehe - 8 * dichte).toInt().coerceAtLeast(0)
                                listState.animateScrollToItem(oben + i, abstand)
                            } else {
                                listState.animateScrollToItem((oben + i - 1).coerceAtLeast(0))
                            }
                        }
                    } else {
                        val i = eintraege.indexOfFirst { it.key == sprungZiel }
                        if (i >= 0) listState.animateScrollToItem(oben + i)
                    }
                    ChatZustand.springen = null
                }
            }


    Scaffold(
        snackbarHost = { SnackbarHost(hinweis) },
        containerColor = Color.Transparent,
        contentColor = textFarbe(),
        contentWindowInsets = WindowInsets.statusBars
    ) { pad ->
        // Titelleiste nur ganz oben – sie liegt über der Liste und gleitet weg, ohne die Karten zu verschieben
        LeisteUeberInhalt(zeigen = ganzOben(listState), leiste = {
                TopAppBar(
                    title = { Text("AI Snip – Chats") },
                    colors = leisteFarben(),
                    actions = {
                        if (nachrichten.isNotEmpty()) {
                            HalteTonne(
                                onLoeschen = { alleLoeschen() },
                                onTipp = { scope.launch { hinweis.showSnackbar("Zum Löschen aller Chats die 🗑 1 Sekunde gedrückt halten") } }
                            )
                        }
                        IconButton(onClick = { oeffne("einstellungen") }) {
                            Icon(Icons.Default.Settings, contentDescription = "Einstellungen")
                        }
                    }
                )
                UpdateLeiste()
        }) {
        // Aktiver offener Chat → feste Antwort-Leiste unten
        val aktivKey = ChatZustand.aktiv?.takeIf { ChatZustand.offen[it] == true }
        val aktivChat = aktivKey?.let { k -> appGruppen.flatMap { it.second }.firstOrNull { it.first == k } }
        var leisteHoehe by remember { mutableStateOf(0) }
        val dichteL = androidx.compose.ui.platform.LocalDensity.current
        // Knöpfe der Antwortleiste: beim Hochscrollen (ältere Nachrichten lesen) weg, beim Runterscrollen zurück
        var leisteKnoepfe by remember { mutableStateOf(true) }
        LaunchedEffect(listState) {
            var letzt = listState.firstVisibleItemIndex.toLong() * 100_000L + listState.firstVisibleItemScrollOffset
            androidx.compose.runtime.snapshotFlow {
                listState.firstVisibleItemIndex.toLong() * 100_000L + listState.firstVisibleItemScrollOffset
            }.collect { p ->
                val d = p - letzt
                if (d < -40) leisteKnoepfe = false
                if (d > 40 || !listState.canScrollForward) leisteKnoepfe = true
                if (kotlin.math.abs(d) > 40) letzt = p
            }
        }
        BoxWithConstraints(Modifier.fillMaxSize()) {
        val leisteMax = maxHeight * 0.5f
        // Inhalt endet unter der Statusleiste – die Uhrzeit liegt nie über dem Text
        LazyColumn(
            state = listState,
            modifier = Modifier.fillMaxSize().padding(top = pad.calculateTopPadding()),
            contentPadding = PaddingValues(
                start = 16.dp, end = 16.dp,
                top = 4.dp + LocalLeisteFrei.current,
                bottom = pad.calculateBottomPadding() + untenFrei() +
                    (if (aktivChat != null) with(dichteL) { leisteHoehe.toDp() } else 0.dp)
            ),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            // Begrüßung je nach Tageszeit mit Zweig-Ornament
            if (Einst.begruessung) item(key = "gruss") { Begruessung() }
            val keyFehlt = !Einst.bereit(Einst.anbieter)
            if (keyFehlt) item {
                Karte("🔑 Noch kein API-Key") {
                    Text("Für Zusammenfassungen braucht AI Snip einen Schlüssel deines KI-Anbieters. Das dauert etwa eine Minute.")
                    Button(onClick = { oeffneUrl(ctx, keySeite()) }) { Text("API-Key holen") }
                    TextButton(onClick = { oeffne("einstellungen") }) { Text("Dann in den Einstellungen einfügen →") }
                }
            }

            if (!aktiv) item {
                Karte("E100: Zugriff auf Benachrichtigungen fehlt") {
                    Text("AI Snip braucht diesen Zugriff, um Nachrichten zu sammeln.")
                    Text(
                        "Ist der Schalter grau (Android 16)? Tippe auf „App-Info“, dann oben rechts auf ⋮ und " +
                            "wähle „Eingeschränkte Einstellungen zulassen“. Danach erneut „Zugriff freigeben“.",
                        style = MaterialTheme.typography.bodySmall
                    )
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        Button(onClick = {
                            ctx.startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
                        }) { Text("Zugriff freigeben") }
                        OutlinedButton(onClick = {
                            ctx.startActivity(
                                Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${ctx.packageName}"))
                            )
                        }) { Text("App-Info") }
                    }
                }
            }

            item {
                Karte {
                    Text("Zeitraum", style = MaterialTheme.typography.labelLarge)
                    Chips(
                        listOf(
                            "anzahl" to "Letzte ${Einst.maxNachrichten}",
                            "heute" to "Heute",
                            "seit" to "Seit letztem Mal"
                        ),
                        Einst.zeitfilter
                    ) { Einst.zeitfilter = it }
                    Button(
                        onClick = {
                            val pr = Einst.profile()
                            when {
                                pr.isEmpty() -> fehler = "Kein Profil vorhanden – lege eins in den Einstellungen an."
                                pr.size == 1 -> starte(pr[0])
                                else -> auswahl = true
                            }
                        },
                        enabled = !laeuft,
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        if (laeuft) {
                            CircularProgressIndicator(Modifier.size(18.dp), strokeWidth = 2.dp)
                            Spacer(Modifier.width(8.dp))
                            Text(warteText("Wird zusammengefasst …"))
                        } else {
                            Text(if (neuGesamt > 0) "$neuGesamt neue zusammenfassen" else "Zusammenfassen")
                        }
                    }
                    Text("Fasst nur ungelesene Nachrichten zusammen – immer kurz.", style = MaterialTheme.typography.bodySmall)
                }
            }

            if (keineNeuen) item {
                Karte("Keine neuen Nachrichten") {
                    Text("Alles ist schon gelesen bzw. zusammengefasst.")
                    OutlinedButton(onClick = { (letztes ?: Einst.standard())?.let { starte(it, alles = true) } }, enabled = !laeuft) {
                        Text("Trotzdem alles zusammenfassen")
                    }
                }
            }

            val f = fehler
            if (f != null) item {
                Card(
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.errorContainer),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                        Text(f, color = MaterialTheme.colorScheme.onErrorContainer)
                        Text(
                            "Details: Einstellungen → Entwickler-Bereich",
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onErrorContainer
                        )
                        val lp = letztes
                        if (lp != null) {
                            TextButton(onClick = { starte(lp) }) { Text("↻ Erneut versuchen") }
                        }
                    }
                }
            }

            val e = ergebnis
            if (e != null) item {
                // Einklappbar wie die anderen Karten – der Zustand bleibt gespeichert
                val offen = Einst.chatZfOffen
                Card(modifier = Modifier.fillMaxWidth()) {
                    Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            modifier = Modifier.fillMaxWidth().clickable { Einst.chatZfOffen = !offen }
                        ) {
                            Column(Modifier.weight(1f)) {
                                Text(if (e.anzahl == 0) "Letzte Zusammenfassung" else "Zusammenfassung", style = MaterialTheme.typography.titleMedium)
                                if (!offen) {
                                    Text(
                                        vorschauZeile(e.text),
                                        style = MaterialTheme.typography.bodySmall, maxLines = 2, overflow = TextOverflow.Ellipsis
                                    )
                                }
                            }
                            VorleseKnopf(e.text)
                            Klappknopf(offen)
                        }
                        Aufklappen(offen) {
                            Formatiert(e.text)
                            Text(
                                when {
                                    e.anzahl == 0 -> "Aus dem Speicher (kostenlos)"
                                    e.ausCache -> "${e.anzahl} Nachrichten · aus Cache (kostenlos)"
                                    else -> "${e.anzahl} Nachrichten · ${e.tokensIn + e.tokensOut} Tokens · ca. ${"%.4f".format(e.kosten)} $" + e.herkunft
                                },
                                style = MaterialTheme.typography.bodySmall
                            )
                            TextAktionen(e.text)
                        }
                    }
                }
            }

            item(key = "kopf_alt") {
                Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.padding(top = 8.dp)) {
                    Text(
                        "Gesammelte Nachrichten (${sichtbar.size})" + if (neuGesamt > 0) " · ● $neuGesamt neu" else "",
                        style = MaterialTheme.typography.titleMedium,
                        modifier = Modifier.weight(1f)
                    )
                    if (neuGesamt > 0) TextButton(onClick = {
                        Gelesen.markiere(ctx, nachrichten)
                        nachrichten.groupBy { it.app }.forEach { (app, l) -> ChatPflege.gelesen(ctx, app, null, l.first().pkg) }
                    }) { Text("Alle als gelesen") }
                }
            }
            if (nachrichten.isEmpty()) item(key = "leer") {
                LeerHinweis("Noch ganz ruhig hier", "Nachrichten erscheinen, sobald neue Benachrichtigungen eintreffen.")
            } else item(key = "tipp_wisch") {
                Text("Tipp: nach rechts wischen = löschen (Chat oder ganze App, Profilbilder bleiben). 🗑 oben 1 Sekunde halten = alles löschen.", style = MaterialTheme.typography.bodySmall)
            }
            eintraege.forEach { en ->
                when (en.art) {
                    "app" -> {
                        val t = appGruppen.first { it.first == en.app }
                        val inhalt: @Composable (Modifier) -> Unit = { mod ->
                            WischWeg(
                                onWeg = { loeschen(t.second, "Alle ${en.app}-Chats gelöscht") },
                                text = "Alle ${en.app}-Chats löschen",
                                modifier = mod
                            ) { AppKopf(en.app, t.second, t.third) }
                        }
                        // Offene Messenger-Gruppe: Kopf läuft oben mit
                        if (ChatZustand.appOffen(en.app)) stickyHeader(key = en.key) { inhalt(Modifier) }
                        else item(key = en.key) { inhalt(Modifier.animateItem()) }
                    }
                    "zu" -> {
                        val c = en.chat!!
                        item(key = en.key) {
                            WischWeg(
                                onWeg = { loeschen(listOf(c), "„${c.second.first().chat}“ gelöscht") },
                                text = "Chat & Fotos löschen",
                                modifier = Modifier.animateItem().padding(start = 10.dp)
                            ) { ChatKarte(c.first, c.second, fmt) }
                        }
                    }
                    "kopf" -> {
                        val c = en.chat!!
                        // Mitlaufende Kopfzeile: bleibt oben stehen, ▲ klappt jederzeit zu
                        stickyHeader(key = en.key) {
                            Box(Modifier.padding(start = 10.dp)) { ChatKarte(c.first, c.second, fmt, teil = "kopf", einklappen = einklappen) }
                        }
                    }
                    "inhalt" -> {
                        val c = en.chat!!
                        item(key = en.key) {
                            Box(
                                Modifier
                                    .animateItem(
                                        fadeInSpec = androidx.compose.animation.core.tween(250),
                                        placementSpec = androidx.compose.animation.core.tween(
                                            250, easing = androidx.compose.animation.core.FastOutSlowInEasing
                                        ),
                                        fadeOutSpec = androidx.compose.animation.core.tween(200)
                                    )
                                    .padding(start = 10.dp)
                            ) {
                                ChatKarte(c.first, c.second, fmt, teil = "inhalt", einklappen = einklappen, naechster = naechster)
                            }
                        }
                    }
                }
            }
        }
        if (aktivChat != null) {
            val k = aktivChat.first
            // Sprungknöpfe: Anfang / Ende des offenen Chats
            Column(
                Modifier
                    .align(Alignment.BottomEnd)
                    .padding(end = 10.dp, bottom = with(dichteL) { leisteHoehe.toDp() } + 10.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                androidx.compose.material3.SmallFloatingActionButton(onClick = {
                    scope.launch {
                        val i = eintraege.indexOfFirst { it.key == "inhalt:$k" }
                        if (i >= 0) listState.animateScrollToItem(oben + i)
                    }
                }) { Text("⤒", style = MaterialTheme.typography.titleLarge) }
                androidx.compose.material3.SmallFloatingActionButton(onClick = {
                    scope.launch {
                        val i = eintraege.indexOfFirst { it.key == "inhalt:$k" }
                        if (i < 0) return@launch
                        listState.scrollToItem(oben + i)
                        kotlinx.coroutines.delay(50)
                        val info = listState.layoutInfo
                        val item = info.visibleItemsInfo.firstOrNull { it.index == oben + i }
                        if (item != null) {
                            val sicht = info.viewportSize.height - info.beforeContentPadding - info.afterContentPadding
                            listState.animateScrollToItem(oben + i, (item.size - sicht).coerceAtLeast(0))
                        }
                    }
                }) { Text("⤓", style = MaterialTheme.typography.titleLarge) }
            }
            Box(
                Modifier
                    .align(Alignment.BottomCenter)
                    .onSizeChanged { leisteHoehe = it.height }
            ) {
                ChatKarte(k, aktivChat.second, fmt, teil = "leiste", einklappen = einklappen, naechster = naechster, leisteMax = leisteMax, knoepfe = leisteKnoepfe)
            }
        }
        Belohnung(belohnung)
        }
        }
    }

    if (auswahl) {
        val std = Einst.standard()?.id
        AlertDialog(
            onDismissRequest = { auswahl = false },
            title = { Text("Profil wählen") },
            text = {
                Column(Modifier.verticalScroll(rememberScrollState())) {
                    Einst.profile().forEach { p ->
                        TextButton(
                            onClick = {
                                auswahl = false
                                starte(p)
                            },
                            modifier = Modifier.fillMaxWidth()
                        ) { Text(if (p.id == std) "★ ${p.name}" else p.name) }
                    }
                }
            },
            confirmButton = {},
            dismissButton = { TextButton(onClick = { auswahl = false }) { Text("Abbrechen") } }
        )
    }
}

@Composable
fun ZustimmungScreen() {
    Surface(color = Color.Transparent, contentColor = textFarbe()) {
        Column(
            Modifier
                .fillMaxSize()
                .systemBarsPadding()
                .verticalScroll(rememberScrollState())
                .padding(24.dp),
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            Text("Willkommen bei AI Snip", style = MaterialTheme.typography.headlineMedium)
            Karte("Bevor es losgeht") {
                Text("• AI Snip liest Benachrichtigungen der Apps, die du auswählst, und speichert sie nur auf diesem Handy.")
                Text("• Beim Zusammenfassen werden die Nachrichtentexte an den gewählten KI-Anbieter (OpenAI oder Google) gesendet.")
                Text("• Darin stehen auch Nachrichten anderer Personen. Nutze die App verantwortungsvoll.")
                Text("• Die Kosten der KI-Anbieter trägt der Inhaber des API-Keys.")
            }
            Button(onClick = { Einst.zugestimmt = true }, modifier = Modifier.fillMaxWidth()) {
                Text("Verstanden und zustimmen")
            }
        }
    }
}

@Composable
fun SperrScreen(onZurueck: () -> Unit = {}, onEntsperren: () -> Unit) {
    LaunchedEffect(Unit) { onEntsperren() }
    BackHandler { onZurueck() }
    Surface(color = MaterialTheme.colorScheme.background, contentColor = MaterialTheme.colorScheme.onBackground) {
        Column(
            Modifier
                .fillMaxSize()
                .systemBarsPadding()
                .padding(24.dp),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Icon(Icons.Default.Lock, contentDescription = null, modifier = Modifier.size(64.dp))
            Spacer(Modifier.size(16.dp))
            Text("AI Snip ist gesperrt", style = MaterialTheme.typography.titleLarge)
            Spacer(Modifier.size(16.dp))
            Button(onClick = onEntsperren) { Text("Entsperren") }
        }
    }
}

/** Merkt sich offene Chats/Messenger-Gruppen und was beim Öffnen noch ungelesen war. */
object ChatZustand {
    val offen = androidx.compose.runtime.mutableStateMapOf<String, Boolean>()
    /** Abstand der Trennlinie „x ungelesene Nachrichten“ vom oberen Rand des Chat-Inhalts (Pixel). */
    val trennY = mutableMapOf<String, Float>()
    /** Oberer Rand des Chat-Inhalts (Pixel, gleiche Messung wie [trennY]). */
    val inhaltY = mutableMapOf<String, Float>()
    /** Höhe der mitlaufenden Kopfzeile (Pixel). */
    var kopfHoehe = 0
    /** Gelesen-Marke vor dem Aufklappen – zeigt im offenen Chat, was neu war, und fasst nur das zusammen. */
    val vorher = mutableMapOf<String, Long>()
    /** Nach Einklappen / „Nächster ungelesener“: Ziel, zu dem die Liste springt. */
    var springen by androidx.compose.runtime.mutableStateOf<String?>(null)
    /** Chat, dessen Antwort-Leiste unten angezeigt wird. */
    var aktiv by androidx.compose.runtime.mutableStateOf<String?>(null)

    /** Offene Messenger-Gruppen (bleiben gespeichert). */
    fun appOffen(app: String): Boolean = app in Einst.offeneApps.split('\u0001')

    fun setzeAppOffen(app: String, auf: Boolean) {
        val l = Einst.offeneApps.split('\u0001').filter { it.isNotBlank() }.toMutableSet()
        if (auf) l += app else l -= app
        Einst.offeneApps = l.joinToString("\u0001")
    }
}

/** Erste aussagekräftige Zeile einer Zusammenfassung (für den eingeklappten Zustand). */
fun vorschauZeile(text: String): String =
    text.lines().map { it.replace(Regex("[#*>]"), "").trim() }
        .firstOrNull { it.isNotBlank() && !it.equals("Auf einen Blick", ignoreCase = true) } ?: ""

/** Runder Auf-/Zuklapp-Knopf. */
@Composable
fun Klappknopf(offen: Boolean) {
    Box(
        Modifier
            .size(38.dp)
            .clip(CircleShape)
            .background(MaterialTheme.colorScheme.primary),
        contentAlignment = Alignment.Center
    ) {
        KlappPfeil(offen, MaterialTheme.colorScheme.onPrimary)
    }
}

/** Heller Hintergrund für Ungelesenes. */
@Composable
private fun hellFarbe() = MaterialTheme.colorScheme.primary.copy(alpha = 0.10f)
    .compositeOver(Color.White.copy(alpha = 0.12f).compositeOver(MaterialTheme.colorScheme.surfaceContainerHighest))

/** Kopf einer Messenger-Gruppe (WhatsApp, Discord …): hell, solange darin ein Chat ungelesen ist. */
@Composable
fun AppKopf(app: String, chats: List<Pair<String, List<Msg>>>, neu: Int) {
    val ctx = LocalContext.current
    val offen = ChatZustand.appOffen(app)
    val hell = neu > 0
    val akzent = MaterialTheme.colorScheme.primary
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .then(if (!hell && !offen) Modifier.alpha(0.7f) else Modifier)
            .then(if (hell) Modifier.border(2.dp, akzent, RoundedCornerShape(12.dp)) else Modifier),
        colors = if (hell) CardDefaults.cardColors(containerColor = hellFarbe()) else CardDefaults.cardColors()
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            modifier = Modifier
                .fillMaxWidth()
                .clickable { ChatZustand.setzeAppOffen(app, !offen) }
                .padding(12.dp)
        ) {
            Box(
                Modifier.size(40.dp).clip(RoundedCornerShape(10.dp)).background(quellFarbe(app)),
                contentAlignment = Alignment.Center
            ) { Text(app.take(1).uppercase(), color = Color.White, fontWeight = FontWeight.Bold) }
            Spacer(Modifier.width(10.dp))
            Column(Modifier.weight(1f)) {
                Text(app, style = MaterialTheme.typography.titleMedium, fontWeight = if (hell) FontWeight.ExtraBold else FontWeight.Bold)
                Text(
                    "${chats.size} Chat" + (if (chats.size == 1) "" else "s") + " · ${chats.sumOf { it.second.size }} Nachr.",
                    style = MaterialTheme.typography.labelMedium
                )
            }
            if (hell) {
                Abzeichen("● $neu neu", akzent, MaterialTheme.colorScheme.onPrimary)
                Spacer(Modifier.width(6.dp))
            }
            if (offen && hell) {
                TextButton(onClick = {
                    Gelesen.markiere(ctx, chats.flatMap { it.second })
                    ChatPflege.gelesen(ctx, app, null, chats.firstOrNull()?.second?.firstOrNull()?.pkg)
                }) { Text("Gelesen") }
            }
            Klappknopf(offen)
        }
    }
}

/**
 * Chat-Karte. [teil]: "ganz" = zugeklappte Karte, "kopf" = mitlaufende Kopfzeile eines offenen Chats,
 * "inhalt" = Nachrichten, Antworten, Zusammenfassung und die Knöpfe ▲ Einklappen / Nächster ungelesener ▶.
 */
@Composable
fun ChatKarte(
    schluessel: String,
    liste: List<Msg>,
    fmt: SimpleDateFormat,
    teil: String = "ganz",
    einklappen: (String) -> Unit = {},
    naechster: (String) -> Unit = {},
    leisteMax: androidx.compose.ui.unit.Dp = 400.dp,
    knoepfe: Boolean = true
) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val neueste = liste.first()
    val avatar = liste.firstOrNull { it.avatar.isNotBlank() && it.sender != "Ich" }?.avatar ?: ""
    val neu = Gelesen.anzahl(ctx, liste)
    // Was beim Aufklappen neu war (bleibt im offenen Chat markiert)
    val marke = ChatZustand.vorher[schluessel] ?: Gelesen.bis(ctx, schluessel)
    val neuSeit = liste.filter { it.ts > marke && it.sender != "Ich" }
    val fotos = liste.filter { it.bild.isNotBlank() && File(it.bild).exists() }
    var ergebnis by remember(schluessel) { mutableStateOf<Ergebnis?>(null) }
    var laeuft by remember(schluessel) { mutableStateOf(false) }
    var fehler by remember(schluessel) { mutableStateOf<String?>(null) }
    var gross by remember { mutableStateOf<String?>(null) }

    fun oeffnen() {
        // Aufklappen = gelesen; die alte Marke zeigt im Chat weiter, was neu war
        ChatZustand.vorher[schluessel] = Gelesen.bis(ctx, schluessel)
        Gelesen.markiere(ctx, liste)
        ChatPflege.gelesen(ctx, liste)
        ChatZustand.offen[schluessel] = true
        ChatZustand.aktiv = schluessel
        ChatZustand.trennY.remove(schluessel)
        ChatZustand.inhaltY.remove(schluessel)
        // Neue Nachrichten da: direkt zur Trennlinie springen, sonst zum Anfang des Chats
        ChatZustand.springen = if (neu > 0) "neu:$schluessel" else "kopf:$schluessel"
    }

    /** Waren beim Öffnen neue Nachrichten da, werden nur diese zusammengefasst – sonst der ganze Chat. */
    fun zusammenfassen() {
        val p = Einst.standard() ?: return
        val auswahl = neuSeit.ifEmpty { liste }
        scope.launch {
            laeuft = true
            fehler = null
            try {
                ergebnis = Ai.zusammenfassen(ctx, p, auswahl)
                Gelesen.markiere(ctx, liste)
            } catch (e: Exception) {
                fehler = if (e is AiFehler) "${e.code}: ${e.message}" else "E999: ${e.javaClass.simpleName}"
                DevLog.log(if (e is AiFehler) e.code else "E999", "Chat-Zusammenfassung", e)
            } finally {
                laeuft = false
            }
        }
    }

    // Feste Leiste unten: Antworten & Aktionen – immer erreichbar, egal wie lang der Chat ist
    if (teil == "leiste") {
        androidx.compose.material3.Surface(
            shape = RoundedCornerShape(topStart = 16.dp, topEnd = 16.dp),
            color = MaterialTheme.colorScheme.surfaceContainerHigh,
            tonalElevation = 3.dp,
            shadowElevation = 10.dp,
            modifier = Modifier.fillMaxWidth()
        ) {
            Column(
                Modifier
                    .animateContentSize(androidx.compose.animation.core.tween(220))
                    .heightIn(max = leisteMax)
                    .verticalScroll(rememberScrollState())
                    .padding(horizontal = 10.dp, vertical = 8.dp),
                verticalArrangement = Arrangement.spacedBy(6.dp)
            ) {
                AntwortBereich(schluessel, liste, knoepfe = knoepfe) {
                    LeistenKnopf(
                        "📝",
                        when {
                            laeuft -> "…"
                            neuSeit.isNotEmpty() -> "Neue (${neuSeit.size})"
                            else -> "Zusammenf."
                        },
                        aktiv = !laeuft
                    ) { zusammenfassen() }
                    LeistenKnopf("▲", "Zu") { einklappen(schluessel) }
                    LeistenKnopf("▶", "Nächster", hervor = true, gewicht = 1.2f) { naechster(schluessel) }
                }
                val f = fehler
                if (f != null) Text(f, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
            }
        }
        val e = ergebnis
        if (e != null) {
            AlertDialog(
                onDismissRequest = { ergebnis = null },
                title = {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("Zusammenfassung: " + neueste.chat, maxLines = 1, overflow = TextOverflow.Ellipsis, modifier = Modifier.weight(1f))
                        VorleseKnopf(e.text, "Chat: " + neueste.chat)
                    }
                },
                text = {
                    Column(Modifier.verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Formatiert(e.text)
                        Text(
                            if (e.ausCache) "Aus Cache (kostenlos)" else "${e.tokensIn + e.tokensOut} Tokens · ca. ${"%.4f".format(e.kosten)} $" + e.herkunft,
                            style = MaterialTheme.typography.bodySmall
                        )
                        TextAktionen(e.text, "Chat: " + neueste.chat)
                    }
                },
                confirmButton = { TextButton(onClick = { ergebnis = null }) { Text("Schließen") } }
            )
        }
        return
    }

    val hell = teil == "ganz" && neu > 0
    val akzent = MaterialTheme.colorScheme.primary
    val form = when (teil) {
        "kopf" -> RoundedCornerShape(topStart = 12.dp, topEnd = 12.dp)
        "inhalt" -> RoundedCornerShape(bottomStart = 12.dp, bottomEnd = 12.dp)
        else -> RoundedCornerShape(12.dp)
    }
    Card(
        shape = form,
        modifier = Modifier
            .fillMaxWidth()
            .onGloballyPositioned { c ->
                if (teil == "inhalt") ChatZustand.inhaltY[schluessel] = c.positionInRoot().y
                if (teil == "kopf") ChatZustand.kopfHoehe = c.size.height
            }
            // Gelesene Chats (zugeklappt) treten zurück
            .then(if (teil == "ganz" && neu == 0) Modifier.alpha(0.6f) else Modifier)
            .then(if (hell) Modifier.border(2.dp, akzent, form) else Modifier),
        colors = if (hell) CardDefaults.cardColors(containerColor = hellFarbe()) else CardDefaults.cardColors()
    ) {
        Column(
            Modifier
                .then(if (hell) Modifier.drawBehind { drawRect(akzent, size = androidx.compose.ui.geometry.Size(6.dp.toPx(), size.height)) } else Modifier)
                .padding(start = if (hell) 16.dp else 12.dp, end = 12.dp, top = if (teil == "inhalt") 0.dp else 12.dp, bottom = 12.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            if (teil != "inhalt") {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    modifier = Modifier
                        .fillMaxWidth()
                        .clickable { if (teil == "kopf") einklappen(schluessel) else oeffnen() }
                ) {
                    Box(
                        Modifier
                            .size(42.dp)
                            .clip(CircleShape)
                            .background(quellFarbe(neueste.chat)),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(neueste.chat.take(1).uppercase(), color = Color.White, fontWeight = FontWeight.Bold)
                        if (avatar.isNotBlank()) {
                            AsyncImage(
                                model = File(avatar), contentDescription = null, contentScale = ContentScale.Crop,
                                modifier = Modifier.fillMaxSize()
                            )
                        }
                    }
                    Spacer(Modifier.width(10.dp))
                    Column(Modifier.weight(1f)) {
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Text(
                                neueste.chat, style = MaterialTheme.typography.titleMedium,
                                fontWeight = if (hell) FontWeight.ExtraBold else FontWeight.Bold,
                                maxLines = 1, overflow = TextOverflow.Ellipsis, modifier = Modifier.weight(1f, fill = false)
                            )
                            if (hell) Abzeichen("● $neu neu", akzent, MaterialTheme.colorScheme.onPrimary)
                            // ↩ = direkt antworten möglich, 💬 = Antwort über den Messenger
                            Text(if (Antworten.direkt.containsKey(schluessel)) "↩" else "💬", style = MaterialTheme.typography.labelLarge)
                        }
                        Text(
                            "${liste.size} Nachr. · ${fmt.format(Date(neueste.ts))}",
                            style = MaterialTheme.typography.labelSmall
                        )
                        if (teil == "ganz") {
                            Text(
                                (if (neueste.sender != neueste.chat) neueste.sender + ": " else "") + neueste.text,
                                style = MaterialTheme.typography.bodyMedium, maxLines = 1, overflow = TextOverflow.Ellipsis,
                                fontWeight = if (hell) FontWeight.SemiBold else FontWeight.Normal
                            )
                        }
                    }
                    Klappknopf(teil == "kopf")
                }
            }
            // Fotos auch im zugeklappten Zustand
            if (teil == "ganz" && fotos.isNotEmpty()) {
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) {
                    fotos.take(4).forEach { m ->
                        AsyncImage(
                            model = File(m.bild), contentDescription = "Foto", contentScale = ContentScale.Crop,
                            modifier = Modifier
                                .size(64.dp)
                                .clip(RoundedCornerShape(10.dp))
                                .clickable { gross = m.bild }
                        )
                    }
                    if (fotos.size > 4) Text("+${fotos.size - 4}", style = MaterialTheme.typography.labelLarge)
                }
            }
            if (teil == "inhalt") {
                val gruppe = liste.map { it.sender }.distinct().size > 1
                val ersteNeue = neuSeit.minByOrNull { it.ts }?.id
                // Nur die letzten 20 (mindestens alle neuen) – ältere auf Wunsch
                var anzahl by remember(schluessel) { mutableStateOf(maxOf(20, neuSeit.size + 3)) }
                if (liste.size > anzahl) {
                    TextButton(onClick = { anzahl += 30 }) {
                        Text("⤒ ${minOf(30, liste.size - anzahl)} ältere anzeigen (${liste.size - anzahl} insgesamt)")
                    }
                }
                if (ChatZustand.aktiv != schluessel) {
                    TextButton(onClick = { ChatZustand.aktiv = schluessel }) { Text("↩ Hier antworten") }
                }
                liste.take(anzahl).reversed().forEach { m ->
                    // Trennlinie wie bei WhatsApp vor der ersten neuen Nachricht
                    if (m.id == ersteNeue) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            // Lage der Trennlinie im Chat merken – beim Aufklappen springt die Liste genau dorthin
                            modifier = Modifier.onGloballyPositioned { c ->
                                ChatZustand.trennY[schluessel] = c.positionInRoot().y
                            }
                        ) {
                            HorizontalDivider(Modifier.weight(1f), color = akzent)
                            Text(
                                (if (Einst.dekoTrenner) "  ✦ " else "  ") + "${neuSeit.size} ungelesene Nachricht" +
                                    (if (neuSeit.size == 1) "" else "en") + (if (Einst.dekoTrenner) " ✦  " else "  "),
                                style = MaterialTheme.typography.labelMedium, color = akzent
                            )
                            HorizontalDivider(Modifier.weight(1f), color = akzent)
                        }
                    }
                    val ich = m.sender == "Ich"
                    val istNeu = neuSeit.any { it.id == m.id }
                    Column(
                        Modifier.fillMaxWidth(),
                        horizontalAlignment = if (ich) Alignment.End else Alignment.Start
                    ) {
                        Column(
                            Modifier
                                .fillMaxWidth(0.85f)
                                .clip(RoundedCornerShape(14.dp))
                                .background(
                                    when {
                                        ich -> MaterialTheme.colorScheme.primaryContainer
                                        istNeu -> akzent.copy(alpha = 0.22f).compositeOver(MaterialTheme.colorScheme.surfaceVariant)
                                        else -> MaterialTheme.colorScheme.surfaceVariant
                                    }
                                )
                                .padding(10.dp),
                            verticalArrangement = Arrangement.spacedBy(4.dp)
                        ) {
                            if (gruppe && !ich) {
                                Text(m.sender, style = MaterialTheme.typography.labelLarge, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.primary)
                            }
                            if (m.bild.isNotBlank() && File(m.bild).exists()) {
                                AsyncImage(
                                    model = File(m.bild), contentDescription = "Foto", contentScale = ContentScale.Crop,
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .height(170.dp)
                                        .clip(RoundedCornerShape(10.dp))
                                        .clickable { gross = m.bild }
                                )
                            }
                            val ohneBild = m.bild.isBlank() || !File(m.bild).exists()
                            val istVideo = VIDEO_TEXT.containsMatchIn(m.text)
                            if (ohneBild && (istVideo || FOTO_TEXT.containsMatchIn(m.text))) {
                                // WhatsApp liefert das Foto/Video nicht mit → Kachel öffnet den Chat im Messenger
                                androidx.compose.material3.Surface(
                                    shape = RoundedCornerShape(10.dp),
                                    color = MaterialTheme.colorScheme.secondaryContainer,
                                    modifier = Modifier.fillMaxWidth().clickable {
                                        val meldung = Antworten.ueberMessenger(ctx, schluessel, "", m.pkg, null)
                                        if (meldung.isNotBlank()) android.widget.Toast.makeText(ctx, meldung, android.widget.Toast.LENGTH_SHORT).show()
                                    }
                                ) {
                                    Text(
                                        (if (istVideo) "🎬 Video" else "📷 Foto") + " – im Messenger ansehen ›",
                                        style = MaterialTheme.typography.labelLarge,
                                        modifier = Modifier.padding(horizontal = 12.dp, vertical = 14.dp)
                                    )
                                }
                            }
                            if (m.text != "📷 Foto" || m.bild.isBlank()) {
                                Text(m.text, style = MaterialTheme.typography.bodyLarge, fontWeight = if (istNeu) FontWeight.SemiBold else FontWeight.Medium)
                            }
                            Text(fmt.format(Date(m.ts)), style = MaterialTheme.typography.labelMedium)
                        }
                    }
                }
            }
        }
    }
    val g = gross
    if (g != null) BildVollbild(File(g).toURI().toString(), neueste.chat) { gross = null }
}

/** Ein Eintrag der Chat-Liste: Messenger-Kopf, zugeklappter Chat, Kopfzeile oder Inhalt eines offenen Chats. */
data class ChatEintrag(val key: String, val art: String, val app: String, val chat: Pair<String, List<Msg>>? = null)
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Updater.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Updater.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.Settings
import android.widget.Toast
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.core.content.FileProvider
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.File
import java.net.HttpURLConnection
import java.net.URL

/** [tag] z. B. v1.6.42, [apk] Direktlink zur APK, [neues] Text „Was ist neu“. */
data class UpdateInfo(val version: String, val url: String, val tag: String = "", val apk: String = "", val neues: String = "")

object Updater {
    suspend fun pruefe(): UpdateInfo? = withContext(Dispatchers.IO) {
        val repo = BuildConfig.REPO
        if (repo.isBlank()) return@withContext null
        try {
            val con = URL("https://api.github.com/repos/$repo/releases/latest").openConnection() as HttpURLConnection
            con.connectTimeout = 10_000
            con.readTimeout = 10_000
            con.setRequestProperty("Accept", "application/vnd.github+json")
            val code = con.responseCode
            if (code != 200) {
                DevLog.log("E500", "Update-Prüfung: HTTP $code")
                return@withContext null
            }
            val j = JSONObject(con.inputStream.bufferedReader().use { it.readText() })
            con.disconnect()
            val tag = j.optString("tag_name")
            val nr = tag.substringAfterLast('.').toIntOrNull() ?: return@withContext null
            val name = j.optString("name").removePrefix("AI Snip").trim().ifBlank { tag.removePrefix("v") }
            var apk = ""
            j.optJSONArray("assets")?.let { liste ->
                for (i in 0 until liste.length()) {
                    val a = liste.getJSONObject(i)
                    if (a.optString("name").endsWith(".apk", ignoreCase = true)) {
                        apk = a.optString("browser_download_url")
                        break
                    }
                }
            }
            if (nr > BuildConfig.VERSION_CODE) UpdateInfo(name, j.optString("html_url"), tag, apk, j.optString("body").trim()) else null
        } catch (e: Exception) {
            DevLog.log("E500", "Update-Prüfung fehlgeschlagen", e)
            null
        }
    }

    /** Lädt die APK in den App-Speicher. [fortschritt] bekommt 0..1. */
    suspend fun laden(ctx: Context, url: String, fortschritt: (Float) -> Unit): File = withContext(Dispatchers.IO) {
        val ordner = File(ctx.cacheDir, "update").apply { mkdirs() }
        ordner.listFiles()?.forEach { it.delete() }
        val ziel = File(ordner, "AI-Snip-Update.apk")
        val con = URL(url).openConnection() as HttpURLConnection
        try {
            con.connectTimeout = 15_000
            con.readTimeout = 60_000
            con.instanceFollowRedirects = true
            val code = con.responseCode
            if (code !in 200..299) throw AiFehler("E501", "Download fehlgeschlagen (HTTP $code)")
            val gesamt = con.contentLengthLong
            var geladen = 0L
            con.inputStream.use { ein ->
                ziel.outputStream().use { aus ->
                    val puffer = ByteArray(64 * 1024)
                    while (true) {
                        val n = ein.read(puffer)
                        if (n < 0) break
                        aus.write(puffer, 0, n)
                        geladen += n
                        if (gesamt > 0) fortschritt(geladen.toFloat() / gesamt)
                    }
                }
            }
            ziel
        } finally {
            con.disconnect()
        }
    }

    /** Öffnet die Android-Installation. Gibt false zurück, wenn erst die Erlaubnis nötig ist. */
    fun installieren(ctx: Context, apk: File): Boolean {
        if (!ctx.packageManager.canRequestPackageInstalls()) {
            Toast.makeText(ctx, "Bitte „Apps aus dieser Quelle installieren“ für AI Snip erlauben – danach nochmal auf Installieren tippen.", Toast.LENGTH_LONG).show()
            ctx.startActivity(
                Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + ctx.packageName))
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
            return false
        }
        val uri = FileProvider.getUriForFile(ctx, "com.mishkarockheart.aisnip.dateien", apk)
        ctx.startActivity(
            Intent(Intent.ACTION_VIEW).setDataAndType(uri, "application/vnd.android.package-archive")
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
        )
        return true
    }
}

/** Gemeinsamer Update-Zustand für die Leiste oben in allen Bereichen. */
object UpdateStand {
    var info by mutableStateOf<UpdateInfo?>(null)
    var fortschritt by mutableFloatStateOf(-1f)
    var datei: File? = null
    private var zuletzt = 0L

    /** Prüft höchstens alle 15 Minuten (beim Start und immer, wenn die App wieder nach vorne kommt). */
    suspend fun pruefen(erzwingen: Boolean = false) {
        val jetzt = System.currentTimeMillis()
        if (!erzwingen && jetzt - zuletzt < 15 * 60_000L) return
        zuletzt = jetzt
        Updater.pruefe()?.let { info = it }
    }

    fun sichtbar(): Boolean {
        val u = info ?: return false
        return u.tag.isEmpty() || u.tag != Einst.updateWeg
    }
}

/** Kompakte Update-Leiste. Erscheint oben in allen Bereichen, bis installiert oder weggewischt. */
@Composable
fun UpdateLeiste() {
    val u = UpdateStand.info ?: return
    if (!UpdateStand.sichtbar()) return
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var neuesOffen by remember { mutableStateOf(false) }
    val laed = UpdateStand.fortschritt >= 0f

    fun installieren() {
        val vorhanden = UpdateStand.datei
        if (vorhanden != null && vorhanden.exists()) {
            Updater.installieren(ctx, vorhanden)
            return
        }
        if (u.apk.isBlank()) {
            oeffneUrl(ctx, u.url)
            return
        }
        scope.launch {
            UpdateStand.fortschritt = 0f
            try {
                val f = Updater.laden(ctx, u.apk) { p -> UpdateStand.fortschritt = p }
                UpdateStand.datei = f
                UpdateStand.fortschritt = -1f
                Updater.installieren(ctx, f)
            } catch (e: Exception) {
                UpdateStand.fortschritt = -1f
                DevLog.log("E501", "Update-Download fehlgeschlagen", e)
                Toast.makeText(ctx, "E501: Download fehlgeschlagen – die Release-Seite wird geöffnet", Toast.LENGTH_LONG).show()
                oeffneUrl(ctx, u.url)
            }
        }
    }

    Surface(
        color = MaterialTheme.colorScheme.primaryContainer,
        contentColor = MaterialTheme.colorScheme.onPrimaryContainer,
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(start = 14.dp, end = 4.dp, top = 2.dp, bottom = 4.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(
                    "⬆ Update ${u.version} verfügbar",
                    fontWeight = FontWeight.Bold,
                    style = MaterialTheme.typography.labelLarge,
                    maxLines = 1, overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.weight(1f)
                )
                if (u.neues.isNotBlank()) {
                    TextButton(onClick = { neuesOffen = !neuesOffen }) { Text(if (neuesOffen) "Neu ▴" else "Neu ▾") }
                }
                TextButton(onClick = { installieren() }, enabled = !laed) {
                    Text(if (laed) "${(UpdateStand.fortschritt * 100).toInt()} %" else "Installieren")
                }
                IconButton(onClick = { Einst.updateWeg = u.tag }, modifier = Modifier.size(36.dp)) {
                    Icon(Icons.Default.Close, contentDescription = "Ausblenden", modifier = Modifier.size(18.dp))
                }
            }
            if (laed) {
                LinearProgressIndicator(
                    progress = { UpdateStand.fortschritt.coerceIn(0f, 1f) },
                    modifier = Modifier.fillMaxWidth().padding(end = 10.dp, bottom = 4.dp)
                )
            }
            AnimatedVisibility(neuesOffen) {
                Column(
                    Modifier
                        .heightIn(max = 260.dp)
                        .verticalScroll(rememberScrollState())
                        .padding(end = 10.dp, bottom = 6.dp),
                    verticalArrangement = Arrangement.spacedBy(2.dp)
                ) {
                    Text(Md.ohneVerweise(u.neues.replace(Regex("(?m)^#+\\s*"), "").replace("**", "")), style = MaterialTheme.typography.bodySmall)
                }
            }
        }
    }
}


/** Prüft alle 6 Stunden im Hintergrund und meldet eine neue Version per Benachrichtigung. */
class UpdateWorker(ctx: Context, params: androidx.work.WorkerParameters) : androidx.work.CoroutineWorker(ctx, params) {
    override suspend fun doWork(): Result {
        try {
            val u = Updater.pruefe() ?: return Result.success()
            UpdateStand.info = u
            val kennung = u.tag.ifBlank { u.version }
            if (kennung == Einst.updateGemeldet || kennung == Einst.updateWeg) return Result.success()
            val ctx = applicationContext
            if (android.os.Build.VERSION.SDK_INT >= 33 &&
                androidx.core.content.ContextCompat.checkSelfPermission(ctx, android.Manifest.permission.POST_NOTIFICATIONS) !=
                android.content.pm.PackageManager.PERMISSION_GRANTED
            ) return Result.success()
            val nm = androidx.core.app.NotificationManagerCompat.from(ctx)
            nm.createNotificationChannel(
                androidx.core.app.NotificationChannelCompat.Builder("update", androidx.core.app.NotificationManagerCompat.IMPORTANCE_DEFAULT)
                    .setName("Updates").build()
            )
            val i = android.content.Intent(ctx, MainActivity::class.java).addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
            val pi = android.app.PendingIntent.getActivity(ctx, 1600, i, android.app.PendingIntent.FLAG_IMMUTABLE or android.app.PendingIntent.FLAG_UPDATE_CURRENT)
            try {
                nm.notify(
                    1600,
                    androidx.core.app.NotificationCompat.Builder(ctx, "update")
                        .setSmallIcon(R.drawable.ic_tile)
                        .setContentTitle("⬆ AI Snip ${u.version} verfügbar")
                        .setContentText("Antippen – oben in der App auf „Installieren“.")
                        .setContentIntent(pi)
                        .setAutoCancel(true)
                        .build()
                )
                Einst.updateGemeldet = kennung
            } catch (_: SecurityException) {
            }
        } catch (e: Exception) {
            DevLog.log("E610", "Update-Prüfung im Hintergrund fehlgeschlagen", e)
        }
        return Result.success()
    }

    companion object {
        fun planen(ctx: Context) {
            try {
                val req = androidx.work.PeriodicWorkRequestBuilder<UpdateWorker>(6, java.util.concurrent.TimeUnit.HOURS)
                    .setConstraints(androidx.work.Constraints.Builder().setRequiredNetworkType(androidx.work.NetworkType.CONNECTED).build())
                    .build()
                androidx.work.WorkManager.getInstance(ctx)
                    .enqueueUniquePeriodicWork("aisnip_update", androidx.work.ExistingPeriodicWorkPolicy.KEEP, req)
            } catch (e: Exception) {
                DevLog.log("E610", "Update-Prüfung nicht planbar", e)
            }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/VideoAnsicht.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/VideoAnsicht.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.net.Uri
import android.view.SurfaceHolder
import android.view.SurfaceView
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.net.URL
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.shape.RoundedCornerShape

data class VideoFund(val url: String, val youtube: Boolean, val titel: String = "", val bild: String = "")

/** Sucht die eigentliche Videodatei einer Seite und merkt sich den Zustand der Video-Ansicht. */
object Video {
    /** Titel/Bild des zuletzt angetippten Videos (für Benachrichtigung und Sperrbildschirm). */
    var titel = ""
    var bild = ""
    /** Video-Ansicht ist gerade zu sehen (nur dann Bild-in-Bild beim Verlassen). */
    var sichtbar = false
    var pip by mutableStateOf(false)
    /** Gefundene Videodatei je Seite – zum Weiterspielen nach ✕ ohne neue Suche. */
    val quellen = mutableMapOf<String, String>()

    fun auswahl(titel: String, bild: String) {
        this.titel = titel
        this.bild = bild
    }

    private fun istYoutube(u: String) = Regex("(^|\\.|//)(youtube\\.com|youtu\\.be|youtube-nocookie\\.com)/", RegexOption.IGNORE_CASE).containsMatchIn(u)

    private fun youtubeLink(u: String): String {
        Regex("(?:embed/|v=|youtu\\.be/|shorts/)([\\w-]{11})").find(u)?.let { return "https://www.youtube.com/watch?v=" + it.groupValues[1] }
        return u
    }

    private fun aufraeumen(u: String): String = u
        .replace("\\/", "/")
        .replace("\\u002F", "/", ignoreCase = true)
        .replace("\\u0026", "&", ignoreCase = true)
        .replace("&amp;", "&")
        .trim()

    private fun absolut(basis: String, u: String): String = try {
        URL(URL(basis), if (u.startsWith("//")) "https:$u" else u).toString()
    } catch (_: Exception) {
        u
    }

    /** Liefert die abspielbare Adresse (mp4/m3u8) oder einen YouTube-Link. Blockiert – im Hintergrund aufrufen. */
    fun finde(seite: String): VideoFund? {
        val f = findeRoh(seite) ?: return null
        if (!f.youtube) VideoQuellen.merken(seite, f.url)
        return f
    }

    private fun meta(html: String, eig: String): String =
        (Regex("<meta[^>]+(?:property|name)=[\"']$eig[\"'][^>]*content=[\"']([^\"']+)", RegexOption.IGNORE_CASE).find(html)
            ?: Regex("<meta[^>]+content=[\"']([^\"']+)[\"'][^>]*(?:property|name)=[\"']$eig[\"']", RegexOption.IGNORE_CASE).find(html))
            ?.groupValues?.get(1)?.replace("&amp;", "&")?.replace("&#039;", "'")?.replace("&quot;", "\"")?.trim() ?: ""

    /** Erste abspielbare Adresse aus einem Text (JSON/JS) – HLS bevorzugt (mehrere Auflösungen wählbar). */
    private fun streamAus(text: String): String? {
        val t = aufraeumen(text)
        val links = videoLinks(t)
        return links.firstOrNull { it.contains(".m3u8", true) } ?: links.firstOrNull()
    }

    /** Alle Video-Adressen (mp4/m3u8) in einem Text – ganze Adressen, auch „…,.mp4.csmil/master.m3u8“. */
    private fun videoLinks(t: String): List<String> =
        Regex("(?:https?:)?(?:\\\\?/){2}[^\"'\\s<>()]+", RegexOption.IGNORE_CASE).findAll(t)
            .map { aufraeumen(it.value).trimEnd(',', ';', '\\') }
            .map { if (it.startsWith("//")) "https:$it" else it }
            .filter { Regex("\\.(m3u8|mp4)(\\?|#|$)", RegexOption.IGNORE_CASE).containsMatchIn(it) }
            .distinct().toList()

    /** Kennung eines Videos ohne Qualitätsangabe – gleiche Videos in mehreren Auflösungen ergeben dieselbe Kennung. */
    private fun stamm(u: String): String {
        val datei = u.substringBefore('?').substringAfterLast('/').substringBeforeLast('.').lowercase()
        val ids = Regex("\\d{5,}").findAll(datei).map { it.value }.toList()
            .ifEmpty { Regex("\\d{5,}").findAll(u.substringBefore('?').substringBeforeLast('/')).map { it.value }.toList().takeLast(1) }
        if (ids.isNotEmpty()) return ids.first()
        return datei.replace(
            Regex("(^|[_.-])(\\d{3,4}p?|\\d{3,4}x\\d{3,4}|\\d+k|[a-z]|webs|webm|webl|webxl|webxxl|hd|sd|hq|lq|mn|ml|hi|lo|master|index|playlist|ard|zdf)(?=[_.-]|$)"),
            ""
        )
    }

    private fun findeRoh(seite: String): VideoFund? {
        if (istYoutube(seite)) return VideoFund(youtubeLink(seite), true)
        if (Regex("\\.(mp4|m3u8|webm|mp3)(\\?|$)", RegexOption.IGNORE_CASE).containsMatchIn(seite)) return VideoFund(seite, false)
        val (adresse, rohHtml) = Net.get(seite, "E487")
        val html = rohHtml.replace("&quot;", "\"").replace("&#34;", "\"").replace("&#039;", "'").replace("&#39;", "'")
        val titel = meta(rohHtml, "og:title")
        val bild = meta(rohHtml, "og:image").let { if (it.isBlank()) it else absolut(adresse, it) }

        fun pruefe(kandidat: String?): VideoFund? {
            if (kandidat.isNullOrBlank()) return null
            val u = absolut(adresse, aufraeumen(kandidat))
            if (istYoutube(u)) return VideoFund(youtubeLink(u), true)
            if (Regex("\\.(mp4|m3u8|webm)(\\?|$|#)", RegexOption.IGNORE_CASE).containsMatchIn(u)) return VideoFund(u, false, titel, bild)
            return null
        }

        // 0a. WDR: Der Player lädt seine Daten aus einer eigenen Datei (mediaObj) – nur so kommt der richtige Clip
        val wdr = Regex("['\"]mediaObj['\"]\\s*:\\s*\\{\\s*['\"]url['\"]\\s*:\\s*['\"]([^'\"]+)['\"]").find(html)?.groupValues?.get(1)
            ?: Regex("(?:https?:)?//deviceids-medp[^'\"\\s<>]+?\\.js").find(html)?.value
        if (wdr != null) {
            try {
                val js = Net.get(absolut(adresse, aufraeumen(wdr)), "E487", geduldig = false).second
                val dflt = Regex("\"dflt\"\\s*:\\s*\\{[^}]*?\"videoURL\"\\s*:\\s*\"([^\"]+)\"").find(js)?.groupValues?.get(1)
                (pruefe(dflt) ?: pruefe(streamAus(js)))?.let { return it }
            } catch (e: Exception) {
                DevLog.log("E487", "WDR-Playerdaten nicht ladbar", e)
            }
        }
        // 0b. ARD-Mediathek: Daten über die Mediathek-Schnittstelle
        if (Regex("(^|\\.)ardmediathek\\.de$").containsMatchIn(android.net.Uri.parse(adresse).host ?: "")) {
            val id = android.net.Uri.parse(adresse).pathSegments.lastOrNull { it.isNotBlank() }
            if (id != null && id.length >= 10) {
                try {
                    val api = Net.get("https://api.ardmediathek.de/page-gateway/pages/ard/item/$id?embedded=true&mcV6=true", "E487", geduldig = false).second
                    pruefe(streamAus(api))?.let { return it }
                } catch (e: Exception) {
                    DevLog.log("E487", "ARD-Mediathek-Daten nicht ladbar", e)
                }
            }
        }
        // 0c. tagesschau, sportschau & Co.: erster Player der Seite (data-v / data-ts_component)
        Regex("data-(?:v|ts_component|config)=\"([^\"]{40,})\"").findAll(rohHtml).forEach { m ->
            val inhalt = m.groupValues[1].replace("&quot;", "\"").replace("&#34;", "\"").replace("&amp;", "&")
            pruefe(streamAus(inhalt))?.let { return it }
        }

        // 1. Meta-Angaben der Seite
        for (eig in listOf("og:video:secure_url", "og:video:url", "og:video", "twitter:player:stream")) {
            pruefe(meta(rohHtml, eig).ifBlank { null })?.let { return it }
        }
        // 2. Strukturierte Daten (JSON-LD)
        Regex("\"contentUrl\"\\s*:\\s*\"([^\"]+)\"").findAll(html).forEach { m -> pruefe(m.groupValues[1])?.let { return it } }
        // 3. <video>/<source>-Elemente
        Regex("<(?:video|source)[^>]+src=[\"']([^\"']+)", RegexOption.IGNORE_CASE).findAll(html).forEach { m -> pruefe(m.groupValues[1])?.let { return it } }
        // 4. Irgendein Videolink im Quelltext – nur wenn eindeutig (sonst lieber Browser als ein falsches Video)
        val links = videoLinks(html)
        if (links.map { stamm(it) }.filter { it.length >= 3 }.distinct().size > 1) {
            DevLog.log("E487", "Mehrere verschiedene Videos auf $adresse – öffne lieber im Browser")
            throw AiFehler("E483", "Auf der Seite sind mehrere Videos – unklar, welches gemeint ist.")
        }
        val mp4 = links.filter { it.contains(".mp4", ignoreCase = true) }
        // Bei mehreren Qualitäten: HLS (wählbar) oder eine mittlere mp4
        val wahl = links.firstOrNull { it.contains(".m3u8", true) }
            ?: mp4.firstOrNull { Regex("webl|webm\\b|_960|_1280|720|hd", RegexOption.IGNORE_CASE).containsMatchIn(it) }
            ?: mp4.firstOrNull()
        pruefe(wahl)?.let { return it }
        // 5. Eingebettetes YouTube-Video
        Regex("youtube(?:-nocookie)?\\.com/embed/([\\w-]{11})").find(html)?.let {
            return VideoFund("https://www.youtube.com/watch?v=" + it.groupValues[1], true)
        }
        return null
    }

    /** Öffnet ein YouTube-Video in der YouTube-App (sonst im Browser). */
    fun youtube(ctx: Context, url: String) {
        try {
            ctx.startActivity(
                Intent(Intent.ACTION_VIEW, Uri.parse(url)).setPackage("com.google.android.youtube")
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            )
        } catch (_: Exception) {
            oeffneUrl(ctx, url)
        }
    }
}

/** Merkt sich, welche Seite welchen Stream abspielt – zwei Karten mit demselben Video werden so zusammengelegt. */
object VideoQuellen {
    private fun sp() = App.ctx.getSharedPreferences("videoquelle", Context.MODE_PRIVATE)

    /** Stream ohne Zusätze (Token, Qualität) – zum Vergleichen. */
    fun schluessel(stream: String): String = stream.substringBefore('?').substringBefore('#').lowercase()

    fun merken(seite: String, stream: String) {
        try {
            val p = sp()
            if (p.all.size > 400) p.edit().clear().apply()
            p.edit().putString(seite, schluessel(stream)).apply()
        } catch (_: Exception) {
        }
    }

    fun von(seite: String): String? = try {
        sp().getString(seite, null)
    } catch (_: Exception) {
        null
    }
}

/** Die eigentliche Bildfläche. Mehrere Flächen dürfen gleichzeitig existieren – die neueste zeigt das Bild. */
@Composable
fun VideoFlaeche(modifier: Modifier = Modifier) {
    val verh = (Sprecher.videoBreite.toFloat() / Sprecher.videoHoehe.coerceAtLeast(1)).coerceIn(0.3f, 4f)
    Box(modifier.background(Color.Black), contentAlignment = Alignment.Center) {
        AndroidView(
            factory = { c ->
                SurfaceView(c).apply {
                    holder.addCallback(object : SurfaceHolder.Callback {
                        override fun surfaceCreated(h: SurfaceHolder) = Sprecher.flaecheDa(h.surface)
                        override fun surfaceChanged(h: SurfaceHolder, format: Int, width: Int, height: Int) {}
                        override fun surfaceDestroyed(h: SurfaceHolder) = Sprecher.flaecheWeg(h.surface)
                    })
                }
            },
            modifier = Modifier.aspectRatio(verh)
        )
        if (Sprecher.laedt) CircularProgressIndicator(color = Color.White)
    }
}

@Composable
fun VideoAnsicht(seite: String, onBack: () -> Unit, oeffneEinst: () -> Unit = {}) {
    val ctx = LocalContext.current
    val quer = LocalConfiguration.current.orientation == Configuration.ORIENTATION_LANDSCAPE
    var sucht by remember(seite) { mutableStateOf(!(Sprecher.modus == Modus.VIDEO && Sprecher.videoSeite == seite)) }
    var fehler by remember(seite) { mutableStateOf<String?>(null) }

    LaunchedEffect(seite) {
        if (Sprecher.modus == Modus.VIDEO && Sprecher.videoSeite == seite) {
            sucht = false
            return@LaunchedEffect
        }
        // Schon einmal gefunden: sofort (an der gemerkten Stelle) weiter
        Video.quellen[seite]?.let {
            sucht = false
            Sprecher.videoStart(ctx, seite, it, Video.titel, Video.bild)
            return@LaunchedEffect
        }
        sucht = true
        val fund = try {
            withContext(Dispatchers.IO) { Video.finde(seite) }
        } catch (e: AiFehler) {
            if (e.code == "E483") {
                // Lieber die Seite zeigen als ein falsches Video abspielen
                android.widget.Toast.makeText(ctx, "Mehrere Videos auf der Seite – öffne im Browser", android.widget.Toast.LENGTH_SHORT).show()
                oeffneUrl(ctx, seite)
                onBack()
                return@LaunchedEffect
            }
            fehler = "${e.code}: ${e.message}"
            null
        } catch (e: Exception) {
            fehler = "E487: Seite nicht ladbar (${e.javaClass.simpleName})"
            null
        }
        sucht = false
        when {
            fund == null -> {
                if (fehler == null) fehler = "E487: Auf der Seite wurde kein abspielbares Video gefunden."
                DevLog.log("E487", "Kein Video gefunden: $seite")
            }
            fund.youtube -> {
                Video.youtube(ctx, fund.url)
                onBack()
            }
            else -> {
                Video.quellen[seite] = fund.url
                if (Video.titel.isBlank() || Video.titel == "Video") Video.titel = fund.titel.ifBlank { Video.titel }
                if (Video.bild.isBlank()) Video.bild = fund.bild
                Sprecher.videoStart(ctx, seite, fund.url, Video.titel, Video.bild)
            }
        }
    }

    DisposableEffect(Unit) {
        Video.sichtbar = true
        onDispose {
            Video.sichtbar = false
            Sprecher.leisteAus = false
            // ⛶ hatte die Drehung festgelegt – beim Verlassen wieder frei
            (ctx as? Activity)?.requestedOrientation = android.content.pm.ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED
        }
    }

    // Querformat / Bild-in-Bild: Vollbild ohne Statusleiste
    val vollbild = quer || Video.pip
    val activity = ctx as? Activity
    DisposableEffect(vollbild) {
        val fenster = activity?.window
        val steuerung = fenster?.let { WindowCompat.getInsetsController(it, it.decorView) }
        if (vollbild && steuerung != null) {
            steuerung.systemBarsBehavior = WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            steuerung.hide(WindowInsetsCompat.Type.systemBars())
        }
        onDispose { steuerung?.show(WindowInsetsCompat.Type.systemBars()) }
    }

    val fehlerText = fehler ?: Sprecher.videoFehler.takeIf { Sprecher.videoSeite == seite }
    val laeuft = Sprecher.modus == Modus.VIDEO && Sprecher.videoSeite == seite
    fun starten() {
        val q = Video.quellen[seite] ?: return
        Sprecher.videoStart(ctx, seite, q, Video.titel, Video.bild)
    }

    if (vollbild && fehlerText == null && !sucht) {
        Box(Modifier.fillMaxSize().background(Color.Black)) {
            when {
                Video.pip -> VideoFlaeche(Modifier.fillMaxSize())
                laeuft -> VideoSpieler(
                    Modifier.fillMaxSize(), vollbild = true,
                    onVollbild = { vollbildUmschalten(activity, false) },
                    onKlein = {
                        vollbildUmschalten(activity, false)
                        onBack()
                    },
                    onEinst = oeffneEinst,
                    onBack = onBack
                )
                else -> VideoStartbild(Video.bild, videoFortschritt(ctx, seite), Modifier.fillMaxSize()) { starten() }
            }
        }
        return
    }

    Scaffold(
        containerColor = Color.Transparent,
        contentColor = textFarbe(),
        topBar = {
            TopAppBar(
                title = { Text("Video") },
                colors = leisteFarben(),
                navigationIcon = {
                    IconButton(onClick = onBack) {
                        Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Zurück")
                    }
                }
            )
        }
    ) { pad ->
        Column(
            Modifier
                .fillMaxSize()
                .padding(pad)
                .verticalScroll(rememberScrollState())
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            when {
                sucht -> Laedt("Video wird gesucht …")
                fehlerText != null -> FehlerKarte(fehlerText, null)
                laeuft -> VideoSpieler(
                    Modifier.fillMaxWidth().aspectRatio(16f / 9f).clip(RoundedCornerShape(12.dp)), vollbild = false,
                    onVollbild = { vollbildUmschalten(activity, true) },
                    onKlein = onBack,
                    onEinst = oeffneEinst
                )
                // Nach ✕: Startbild – ▶ spielt an der gemerkten Stelle weiter
                else -> VideoStartbild(
                    Video.bild, videoFortschritt(ctx, seite),
                    Modifier.fillMaxWidth().aspectRatio(16f / 9f).clip(RoundedCornerShape(12.dp))
                ) { starten() }
            }
            Text(
                Sprecher.titel.takeIf { Sprecher.videoSeite == seite && it.isNotBlank() } ?: Video.titel,
                style = titelStil(), fontWeight = FontWeight.Bold
            )
            if (fehlerText != null) {
                Button(onClick = { oeffneUrl(ctx, seite) }) { Text("Im Browser öffnen") }
            } else if (!sucht) {
                Text(
                    "Tippen = Steuerung · Doppeltippen links/rechts = ±10 s · rechts wischen = Lautstärke, links = Helligkeit · " +
                        "gedrückt halten = 2× · nach unten wischen = Mini-Player · ⛶ = Vollbild · ▣ = Bild-im-Bild · ⚙ = Einstellungen.",
                    style = MaterialTheme.typography.bodySmall
                )
            }
            Spacer(Modifier.height(untenFrei() + 40.dp))
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/VideoSpieler.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/VideoSpieler.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Activity
import android.app.PictureInPictureParams
import android.content.Context
import android.content.pm.ActivityInfo
import android.media.AudioManager
import android.util.Rational
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import coil.compose.AsyncImage
import kotlinx.coroutines.delay
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem

/** Bild-in-Bild aus dem Player heraus starten. */
fun pipStarten(activity: Activity?) {
    activity ?: return
    try {
        val w = Sprecher.videoBreite.coerceAtLeast(1)
        val h = Sprecher.videoHoehe.coerceAtLeast(1)
        val verh = (w.toFloat() / h).coerceIn(0.42f, 2.39f)
        val r = if (verh == w.toFloat() / h) Rational(w, h) else Rational((verh * 1000).toInt(), 1000)
        activity.enterPictureInPictureMode(PictureInPictureParams.Builder().setAspectRatio(r).build())
    } catch (e: Exception) {
        DevLog.log("E488", "Bild-in-Bild nicht möglich", e)
    }
}

/** Gespeicherter Fortschritt eines Videos (0..1) – für den Balken auf der Feed-Karte. */
fun videoFortschritt(ctx: Context, seite: String): Float? {
    if (!Einst.videoMerken) return null
    val sp = ctx.getSharedPreferences("videopos", Context.MODE_PRIVATE)
    val pos = sp.getLong(seite.hashCode().toString(), 0L)
    val dauer = sp.getLong("d" + seite.hashCode(), 0L)
    if (pos <= 0L || dauer <= 0L) return null
    return (pos.toFloat() / dauer).coerceIn(0.02f, 1f)
}

/**
 * Player wie bei PipePipe: Steuerung liegt auf dem Video, Gesten (Doppeltippen ±10 s, Wischen für Lautstärke/Helligkeit,
 * Halten = 2×, nach unten wischen = Mini-Player). Alles einzeln abschaltbar unter ⚙.
 */
@Composable
fun VideoSpieler(
    modifier: Modifier,
    vollbild: Boolean,
    onVollbild: () -> Unit,
    onKlein: () -> Unit,
    onEinst: () -> Unit,
    onBack: (() -> Unit)? = null
) {
    val ctx = LocalContext.current
    val activity = ctx as? Activity
    var steuerung by remember { mutableStateOf(true) }
    var beruehrt by remember { mutableLongStateOf(System.currentTimeMillis()) }
    var hinweis by remember { mutableStateOf<String?>(null) }
    var hinweisSeite by remember { mutableIntStateOf(0) } // -1 links, 1 rechts, 0 Mitte
    var hinweisZeit by remember { mutableLongStateOf(0L) }
    var serieSeite by remember { mutableIntStateOf(0) }
    var serieAnzahl by remember { mutableIntStateOf(0) }
    var serieZeit by remember { mutableLongStateOf(0L) }
    var tempoVorher by remember { mutableStateOf<Float?>(null) }
    var ziehMs by remember { mutableStateOf<Float?>(null) }

    fun zeige(text: String, seite: Int) {
        hinweis = text
        hinweisSeite = seite
        hinweisZeit = System.currentTimeMillis()
    }

    fun springen(seite: Int) {
        val jetzt = System.currentTimeMillis()
        serieAnzahl = if (serieSeite == seite && jetzt - serieZeit < 900) serieAnzahl + 1 else 1
        serieSeite = seite
        serieZeit = jetzt
        Sprecher.suche(Sprecher.posMs + seite * 10_000L)
        zeige(if (seite < 0) "⏪ ${serieAnzahl * 10} s" else "${serieAnzahl * 10} s ⏩", seite)
    }

    // Steuerung nach 3 s ausblenden (nicht während Pause oder beim Ziehen)
    LaunchedEffect(steuerung, beruehrt, Sprecher.spricht, ziehMs) {
        if (steuerung && Sprecher.spricht && ziehMs == null) {
            delay(3_000)
            steuerung = false
        }
    }
    LaunchedEffect(hinweisZeit) {
        if (hinweisZeit > 0) {
            delay(800)
            hinweis = null
        }
    }

    Box(modifier.background(Color.Black)) {
        VideoFlaeche(Modifier.fillMaxSize())

        // ---- Gesten ----
        Box(
            Modifier
                .fillMaxSize()
                .pointerInput(Einst.videoDoppeltipp, Einst.videoHalten) {
                    detectTapGestures(
                        onTap = { o ->
                            val seite = if (o.x < size.width / 3f) -1 else if (o.x > size.width * 2f / 3f) 1 else 0
                            // Weiter tippen nach einem Doppeltipp: jeweils weitere 10 s (wie PipePipe)
                            if (Einst.videoDoppeltipp && seite != 0 && seite == serieSeite && System.currentTimeMillis() - serieZeit < 900) {
                                springen(seite)
                            } else {
                                steuerung = !steuerung
                                beruehrt = System.currentTimeMillis()
                            }
                        },
                        onDoubleTap = if (Einst.videoDoppeltipp) { o ->
                            val seite = if (o.x < size.width / 2f) -1 else 1
                            springen(seite)
                        } else null,
                        onLongPress = if (Einst.videoHalten) { _ ->
                            if (Sprecher.spricht && tempoVorher == null) {
                                tempoVorher = Einst.tempo
                                Sprecher.tempoSetzen(ctx, 2f)
                                zeige("2× ⏩⏩", 0)
                            }
                        } else null,
                        onPress = {
                            tryAwaitRelease()
                            tempoVorher?.let {
                                Sprecher.tempoSetzen(ctx, it)
                                tempoVorher = null
                            }
                        }
                    )
                }
                .pointerInput(Einst.videoWischen, Einst.videoRunter) {
                    var art = 0 // -1 Helligkeit, 1 Lautstärke, 2 Mini-Player
                    var summe = 0f
                    detectVerticalDragGestures(
                        onDragStart = { o ->
                            summe = 0f
                            art = when {
                                o.x < size.width / 3f && Einst.videoWischen -> -1
                                o.x > size.width * 2f / 3f && Einst.videoWischen -> 1
                                Einst.videoRunter -> 2
                                else -> 0
                            }
                        },
                        onDragEnd = {
                            if (art == 2 && summe > size.height * 0.25f) onKlein()
                            art = 0
                        },
                        onVerticalDrag = { change, d ->
                            summe += d
                            when (art) {
                                -1 -> {
                                    val w = activity?.window ?: return@detectVerticalDragGestures
                                    val lp = w.attributes
                                    val alt = if (lp.screenBrightness < 0f) 0.5f else lp.screenBrightness
                                    val neu = (alt - d / size.height).coerceIn(0.02f, 1f)
                                    lp.screenBrightness = neu
                                    w.attributes = lp
                                    zeige("☀ ${(neu * 100).toInt()} %", -1)
                                    change.consume()
                                }
                                1 -> {
                                    val am = ctx.getSystemService(Context.AUDIO_SERVICE) as AudioManager
                                    val max = am.getStreamMaxVolume(AudioManager.STREAM_MUSIC)
                                    // Ein Bildschirmdrittel = ganze Lautstärke
                                    val schritte = (-summe / (size.height / 3f) * max).toInt()
                                    if (schritte != 0) {
                                        val neu = (am.getStreamVolume(AudioManager.STREAM_MUSIC) + schritte).coerceIn(0, max)
                                        am.setStreamVolume(AudioManager.STREAM_MUSIC, neu, 0)
                                        summe = 0f
                                        zeige("🔊 $neu / $max", 1)
                                    }
                                    change.consume()
                                }
                                2 -> change.consume()
                            }
                        }
                    )
                }
        )

        if (Sprecher.laedt) CircularProgressIndicator(color = Color.White, modifier = Modifier.align(Alignment.Center))

        // ---- Kurzer Hinweis (⏪ 20 s, 🔊 7/15, 2×) ----
        val h = hinweis
        if (h != null) {
            Surface(
                color = Color.Black.copy(alpha = 0.55f), contentColor = Color.White, shape = RoundedCornerShape(24.dp),
                modifier = Modifier.align(
                    when (hinweisSeite) {
                        -1 -> Alignment.CenterStart
                        1 -> Alignment.CenterEnd
                        else -> Alignment.TopCenter
                    }
                ).padding(24.dp)
            ) { Text(h, fontSize = 18.sp, modifier = Modifier.padding(horizontal = 16.dp, vertical = 8.dp)) }
        }

        // ---- Steuerung auf dem Video ----
        AnimatedVisibility(steuerung || !Sprecher.spricht, enter = fadeIn(), exit = fadeOut(), modifier = Modifier.fillMaxSize()) {
            Box(Modifier.fillMaxSize().background(Color.Black.copy(alpha = 0.40f))) {
                // oben: zurück (Vollbild), Titel, Bild-in-Bild, ⚙
                Row(
                    Modifier.fillMaxWidth().align(Alignment.TopCenter).padding(4.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    if (onBack != null) {
                        IconButton(onClick = onBack) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Zurück", tint = Color.White) }
                    }
                    Text(
                        Sprecher.titel.ifBlank { "Video" }, color = Color.White, maxLines = 1, overflow = TextOverflow.Ellipsis,
                        style = MaterialTheme.typography.labelLarge, modifier = Modifier.weight(1f).padding(start = 8.dp)
                    )
                    QualiKnopf { beruehrt = System.currentTimeMillis() }
                    TextButton(onClick = { pipStarten(activity) }) { Text("▣", color = Color.White, fontSize = 20.sp) }
                    IconButton(onClick = onEinst) { Icon(Icons.Default.Settings, contentDescription = "Player-Einstellungen", tint = Color.White) }
                }
                // Mitte: ⏪ ▶ ⏩
                Row(
                    Modifier.align(Alignment.Center),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(28.dp)
                ) {
                    TextButton(onClick = { Sprecher.zurueck(ctx); beruehrt = System.currentTimeMillis() }) {
                        Text("⏪", color = Color.White, fontSize = 26.sp)
                    }
                    Box(
                        Modifier
                            .size(64.dp)
                            .clip(CircleShape)
                            .background(MaterialTheme.colorScheme.primary)
                            .clickable {
                                if (Sprecher.spricht) Sprecher.pause() else Sprecher.weiter(ctx)
                                beruehrt = System.currentTimeMillis()
                            },
                        contentAlignment = Alignment.Center
                    ) { WiedergabeSymbol(Sprecher.spricht, MaterialTheme.colorScheme.onPrimary) }
                    TextButton(onClick = { Sprecher.vor(ctx); beruehrt = System.currentTimeMillis() }) {
                        Text("⏩", color = Color.White, fontSize = 26.sp)
                    }
                }
                // unten: Zeit, Leiste, Tempo, Vollbild
                Column(Modifier.fillMaxWidth().align(Alignment.BottomCenter).padding(horizontal = 10.dp)) {
                    val dauer = Sprecher.dauerMs.toFloat()
                    if (dauer > 0f) {
                        Slider(
                            value = (ziehMs ?: Sprecher.posMs.toFloat()).coerceIn(0f, dauer),
                            onValueChange = { ziehMs = it; beruehrt = System.currentTimeMillis() },
                            onValueChangeFinished = {
                                ziehMs?.let { Sprecher.suche(it.toLong()) }
                                ziehMs = null
                            },
                            valueRange = 0f..dauer,
                            colors = SliderDefaults.colors(
                                thumbColor = MaterialTheme.colorScheme.primary,
                                activeTrackColor = MaterialTheme.colorScheme.primary,
                                inactiveTrackColor = Color.White.copy(alpha = 0.3f)
                            ),
                            modifier = Modifier.height(28.dp)
                        )
                    }
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(
                            Sprecher.zeit(ziehMs?.toLong() ?: Sprecher.posMs) + " / " + Sprecher.zeit(Sprecher.dauerMs),
                            color = Color.White, style = MaterialTheme.typography.labelMedium
                        )
                        Spacer(Modifier.weight(1f))
                        TextButton(onClick = { Sprecher.tempoSetzen(ctx, Sprecher.naechstesTempo()); beruehrt = System.currentTimeMillis() }) {
                            Text(tempoText(Einst.tempo), color = Color.White)
                        }
                        TextButton(onClick = onVollbild) { Text(if (vollbild) "⛶ ✕" else "⛶", color = Color.White, fontSize = 18.sp) }
                    }
                }
            }
        }
    }
}

/** „HD ▾“: verfügbare Auflösungen des laufenden Videos (Auto + Stufen). */
@Composable
private fun QualiKnopf(beruehrt: () -> Unit) {
    var offen by remember { mutableStateOf(false) }
    val stufen = Sprecher.qualitaeten
    val jetzt = Sprecher.aktuelleP
    val text = when {
        Sprecher.qualitaet > 0 -> qualiName(Sprecher.qualitaet)
        jetzt >= 720 -> "HD"
        jetzt > 0 -> "${jetzt}p"
        else -> "Auto"
    }
    Box {
        TextButton(onClick = { offen = true; beruehrt() }) { Text("$text ▾", color = Color.White) }
        DropdownMenu(expanded = offen, onDismissRequest = { offen = false }) {
            val auto = Sprecher.qualitaet == 0
            DropdownMenuItem(
                text = { Text((if (auto) "✓ " else "") + "Auto" + (if (auto && jetzt > 0) " (${jetzt}p)" else "")) },
                onClick = { Sprecher.qualitaetSetzen(0); offen = false; beruehrt() }
            )
            stufen.forEach { p ->
                DropdownMenuItem(
                    text = { Text((if (Sprecher.qualitaet == p) "✓ " else "") + "${p}p" + (if (p >= 720) " HD" else "")) },
                    onClick = { Sprecher.qualitaetSetzen(p); offen = false; beruehrt() }
                )
            }
            if (stufen.size <= 1) {
                DropdownMenuItem(
                    text = { Text("Diese Seite bietet nur eine Auflösung", style = MaterialTheme.typography.bodySmall) },
                    onClick = { offen = false },
                    enabled = false
                )
            }
        }
    }
}

/** Startbild nach ✕ oder beim erneuten Öffnen: Vorschaubild mit großem ▶ – spielt an der gemerkten Stelle weiter. */
@Composable
fun VideoStartbild(bild: String, fortschritt: Float?, modifier: Modifier, onStart: () -> Unit) {
    Box(modifier.background(Color.Black).clickable { onStart() }, contentAlignment = Alignment.Center) {
        if (bild.isNotBlank()) {
            AsyncImage(model = bild, contentDescription = null, contentScale = ContentScale.Crop, modifier = Modifier.fillMaxSize())
        }
        Box(
            Modifier.size(72.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primary),
            contentAlignment = Alignment.Center
        ) { WiedergabeSymbol(false, MaterialTheme.colorScheme.onPrimary) }
        if (fortschritt != null) {
            Box(Modifier.align(Alignment.BottomStart).fillMaxWidth(fortschritt).height(4.dp).background(Color(0xFFE53935)))
        }
    }
}

/** Mini-Player über den Reitern: kleines Live-Bild, Titel, ⏯, ✕ – Antippen holt das Video groß zurück. */
@Composable
fun MiniPlayer(modifier: Modifier, oeffnen: () -> Unit) {
    val ctx = LocalContext.current
    Surface(
        color = Color(0xF214161C), contentColor = Color.White, shape = RoundedCornerShape(14.dp), shadowElevation = 8.dp,
        modifier = modifier.fillMaxWidth().padding(horizontal = 10.dp, vertical = 6.dp)
    ) {
        Column {
            val dauer = Sprecher.dauerMs
            if (dauer > 0) {
                Box(Modifier.fillMaxWidth().height(2.dp).background(Color.White.copy(alpha = 0.2f))) {
                    Box(
                        Modifier.fillMaxWidth((Sprecher.posMs.toFloat() / dauer).coerceIn(0f, 1f)).fillMaxHeight()
                            .background(MaterialTheme.colorScheme.primary)
                    )
                }
            }
            Row(Modifier.clickable { oeffnen() }.padding(6.dp), verticalAlignment = Alignment.CenterVertically) {
                VideoFlaeche(Modifier.width(112.dp).height(63.dp).clip(RoundedCornerShape(8.dp)))
                Text(
                    Sprecher.titel.ifBlank { "Video" }, maxLines = 2, overflow = TextOverflow.Ellipsis,
                    style = MaterialTheme.typography.labelLarge, modifier = Modifier.weight(1f).padding(horizontal = 10.dp)
                )
                IconButton(onClick = { if (Sprecher.spricht) Sprecher.pause() else Sprecher.weiter(ctx) }) {
                    WiedergabeSymbol(Sprecher.spricht, Color.White)
                }
                IconButton(onClick = { Sprecher.ausklingen(ctx) }) { Icon(Icons.Default.Close, contentDescription = "Beenden", tint = Color.White) }
            }
        }
    }
}

/** Querformat erzwingen (⛶) bzw. zurück ins Hochformat. */
fun vollbildUmschalten(activity: Activity?, an: Boolean) {
    activity?.requestedOrientation =
        if (an) ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE else ActivityInfo.SCREEN_ORIENTATION_PORTRAIT
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Wischen.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Wischen.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.content.Context
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.tween
import androidx.compose.foundation.background
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.SwipeToDismissBox
import androidx.compose.material3.SwipeToDismissBoxValue
import androidx.compose.material3.Text
import androidx.compose.material3.rememberSwipeToDismissBoxState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.foundation.border
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.offset
import androidx.compose.ui.input.pointer.positionChange
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.unit.IntOffset
import androidx.compose.animation.core.spring
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.mutableIntStateOf
import kotlin.math.abs
import kotlin.math.roundToInt
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.lerp
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch

/**
 * Nach rechts wischen = entfernen – absichtlich schwer auszulösen:
 * nur deutlich waagerechte Bewegungen, gelöscht wird erst ab halber Kartenbreite.
 * Sobald die Karte seitlich mitgeht, bekommt sie eine rote Umrandung; der rote Hintergrund
 * ist nur während des Wischens zu sehen. [deckkraft]: 1 = kräftig (Chats), 0.3 = zu 70 % durchsichtig (Feed).
 */
@Composable
fun WischWeg(
    onWeg: () -> Unit,
    text: String,
    modifier: Modifier = Modifier,
    deckkraft: Float = 1f,
    inhalt: @Composable () -> Unit
) {
    val scope = rememberCoroutineScope()
    val versatz = remember { Animatable(0f) }
    var breite by remember { mutableIntStateOf(1) }
    var wischt by remember { mutableStateOf(false) }
    val rot = Color(0xFFC62828)
    val form = RoundedCornerShape(12.dp)
    Box(modifier.onSizeChanged { breite = it.width.coerceAtLeast(1) }) {
        if (versatz.value > 0.5f) {
            Row(
                Modifier
                    .matchParentSize()
                    .clip(form)
                    .background(rot.copy(alpha = deckkraft))
                    .padding(horizontal = 20.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Icon(Icons.Default.Delete, contentDescription = null, tint = Color.White)
                Spacer(Modifier.width(10.dp))
                Text(text, color = Color.White, fontWeight = FontWeight.Bold)
            }
        }
        Box(
            Modifier
                .offset { IntOffset(versatz.value.roundToInt(), 0) }
                .then(if (wischt) Modifier.border(2.dp, Color(0xFFE53935), form) else Modifier)
                .pointerInput(Unit) {
                    awaitEachGesture {
                        val runter = awaitFirstDown(requireUnconsumed = false)
                        val schwelle = viewConfiguration.touchSlop * 1.5f
                        var dx = 0f
                        var dy = 0f
                        var waagerecht = false
                        while (true) {
                            val ereignis = awaitPointerEvent()
                            val c = ereignis.changes.firstOrNull { it.id == runter.id } ?: break
                            if (!c.pressed) break
                            val d = c.positionChange()
                            if (!waagerecht) {
                                if (c.isConsumed) break // z. B. die Liste scrollt schon
                                dx += d.x
                                dy += d.y
                                // Senkrecht oder nach links → Finger gehört dem Scrollen
                                if (abs(dy) > viewConfiguration.touchSlop && abs(dy) * 1.5f > abs(dx)) break
                                if (dx < -viewConfiguration.touchSlop) break
                                // Nur deutlich waagerecht nach rechts startet das Wischen
                                if (dx > schwelle && dx > abs(dy) * 2.5f) {
                                    waagerecht = true
                                    wischt = true
                                    c.consume()
                                }
                            } else {
                                c.consume()
                                val neu = (versatz.value + d.x).coerceAtLeast(0f)
                                scope.launch { versatz.snapTo(neu) }
                            }
                        }
                        if (waagerecht) {
                            if (versatz.value > breite * 0.5f) {
                                scope.launch {
                                    versatz.animateTo(breite.toFloat(), tween(180))
                                    onWeg()
                                }
                            } else {
                                scope.launch {
                                    versatz.animateTo(0f, spring())
                                    wischt = false
                                }
                            }
                        }
                    }
                }
        ) { inhalt() }
    }
}

/** Kurz vibrieren (z. B. nach dem Löschen). */
fun vibrieren(ctx: Context, ms: Long = 60) {
    try {
        val v = (ctx.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager).defaultVibrator
        v.vibrate(VibrationEffect.createOneShot(ms, VibrationEffect.DEFAULT_AMPLITUDE))
    } catch (_: Exception) {
        try {
            @Suppress("DEPRECATION")
            (ctx.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator).vibrate(ms)
        } catch (_: Exception) {
        }
    }
}

/**
 * Mülltonne zum Gedrückthalten: 1 Sekunde halten → Tonne wird rot, dahinter wächst ein roter Punkt
 * und wird immer heller. Danach zurück auf normal, kurz vibrieren und [onLoeschen]. Kurzer Tipp → [onTipp].
 */
@Composable
fun HalteTonne(onLoeschen: () -> Unit, onTipp: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val fortschritt = remember { Animatable(0f) }
    val normal = LocalContentColor.current
    val rot = Color(0xFFE53935)
    Box(
        Modifier
            .size(48.dp)
            .drawBehind {
                val p = fortschritt.value
                if (p > 0f) {
                    drawCircle(
                        color = rot.copy(alpha = 0.25f + 0.55f * p),
                        // Wächst bis auf den doppelten Durchmesser der Tonne
                        radius = size.minDimension * p
                    )
                }
            }
            .pointerInput(Unit) {
                detectTapGestures(
                    onTap = { onTipp() },
                    // Langes Drücken ist kein „Tipp“ – sonst käme nach dem Löschen noch der Hinweis
                    onLongPress = { },
                    onPress = {
                        val lauf = scope.launch {
                            fortschritt.snapTo(0f)
                            fortschritt.animateTo(1f, tween(1_000, easing = LinearEasing))
                            // Sekunde voll: zurück auf normal, vibrieren, löschen
                            vibrieren(ctx)
                            fortschritt.snapTo(0f)
                            onLoeschen()
                        }
                        val losgelassen = tryAwaitRelease()
                        if (lauf.isActive) {
                            lauf.cancel()
                            scope.launch { fortschritt.animateTo(0f, tween(200)) }
                        }
                        if (!losgelassen) scope.launch { fortschritt.snapTo(0f) }
                    }
                )
            },
        contentAlignment = Alignment.Center
    ) {
        Icon(
            Icons.Default.Delete,
            contentDescription = "Alle Chats löschen (1 Sekunde gedrückt halten)",
            tint = lerp(normal, rot, (fortschritt.value * 3f).coerceAtMost(1f))
        )
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_fg.xml")"
cat > 'app/src/main/res/drawable/ic_fg.xml' <<'AISNIP_EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <!-- Sprechblase -->
    <path android:fillColor="#FFFFFFFF"
        android:pathData="M32,33 h34 a7,7 0 0 1 7,7 v19 a7,7 0 0 1 -7,7 h-20 l-9,8 v-8 h-5 a7,7 0 0 1 -7,-7 v-19 a7,7 0 0 1 7,-7 z" />
    <!-- Textzeilen -->
    <path android:fillColor="#FF5B3FD6" android:pathData="M32,43 h26 a2.5,2.5 0 0 1 0,5 h-30 a2.5,2.5 0 0 1 0,-5 z" />
    <path android:fillColor="#FF5B3FD6" android:pathData="M32,52 h16 a2.5,2.5 0 0 1 0,5 h-18 a2.5,2.5 0 0 1 0,-5 z" />
    <!-- Schere: dunkle Kontur -->
    <path android:strokeColor="#FF3F1FB0" android:strokeWidth="7.5" android:strokeLineCap="round"
        android:pathData="M60,69 L80,41 M76,67 L66,39" />
    <!-- Schere: Klingen -->
    <path android:strokeColor="#FFFFB020" android:strokeWidth="4.5" android:strokeLineCap="round"
        android:pathData="M60,69 L80,41 M76,67 L66,39" />
    <!-- Griffe -->
    <path android:strokeColor="#FF3F1FB0" android:strokeWidth="6.5"
        android:pathData="M52,73 a5,5 0 1,0 10,0 a5,5 0 1,0 -10,0 z M72,71 a5,5 0 1,0 10,0 a5,5 0 1,0 -10,0 z" />
    <path android:strokeColor="#FFFFB020" android:strokeWidth="3.5"
        android:pathData="M52,73 a5,5 0 1,0 10,0 a5,5 0 1,0 -10,0 z M72,71 a5,5 0 1,0 10,0 a5,5 0 1,0 -10,0 z" />
    <!-- Drehpunkt -->
    <path android:fillColor="#FF3F1FB0" android:pathData="M68.5,57 a2,2 0 1,0 4,0 a2,2 0 1,0 -4,0 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_hg.xml")"
cat > 'app/src/main/res/drawable/ic_hg.xml' <<'AISNIP_EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:aapt="http://schemas.android.com/aapt"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:pathData="M0,0h108v108h-108z">
        <aapt:attr name="android:fillColor">
            <gradient android:type="linear"
                android:startX="10" android:startY="0" android:endX="98" android:endY="108"
                android:startColor="#FF8A6BFF" android:endColor="#FF3F1FB0" />
        </aapt:attr>
    </path>
    <path android:fillColor="#1AFFFFFF"
        android:pathData="M-10,40 a50,50 0 1,0 100,0 a50,50 0 1,0 -100,0 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_mono.xml")"
cat > 'app/src/main/res/drawable/ic_mono.xml' <<'AISNIP_EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="4.5" android:strokeLineJoin="round"
        android:pathData="M32,33 h34 a7,7 0 0 1 7,7 v19 a7,7 0 0 1 -7,7 h-20 l-9,8 v-8 h-5 a7,7 0 0 1 -7,-7 v-19 a7,7 0 0 1 7,-7 z" />
    <path android:fillColor="#FFFFFFFF" android:pathData="M32,43 h22 a2.5,2.5 0 0 1 0,5 h-26 a2.5,2.5 0 0 1 0,-5 z" />
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="4.5" android:strokeLineCap="round"
        android:pathData="M60,69 L80,41 M76,67 L66,39" />
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="3.5"
        android:pathData="M52,73 a5,5 0 1,0 10,0 a5,5 0 1,0 -10,0 z M72,71 a5,5 0 1,0 10,0 a5,5 0 1,0 -10,0 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_tile.xml")"
cat > 'app/src/main/res/drawable/ic_tile.xml' <<'AISNIP_EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp"
    android:viewportWidth="24" android:viewportHeight="24">
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="1.6" android:strokeLineJoin="round"
        android:pathData="M4,3 h12 a2,2 0 0 1 2,2 v6 a2,2 0 0 1 -2,2 h-7 l-3,3 v-3 h-2 a2,2 0 0 1 -2,-2 v-6 a2,2 0 0 1 2,-2 z" />
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="1.6" android:strokeLineCap="round"
        android:pathData="M13,19 L20,10 M19,19 L15,10" />
    <path android:strokeColor="#FFFFFFFF" android:strokeWidth="1.3"
        android:pathData="M10.5,20 a1.8,1.8 0 1,0 3.6,0 a1.8,1.8 0 1,0 -3.6,0 z M17.5,20 a1.8,1.8 0 1,0 3.6,0 a1.8,1.8 0 1,0 -3.6,0 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/widget_hg.xml")"
cat > 'app/src/main/res/drawable/widget_hg.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <solid android:color="#E6202124" />
    <corners android:radius="20dp" />
</shape>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/layout/widget.xml")"
cat > 'app/src/main/res/layout/widget.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/w_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="@drawable/widget_hg"
    android:orientation="vertical"
    android:padding="12dp">

    <TextView
        android:id="@+id/w_kopf"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="✂ AI Snip · Stichwörter"
        android:textColor="#FFFFFFFF"
        android:textSize="14sp"
        android:textStyle="bold" />

    <TextView
        android:id="@+id/w_chats"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:paddingTop="2dp"
        android:paddingBottom="4dp"
        android:textColor="#FF80CBC4"
        android:textSize="13sp" />

    <TextView
        android:id="@+id/w_leer"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:paddingTop="6dp"
        android:textColor="#CCFFFFFF"
        android:textSize="13sp" />

    <TextView android:id="@+id/w_t1" style="@style/WidgetZeile" />
    <TextView android:id="@+id/w_t2" style="@style/WidgetZeile" />
    <TextView android:id="@+id/w_t3" style="@style/WidgetZeile" />
    <TextView android:id="@+id/w_t4" style="@style/WidgetZeile" />
    <TextView android:id="@+id/w_t5" style="@style/WidgetZeile" />
</LinearLayout>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml")"
cat > 'app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_hg" />
    <foreground android:drawable="@drawable/ic_fg" />
    <monochrome android:drawable="@drawable/ic_mono" />
</adaptive-icon>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/values/strings.xml")"
cat > 'app/src/main/res/values/strings.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="sendehelfer_name">AI Snip Sende-Helfer</string>
    <string name="sendehelfer_beschreibung">Setzt deine in AI Snip geschriebene Antwort im Messenger (WhatsApp, Discord, Telegram, Signal, SMS) ins Eingabefeld und drückt auf Wunsch Senden. Arbeitet nur direkt nachdem du in AI Snip auf Senden getippt hast und nur in den Apps, die du in AI Snip dafür freigegeben hast. Es werden keine Inhalte gespeichert oder weitergegeben.</string>
    <string name="widget_beschreibung">Neueste Schlagzeilen zu deinen Stichwörtern und ungelesene Chats</string>
    <string name="kurz_scannen">Scannen</string>
    <string name="lang_scannen">Foto scannen &amp; zusammenfassen</string>
</resources>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/values/themes.xml")"
cat > 'app/src/main/res/values/themes.xml' <<'AISNIP_EOF'
<resources>
    <color name="ic_bg">#6750A4</color>
    <style name="Theme.AISnip" parent="android:Theme.Material.Light.NoActionBar">
        <item name="android:windowBackground">@android:color/black</item>
    </style>
    <style name="Theme.AISnip.Overlay" parent="android:Theme.Material.Light.NoActionBar">
        <item name="android:windowIsTranslucent">true</item>
        <item name="android:windowBackground">@android:color/transparent</item>
        <item name="android:backgroundDimEnabled">false</item>
        <item name="android:windowAnimationStyle">@android:style/Animation.Translucent</item>
    </style>
    <style name="WidgetZeile">
        <item name="android:layout_width">match_parent</item>
        <item name="android:layout_height">wrap_content</item>
        <item name="android:paddingTop">6dp</item>
        <item name="android:maxLines">2</item>
        <item name="android:ellipsize">end</item>
        <item name="android:textColor">#FFFFFFFF</item>
        <item name="android:textSize">13sp</item>
    </style>
</resources>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/xml/dateien.xml")"
cat > 'app/src/main/res/xml/dateien.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<paths>
    <cache-path name="teilen" path="teilen/" />
    <cache-path name="update" path="update/" />
    <cache-path name="scan" path="scan/" />
</paths>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/xml/sendehelfer.xml")"
cat > 'app/src/main/res/xml/sendehelfer.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<accessibility-service xmlns:android="http://schemas.android.com/apk/res/android"
    android:accessibilityEventTypes="typeWindowStateChanged|typeWindowContentChanged"
    android:accessibilityFeedbackType="feedbackGeneric"
    android:accessibilityFlags="flagReportViewIds|flagRetrieveInteractiveWindows"
    android:canRetrieveWindowContent="true"
    android:description="@string/sendehelfer_beschreibung"
    android:notificationTimeout="100"
    android:packageNames="com.whatsapp,com.whatsapp.w4b,com.discord,org.telegram.messenger,org.thoughtcrime.securesms,com.google.android.apps.messaging,com.samsung.android.messaging" />
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/xml/shortcuts.xml")"
cat > 'app/src/main/res/xml/shortcuts.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<shortcuts xmlns:android="http://schemas.android.com/apk/res/android">
    <shortcut
        android:enabled="true"
        android:icon="@mipmap/ic_launcher"
        android:shortcutId="scannen"
        android:shortcutLongLabel="@string/lang_scannen"
        android:shortcutShortLabel="@string/kurz_scannen">
        <intent
            android:action="android.intent.action.VIEW"
            android:targetClass="com.mishkarockheart.aisnip.MainActivity"
            android:targetPackage="com.mishkarockheart.aisnip">
            <extra
                android:name="seite"
                android:value="scankamera" />
        </intent>
    </shortcut>
</shortcuts>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/xml/snip_widget.xml")"
cat > 'app/src/main/res/xml/snip_widget.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<appwidget-provider xmlns:android="http://schemas.android.com/apk/res/android"
    android:description="@string/widget_beschreibung"
    android:initialLayout="@layout/widget"
    android:minWidth="250dp"
    android:minHeight="140dp"
    android:minResizeWidth="180dp"
    android:minResizeHeight="90dp"
    android:resizeMode="horizontal|vertical"
    android:targetCellWidth="4"
    android:targetCellHeight="3"
    android:updatePeriodMillis="3600000"
    android:widgetCategory="home_screen" />
AISNIP_EOF

mkdir -p "$(dirname "build.gradle.kts")"
cat > 'build.gradle.kts' <<'AISNIP_EOF'
plugins {
    id("com.android.application") version "8.7.3" apply false
    id("org.jetbrains.kotlin.android") version "2.0.21" apply false
    id("org.jetbrains.kotlin.plugin.compose") version "2.0.21" apply false
}
AISNIP_EOF

mkdir -p "$(dirname "gradle.properties")"
cat > 'gradle.properties' <<'AISNIP_EOF'
org.gradle.jvmargs=-Xmx4g -Dfile.encoding=UTF-8
android.useAndroidX=true
android.nonTransitiveRClass=true
kotlin.code.style=official
AISNIP_EOF

mkdir -p "$(dirname "settings.gradle.kts")"
cat > 'settings.gradle.kts' <<'AISNIP_EOF'
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "AISnip"
include(":app")
AISNIP_EOF

echo "Projekt erzeugt: $(find . -type f | wc -l) Dateien"
