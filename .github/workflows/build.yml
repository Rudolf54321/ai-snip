#!/bin/bash
# AI Snip – erzeugt das komplette Android-Projekt im Ordner "aisnip".
# Entwickelt von Mishka Rockheart. Nicht von Hand bearbeiten nötig.
set -e
rm -rf aisnip
mkdir -p aisnip
cd aisnip

mkdir -p "$(dirname "app/build.gradle.kts")"
cat > 'app/build.gradle.kts' <<'AISNIP_EOF'
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

val runNr = (System.getenv("GITHUB_RUN_NUMBER") ?: "1").toInt()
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
        versionName = "1.0.$runNr"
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
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/AndroidManifest.xml")"
cat > 'app/src/main/AndroidManifest.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.USE_BIOMETRIC" />

    <application
        android:name=".App"
        android:allowBackup="false"
        android:icon="@mipmap/ic_launcher"
        android:label="AI Snip"
        android:supportsRtl="true"
        android:theme="@style/Theme.AISnip">

        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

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

class AiFehler(val code: String, msg: String) : Exception(msg)

data class Ergebnis(
    val text: String,
    val tokensIn: Int,
    val tokensOut: Int,
    val kosten: Double,
    val ausCache: Boolean,
    val anzahl: Int
)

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

    suspend fun zusammenfassen(ctx: Context, profil: Profil): Ergebnis = withContext(Dispatchers.IO) {
        if (!listenerAktiv(ctx)) DevLog.log("E100", "Benachrichtigungs-Zugriff ist nicht aktiv")
        val msgs = auswahl(ctx)
        if (msgs.isEmpty()) throw AiFehler("E400", "Keine Nachrichten im gewählten Zeitraum")

        val oa = Einst.anbieter == "openai"
        val key = if (oa) Einst.keyOpenai else Einst.keyGemini
        if (key.isBlank()) throw AiFehler("E200", "Kein API-Key für ${if (oa) "OpenAI" else "Gemini"} hinterlegt (Einstellungen)")
        val modell = (if (oa) Einst.modellOpenai else Einst.modellGemini).trim()

        val system = profil.anweisung + "\n\nAntworte ausschließlich auf ${Einst.sprache}."
        val fmt = SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY)
        val user = "Fasse diese Nachrichten zusammen:\n\n" + msgs.joinToString("\n") {
            "[${fmt.format(Date(it.ts))}] ${it.app} / ${it.chat} – ${it.sender}: ${it.text}"
        }

        val cacheKey = sha("${Einst.anbieter}|$modell|$system|" + msgs.joinToString(",") { it.id.toString() })
        val c = Einst.cache(profil.id)
        if (c != null && c.first == cacheKey) {
            return@withContext Ergebnis(c.second, 0, 0, 0.0, true, msgs.size)
        }

        if (Einst.limitAn && Einst.ausgabenAktuell() >= Einst.limitBetrag) {
            throw AiFehler("E204", "Monatliches Kostenlimit von ${Einst.limitBetrag} $ erreicht")
        }

        val r = if (oa) openai(key, modell, system, user) else gemini(key, modell, system, user)
        val pin = if (oa) Einst.preisInOa else Einst.preisInGe
        val pout = if (oa) Einst.preisOutOa else Einst.preisOutGe
        val kosten = r.tokensIn / 1_000_000.0 * pin + r.tokensOut / 1_000_000.0 * pout

        Einst.addAusgaben(kosten)
        Einst.setCache(profil.id, cacheKey, r.text)
        Einst.letzteZusammenfassung = msgs.maxOf { it.ts }
        r.copy(kosten = kosten, anzahl = msgs.size)
    }

    private fun openai(key: String, modell: String, system: String, user: String): Ergebnis {
        val body = JSONObject()
            .put("model", modell)
            .put(
                "messages", JSONArray()
                    .put(JSONObject().put("role", "system").put("content", system))
                    .put(JSONObject().put("role", "user").put("content", user))
            )
        val j = post("https://api.openai.com/v1/chat/completions", mapOf("Authorization" to "Bearer $key"), body.toString())
        return try {
            val text = j.getJSONArray("choices").getJSONObject(0).getJSONObject("message").getString("content")
            val u = j.optJSONObject("usage")
            Ergebnis(text.trim(), u?.optInt("prompt_tokens") ?: 0, u?.optInt("completion_tokens") ?: 0, 0.0, false, 0)
        } catch (e: JSONException) {
            throw AiFehler("E207", "Unerwartete Antwort von OpenAI (Felder: ${j.keys().asSequence().joinToString()})")
        }
    }

    private fun gemini(key: String, modell: String, system: String, user: String): Ergebnis {
        val body = JSONObject()
            .put("systemInstruction", JSONObject().put("parts", JSONArray().put(JSONObject().put("text", system))))
            .put(
                "contents", JSONArray().put(
                    JSONObject().put("role", "user").put("parts", JSONArray().put(JSONObject().put("text", user)))
                )
            )
        val j = post(
            "https://generativelanguage.googleapis.com/v1beta/models/$modell:generateContent",
            mapOf("x-goog-api-key" to key), body.toString()
        )
        return try {
            val parts = j.getJSONArray("candidates").getJSONObject(0).getJSONObject("content").getJSONArray("parts")
            val text = (0 until parts.length()).joinToString("") { parts.getJSONObject(it).optString("text") }
            val u = j.optJSONObject("usageMetadata")
            Ergebnis(text.trim(), u?.optInt("promptTokenCount") ?: 0, u?.optInt("candidatesTokenCount") ?: 0, 0.0, false, 0)
        } catch (e: JSONException) {
            throw AiFehler("E207", "Unerwartete Antwort von Gemini, evtl. blockiert (Felder: ${j.keys().asSequence().joinToString()})")
        }
    }

    private fun post(url: String, headers: Map<String, String>, body: String): JSONObject {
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
                    429 -> AiFehler("E202", "Anfragelimit erreicht oder kein Guthaben (HTTP 429)")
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

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/App.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/App.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Application

class App : Application() {
    override fun onCreate() {
        super.onCreate()
        DevLog.init(this)
        Einst.init(this)
        val standard = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { t, e ->
            DevLog.log("E900", "Absturz in Thread ${t.name}", e)
            standard?.uncaughtException(t, e)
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
    val ts: Long
)

data class AppEintrag(val pkg: String, val label: String, val enabled: Boolean)

object Live {
    var rev by mutableIntStateOf(0)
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
        "com.facebook.orca"
    )
}

fun sha(s: String): String =
    MessageDigest.getInstance("SHA-256").digest(s.toByteArray()).joinToString("") { "%02x".format(it) }

class Db private constructor(ctx: Context) : SQLiteOpenHelper(ctx, "aisnip.db", null, 1) {

    companion object {
        @Volatile
        private var inst: Db? = null
        fun get(ctx: Context): Db =
            inst ?: synchronized(this) { inst ?: Db(ctx.applicationContext).also { inst = it } }
    }

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL("CREATE TABLE msg(id INTEGER PRIMARY KEY AUTOINCREMENT, pkg TEXT, app TEXT, chat TEXT, sender TEXT, text TEXT, ts INTEGER, hash TEXT UNIQUE)")
        db.execSQL("CREATE INDEX msg_ts ON msg(ts)")
        db.execSQL("CREATE TABLE apps(pkg TEXT PRIMARY KEY, label TEXT, enabled INTEGER, seen INTEGER)")
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {}

    fun insertMsg(m: Msg, schluessel: String): Boolean {
        val cv = ContentValues().apply {
            put("pkg", m.pkg); put("app", m.app); put("chat", m.chat)
            put("sender", m.sender); put("text", m.text); put("ts", m.ts)
            put("hash", sha(schluessel))
        }
        return writableDatabase.insertWithOnConflict("msg", null, cv, SQLiteDatabase.CONFLICT_IGNORE) != -1L
    }

    fun nachrichten(seit: Long = 0, limit: Int = 5000): List<Msg> {
        val out = mutableListOf<Msg>()
        readableDatabase.rawQuery(
            "SELECT id, pkg, app, chat, sender, text, ts FROM msg WHERE ts >= ? ORDER BY ts DESC LIMIT ?",
            arrayOf(seit.toString(), limit.toString())
        ).use { c ->
            while (c.moveToNext()) {
                out += Msg(c.getLong(0), c.getString(1), c.getString(2), c.getString(3), c.getString(4), c.getString(5), c.getLong(6))
            }
        }
        return out
    }

    fun anzahl(): Int =
        readableDatabase.rawQuery("SELECT COUNT(*) FROM msg", null).use { c -> if (c.moveToFirst()) c.getInt(0) else 0 }

    fun loescheAelter(ts: Long) {
        writableDatabase.delete("msg", "ts < ?", arrayOf(ts.toString()))
    }

    fun loescheChat(pkg: String, chat: String) {
        writableDatabase.delete("msg", "pkg = ? AND chat = ?", arrayOf(pkg, chat))
    }

    fun loescheAlle() {
        writableDatabase.delete("msg", null, null)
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
        if (neu) Live.rev++
    }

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
        appendLine("Anbieter: ${Einst.anbieter} | Modell: ${if (Einst.anbieter == "openai") Einst.modellOpenai else Einst.modellGemini}")
        appendLine("Key OpenAI: ${if (Einst.keyOpenai.isBlank()) "fehlt" else "vorhanden"} | Key Gemini: ${if (Einst.keyGemini.isBlank()) "fehlt" else "vorhanden"}")
        val db = Db.get(ctx)
        appendLine("Nachrichten gespeichert: ${db.anzahl()} | Apps aktiv: ${db.apps().count { it.enabled }}")
        appendLine("Filter: ${Einst.zeitfilter} | Max: ${Einst.maxNachrichten} | Löschfrist: ${Einst.loeschTage} Tage")
        appendLine("Kostenlimit: ${if (Einst.limitAn) "an (${Einst.limitBetrag} $)" else "aus"} | Monat: ${"%.4f".format(Einst.ausgabenAktuell())} $")
        appendLine("Profile: ${Einst.profile().size} | App-Sperre: ${Einst.sperreAn}")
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
    operator fun getValue(t: Any?, p: KProperty<*>): Boolean = Einst.p.getBoolean(k, d)
    operator fun setValue(t: Any?, p: KProperty<*>, v: Boolean) = Einst.put { putBoolean(k, v) }
}

internal class StrP(val k: String, val d: String) {
    operator fun getValue(t: Any?, p: KProperty<*>): String = Einst.p.getString(k, d) ?: d
    operator fun setValue(t: Any?, p: KProperty<*>, v: String) = Einst.put { putString(k, v) }
}

internal class IntP(val k: String, val d: Int) {
    operator fun getValue(t: Any?, p: KProperty<*>): Int = Einst.p.getInt(k, d)
    operator fun setValue(t: Any?, p: KProperty<*>, v: Int) = Einst.put { putInt(k, v) }
}

internal class FloatP(val k: String, val d: Float) {
    operator fun getValue(t: Any?, p: KProperty<*>): Float = Einst.p.getFloat(k, d)
    operator fun setValue(t: Any?, p: KProperty<*>, v: Float) = Einst.put { putFloat(k, v) }
}

internal class LongP(val k: String, val d: Long) {
    operator fun getValue(t: Any?, p: KProperty<*>): Long = Einst.p.getLong(k, d)
    operator fun setValue(t: Any?, p: KProperty<*>, v: Long) = Einst.put { putLong(k, v) }
}

internal class KeyP(val k: String) {
    operator fun getValue(t: Any?, p: KProperty<*>): String = Crypto.dec(Einst.p.getString(k, "") ?: "")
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
    }

    fun put(block: SharedPreferences.Editor.() -> Unit) {
        p.edit().apply(block).apply()
        rev++
    }

    var zugestimmt by BoolP("zugestimmt", false)
    var anbieter by StrP("anbieter", "openai")
    var keyOpenai by KeyP("k_oa")
    var keyGemini by KeyP("k_ge")
    var modellOpenai by StrP("m_oa", "gpt-4o-mini")
    var modellGemini by StrP("m_ge", "gemini-2.5-flash")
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

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Listener.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Listener.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import android.app.Notification
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import androidx.core.app.NotificationCompat

class Listener : NotificationListenerService() {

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

        val db = Db.get(this)
        val label = try {
            packageManager.getApplicationLabel(packageManager.getApplicationInfo(pkg, 0)).toString()
        } catch (_: Exception) {
            pkg
        }
        db.appGesehen(pkg, label, pkg in Bekannt.MESSENGER)
        if (!db.appEnabled(pkg)) return

        val ex = n.extras
        val titel = ex.getCharSequence(Notification.EXTRA_TITLE)?.toString()
        val excl = Einst.ausgeschlossen()
        var neu = false

        val style = NotificationCompat.MessagingStyle.extractMessagingStyleFromNotification(n)
        if (style != null && style.messages.isNotEmpty()) {
            val chat = style.conversationTitle?.toString() ?: titel ?: label
            if ("$pkg|$chat" in excl) return
            for (m in style.messages) {
                val text = m.text?.toString() ?: continue
                val sender = m.person?.name?.toString() ?: "Ich"
                val msg = Msg(pkg = pkg, app = label, chat = chat, sender = sender, text = text, ts = m.timestamp)
                if (db.insertMsg(msg, "$pkg|$chat|$sender|$text|${m.timestamp}")) neu = true
            }
        } else {
            val chat = titel ?: return
            if ("$pkg|$chat" in excl) return
            val text = (ex.getCharSequence(Notification.EXTRA_BIG_TEXT)
                ?: ex.getCharSequence(Notification.EXTRA_TEXT))?.toString() ?: return
            val msg = Msg(pkg = pkg, app = label, chat = chat, sender = chat, text = text, ts = sbn.postTime)
            if (db.insertMsg(msg, "$pkg|$chat|$text|${sbn.postTime / 600_000}")) neu = true
        }

        if (neu) {
            db.loescheAelter(System.currentTimeMillis() - Einst.loeschTage * 86_400_000L)
            Live.rev++
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/MainActivity.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/MainActivity.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.content.Intent
import android.os.Bundle
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricPrompt
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.core.content.ContextCompat
import androidx.fragment.app.FragmentActivity

class MainActivity : FragmentActivity() {

    private var entsperrt by mutableStateOf(false)
    private var schnell by mutableStateOf(false)
    private var weg = 0L

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        entsperrt = !Einst.sperreAn
        schnell = intent?.getBooleanExtra("schnell", false) == true
        setContent {
            AiSnipTheme {
                if (!entsperrt) {
                    SperrScreen { entsperren() }
                } else {
                    AppRoot(schnell) { schnell = false }
                }
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.getBooleanExtra("schnell", false)) schnell = true
    }

    override fun onPause() {
        super.onPause()
        weg = System.currentTimeMillis()
    }

    override fun onResume() {
        super.onResume()
        Live.rev++
        if (Einst.sperreAn && entsperrt && weg > 0 && System.currentTimeMillis() - weg > 30_000) {
            entsperrt = false
        }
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
fun AppRoot(schnell: Boolean, schnellErledigt: () -> Unit) {
    if (!Einst.zugestimmt) {
        ZustimmungScreen()
        return
    }
    var seite by rememberSaveable { mutableStateOf("start") }
    val unterseiten = listOf("profile", "apps", "aussehen", "entwickler", "ueber")
    BackHandler(enabled = seite != "start") {
        seite = if (seite in unterseiten) "einstellungen" else "start"
    }
    val zurEinst = { seite = "einstellungen" }
    when (seite) {
        "einstellungen" -> EinstellungenScreen(onBack = { seite = "start" }, oeffne = { seite = it })
        "profile" -> ProfileScreen(onBack = zurEinst)
        "apps" -> AppsScreen(onBack = zurEinst)
        "aussehen" -> AussehenScreen(onBack = zurEinst)
        "entwickler" -> EntwicklerScreen(onBack = zurEinst)
        "ueber" -> UeberScreen(onBack = zurEinst)
        else -> StartScreen(schnell, schnellErledigt, oeffne = { seite = it })
    }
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

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Theme.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Theme.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.content.Context
import android.content.Intent
import android.graphics.BitmapFactory
import android.net.Uri
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.Card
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

val AKZENTE = listOf(
    0xFF6750A4, 0xFF1E88E5, 0xFF00897B, 0xFF43A047, 0xFFF4511E, 0xFFE53935, 0xFFD81B60, 0xFF546E7A
).map { Color(it) }

val HG_FARBEN = listOf(
    0xFF1A1A2E, 0xFF0F3460, 0xFF2D4059, 0xFF1B4332, 0xFF3D0C11, 0xFF4A148C, 0xFFF5F0E1, 0xFFE3F2FD
).map { Color(it) }

@Composable
fun AiSnipTheme(content: @Composable () -> Unit) {
    val rev = Einst.rev
    val ctx = LocalContext.current
    val dunkel = when (Einst.designModus) {
        "hell" -> false
        "dunkel" -> true
        else -> isSystemInDarkTheme()
    }
    val scheme = if (Einst.dynamisch) {
        if (dunkel) dynamicDarkColorScheme(ctx) else dynamicLightColorScheme(ctx)
    } else {
        val a = AKZENTE[Einst.akzent.coerceIn(AKZENTE.indices)]
        if (dunkel) darkColorScheme(primary = a, secondary = a, tertiary = a)
        else lightColorScheme(primary = a, secondary = a, tertiary = a)
    }
    val d = LocalDensity.current
    CompositionLocalProvider(LocalDensity provides Density(d.density, d.fontScale * Einst.schrift)) {
        MaterialTheme(colorScheme = scheme) {
            Box(Modifier.fillMaxSize()) {
                Hintergrund(scheme, rev)
                content()
            }
        }
    }
}

@Composable
private fun Hintergrund(scheme: ColorScheme, rev: Int) {
    val ctx = LocalContext.current
    val farbe = HG_FARBEN[Einst.hgFarbe.coerceIn(HG_FARBEN.indices)]
    val voll = Modifier.fillMaxSize()
    when (Einst.hgTyp) {
        "farbe" -> Box(voll.background(farbe))
        "verlauf" -> Box(voll.background(Brush.verticalGradient(listOf(farbe, scheme.background))))
        "foto" -> {
            val bmp = remember(Einst.fotoRev) { ladeFoto(ctx) }
            if (bmp != null) {
                Image(
                    bitmap = bmp, contentDescription = null, contentScale = ContentScale.Crop,
                    modifier = voll.blur(Einst.unschaerfe.dp)
                )
            } else {
                Box(voll.background(scheme.background))
            }
        }
        else -> Box(voll.background(scheme.background))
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
fun Seite(titel: String, onBack: () -> Unit, inhalt: @Composable ColumnScope.() -> Unit) {
    Scaffold(
        containerColor = Color.Transparent,
        contentColor = textFarbe(),
        topBar = {
            TopAppBar(
                title = { Text(titel) },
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
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .verticalScroll(rememberScrollState())
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp),
            content = inhalt
        )
    }
}

@Composable
fun Karte(titel: String? = null, inhalt: @Composable ColumnScope.() -> Unit) {
    Card(modifier = Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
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
    Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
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
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiEinst.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiEinst.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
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
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.launch
import java.io.File
import java.util.UUID

@Composable
fun EinstellungenScreen(onBack: () -> Unit, oeffne: (String) -> Unit) {
    val ctx = LocalContext.current
    val rev = Einst.rev
    val anzahl = remember(rev, Live.rev) { Db.get(ctx).anzahl() }
    Seite("Einstellungen", onBack) {
        Karte("KI-Anbieter") {
            Chips(listOf("openai" to "OpenAI (ChatGPT)", "gemini" to "Google Gemini"), Einst.anbieter) {
                Einst.anbieter = it
            }
            val oa = Einst.anbieter == "openai"
            key(oa) {
                Feld("API-Key", if (oa) Einst.keyOpenai else Einst.keyGemini, passwort = true) { v ->
                    if (oa) {
                        Einst.keyOpenai = v
                    } else {
                        Einst.keyGemini = v
                    }
                }
                Feld("Modell", if (oa) Einst.modellOpenai else Einst.modellGemini) { v ->
                    if (oa) {
                        Einst.modellOpenai = v
                    } else {
                        Einst.modellGemini = v
                    }
                }
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Box(Modifier.weight(1f)) {
                        Feld("$ pro 1 Mio. Input", (if (oa) Einst.preisInOa else Einst.preisInGe).toString(), KeyboardType.Decimal) { v ->
                            val f = v.replace(',', '.').toFloatOrNull()
                            if (f != null) {
                                if (oa) {
                                    Einst.preisInOa = f
                                } else {
                                    Einst.preisInGe = f
                                }
                            }
                        }
                    }
                    Box(Modifier.weight(1f)) {
                        Feld("$ pro 1 Mio. Output", (if (oa) Einst.preisOutOa else Einst.preisOutGe).toString(), KeyboardType.Decimal) { v ->
                            val f = v.replace(',', '.').toFloatOrNull()
                            if (f != null) {
                                if (oa) {
                                    Einst.preisOutOa = f
                                } else {
                                    Einst.preisOutGe = f
                                }
                            }
                        }
                    }
                }
            }
            Text(
                if (oa) "Key erstellen auf platform.openai.com (Guthaben nötig, getrennt vom ChatGPT-Abo)."
                else "Key erstellen in Google AI Studio (kostenloses Kontingent möglich).",
                style = MaterialTheme.typography.bodySmall
            )
            TextButton(onClick = {
                oeffneUrl(ctx, if (oa) "https://platform.openai.com/api-keys" else "https://aistudio.google.com/apikey")
            }) { Text("Key-Seite öffnen") }
        }

        Karte("Zusammenfassung") {
            Feld("Max. Nachrichten pro Zusammenfassung", Einst.maxNachrichten.toString(), KeyboardType.Number) { v ->
                val n = v.toIntOrNull()
                if (n != null) Einst.maxNachrichten = n.coerceIn(1, 2000)
            }
            Feld("Antwortsprache", Einst.sprache) { v -> Einst.sprache = v.ifBlank { "Deutsch" } }
        }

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

        Karte("Speicher") {
            Feld("Nachrichten löschen nach (Tagen)", Einst.loeschTage.toString(), KeyboardType.Number) { v ->
                val n = v.toIntOrNull()
                if (n != null) Einst.loeschTage = n.coerceIn(1, 365)
            }
            Text("Gespeicherte Nachrichten: $anzahl", style = MaterialTheme.typography.bodySmall)
        }

        Karte("Sicherheit") {
            Schalter("App-Sperre (Fingerabdruck / PIN)", Einst.sperreAn) { Einst.sperreAn = it }
        }

        Karte {
            MenuPunkt("Profile") { oeffne("profile") }
            HorizontalDivider()
            MenuPunkt("Apps & Chats") { oeffne("apps") }
            HorizontalDivider()
            MenuPunkt("Aussehen") { oeffne("aussehen") }
            HorizontalDivider()
            MenuPunkt("Entwickler-Bereich") { oeffne("entwickler") }
            HorizontalDivider()
            MenuPunkt("Über") { oeffne("ueber") }
        }
    }
}

@Composable
fun ProfileScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    val rev = Einst.rev
    val profile = remember(rev) { Einst.profile() }
    val stdId = remember(rev) { Einst.standard()?.id }
    var bearbeite by remember { mutableStateOf<Profil?>(null) }
    var importOffen by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }

    Seite("Profile", onBack) {
        Text(
            "Die Anweisung wird bei jeder Zusammenfassung mitgeschickt, z. B. deine ChatGPT-Projektanweisungen. " +
                "★ = Standard für die Schnellkachel.",
            style = MaterialTheme.typography.bodySmall
        )
        profile.forEach { p ->
            Karte(if (p.id == stdId) "★ ${p.name}" else p.name) {
                Text(p.anweisung, maxLines = 3, overflow = TextOverflow.Ellipsis, style = MaterialTheme.typography.bodySmall)
                Row {
                    TextButton(onClick = { bearbeite = p }) { Text("Bearbeiten") }
                    if (p.id != stdId) TextButton(onClick = { Einst.standardProfil = p.id }) { Text("Als Standard") }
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
fun AppsScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    val rev = Live.rev + Einst.rev
    val db = Db.get(ctx)
    val apps = remember(rev) { db.apps() }
    val excl = remember(rev) { Einst.ausgeschlossen() }
    Seite("Apps & Chats", onBack) {
        Text(
            "Apps erscheinen hier, sobald sie eine Benachrichtigung geschickt haben. Nur eingeschaltete Apps werden gesammelt. " +
                "Ausgeschlossene Chats werden nicht gespeichert, vorhandene Nachrichten daraus gelöscht.",
            style = MaterialTheme.typography.bodySmall
        )
        if (apps.isEmpty()) Karte { Text("Noch keine Apps erkannt.") }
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
fun AussehenScreen(onBack: () -> Unit) {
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

    Seite("Aussehen", onBack) {
        Karte("Design") {
            Chips(listOf("auto" to "Automatisch", "hell" to "Hell", "dunkel" to "Dunkel"), Einst.designModus) {
                Einst.designModus = it
            }
            Schalter("Farben vom Handy übernehmen (Material You)", Einst.dynamisch) { Einst.dynamisch = it }
            if (!Einst.dynamisch) {
                Text("Akzentfarbe", style = MaterialTheme.typography.labelLarge)
                FarbReihe(AKZENTE, Einst.akzent) { Einst.akzent = it }
            }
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
    "E200" to "Kein API-Key hinterlegt",
    "E201" to "API-Key ungültig",
    "E202" to "Anfragelimit / kein Guthaben",
    "E203" to "Server-Fehler beim KI-Anbieter",
    "E204" to "Eigenes Kostenlimit erreicht",
    "E205" to "Anfrage abgelehnt",
    "E206" to "Modell nicht gefunden",
    "E207" to "Antwort unerwartet / blockiert",
    "E210" to "API-Key nicht entschlüsselbar",
    "E300" to "Keine Internetverbindung",
    "E310" to "Profil-Import fehlgeschlagen",
    "E400" to "Keine Nachrichten im Zeitraum",
    "E500" to "Update-Prüfung fehlgeschlagen",
    "E600" to "Keine Displaysperre für App-Sperre",
    "E601" to "Entsperren abgebrochen",
    "E700" to "Hintergrundbild-Fehler",
    "E800" to "Schnellkachel-Fehler",
    "E801" to "Link nicht zu öffnen",
    "E900" to "App-Absturz",
    "E999" to "Unbekannter Fehler"
)

@Composable
fun EntwicklerScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    var neu by remember { mutableIntStateOf(0) }
    val bericht = remember(neu) { DevLog.bericht(ctx) }
    Seite("Entwickler-Bereich", onBack) {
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
fun UeberScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var loeschenOffen by remember { mutableStateOf(false) }
    var meldung by remember { mutableStateOf<String?>(null) }

    Seite("Über", onBack) {
        Karte {
            Text("AI Snip", style = MaterialTheme.typography.headlineSmall)
            Text("Version ${BuildConfig.VERSION_NAME}")
            Text("Sammelt Nachrichten aus deinen Benachrichtigungen und fasst sie mit KI nach deinen eigenen Anweisungen zusammen.")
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
                    val u = Updater.pruefe()
                    meldung = if (u != null) "Neue Version ${u.version} verfügbar" else "Keine neuere Version gefunden"
                    if (u != null) oeffneUrl(ctx, u.url)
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
            text = { Text("Gelöscht werden alle gesammelten Nachrichten, Zusammenfassungen, das Protokoll und das Hintergrundbild. Profile und Einstellungen bleiben.") },
            confirmButton = {
                TextButton(onClick = {
                    Db.get(ctx).loescheAlle()
                    DevLog.loeschen()
                    Einst.loescheCaches()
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
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/UiStart.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/UiStart.kt' <<'AISNIP_EOF'
@file:OptIn(ExperimentalMaterial3Api::class)

package com.mishkarockheart.aisnip

import android.content.Intent
import android.net.Uri
import android.provider.Settings
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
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
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

@Composable
fun StartScreen(schnell: Boolean, schnellErledigt: () -> Unit, oeffne: (String) -> Unit) {
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    val scope = rememberCoroutineScope()
    val rev = Live.rev + Einst.rev
    val aktiv = remember(rev) { listenerAktiv(ctx) }
    val nachrichten = remember(rev) { Db.get(ctx).nachrichten(limit = 300) }
    var laeuft by remember { mutableStateOf(false) }
    var ergebnis by remember { mutableStateOf<Ergebnis?>(null) }
    var fehler by remember { mutableStateOf<String?>(null) }
    var auswahl by remember { mutableStateOf(false) }
    var update by remember { mutableStateOf<UpdateInfo?>(null) }
    val fmt = remember { SimpleDateFormat("dd.MM. HH:mm", Locale.GERMANY) }

    LaunchedEffect(Unit) { update = Updater.pruefe() }

    fun starte(p: Profil) {
        scope.launch {
            laeuft = true
            fehler = null
            ergebnis = null
            try {
                ergebnis = Ai.zusammenfassen(ctx, p)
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

    LaunchedEffect(schnell) {
        if (schnell) {
            val p = Einst.standard()
            if (p != null) starte(p)
            schnellErledigt()
        }
    }

    Scaffold(
        containerColor = Color.Transparent,
        contentColor = textFarbe(),
        topBar = {
            TopAppBar(
                title = { Text("AI Snip") },
                colors = leisteFarben(),
                actions = {
                    IconButton(onClick = { oeffne("einstellungen") }) {
                        Icon(Icons.Default.Settings, contentDescription = "Einstellungen")
                    }
                }
            )
        }
    ) { pad ->
        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            contentPadding = PaddingValues(
                start = 16.dp, end = 16.dp,
                top = pad.calculateTopPadding() + 4.dp,
                bottom = pad.calculateBottomPadding() + 24.dp
            ),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            val u = update
            if (u != null) item {
                Karte("Update verfügbar: ${u.version}") {
                    Text("Eine neue Version von AI Snip ist bereit.")
                    Button(onClick = { oeffneUrl(ctx, u.url) }) { Text("Herunterladen") }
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
                            Text("Wird zusammengefasst …")
                        } else {
                            Text("Zusammenfassen")
                        }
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
                    }
                }
            }

            val e = ergebnis
            if (e != null) item {
                Karte("Zusammenfassung") {
                    SelectionContainer { Text(e.text) }
                    Text(
                        if (e.ausCache) "${e.anzahl} Nachrichten · aus Cache (kostenlos)"
                        else "${e.anzahl} Nachrichten · ${e.tokensIn + e.tokensOut} Tokens · ca. ${"%.4f".format(e.kosten)} $",
                        style = MaterialTheme.typography.bodySmall
                    )
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        OutlinedButton(onClick = { clip.setText(AnnotatedString(e.text)) }) { Text("Kopieren") }
                        OutlinedButton(onClick = { teilen(ctx, e.text) }) { Text("Teilen") }
                    }
                }
            }

            item {
                Text(
                    "Gesammelte Nachrichten (${nachrichten.size})",
                    style = MaterialTheme.typography.titleMedium,
                    modifier = Modifier.padding(top = 8.dp)
                )
            }
            if (nachrichten.isEmpty()) item {
                Karte { Text("Noch keine Nachrichten. Sie erscheinen, sobald neue Benachrichtigungen eintreffen.") }
            }
            val gruppen = nachrichten.groupBy { "${it.app} · ${it.chat}" }
            gruppen.forEach { (titel, liste) ->
                item(key = titel) {
                    Karte(titel) {
                        liste.take(5).forEach { m ->
                            Text(
                                "${fmt.format(Date(m.ts))}  ${m.sender}: ${m.text}",
                                maxLines = 3,
                                overflow = TextOverflow.Ellipsis,
                                style = MaterialTheme.typography.bodySmall
                            )
                        }
                        if (liste.size > 5) {
                            Text("+ ${liste.size - 5} weitere", style = MaterialTheme.typography.labelSmall)
                        }
                    }
                }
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
fun SperrScreen(onEntsperren: () -> Unit) {
    LaunchedEffect(Unit) { onEntsperren() }
    Surface(color = Color.Transparent, contentColor = textFarbe()) {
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
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/Updater.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/Updater.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL

data class UpdateInfo(val version: String, val url: String)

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
            if (nr > BuildConfig.VERSION_CODE) UpdateInfo(tag.removePrefix("v"), j.optString("html_url")) else null
        } catch (e: Exception) {
            DevLog.log("E500", "Update-Prüfung fehlgeschlagen", e)
            null
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_fg.xml")"
cat > 'app/src/main/res/drawable/ic_fg.xml' <<'AISNIP_EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#FFFFFF"
        android:pathData="M30,34 h48 a6,6 0 0 1 6,6 v26 a6,6 0 0 1 -6,6 h-28 l-12,10 v-10 h-8 a6,6 0 0 1 -6,-6 v-26 a6,6 0 0 1 6,-6 z" />
    <path android:fillColor="#6750A4" android:pathData="M36,45 h36 v5 h-36 z" />
    <path android:fillColor="#6750A4" android:pathData="M36,56 h22 v5 h-22 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_tile.xml")"
cat > 'app/src/main/res/drawable/ic_tile.xml' <<'AISNIP_EOF'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp" android:height="24dp"
    android:viewportWidth="24" android:viewportHeight="24">
    <path android:fillColor="#FFFFFFFF"
        android:pathData="M4,3 h16 a2,2 0 0 1 2,2 v10 a2,2 0 0 1 -2,2 h-9 l-4,4 v-4 h-3 a2,2 0 0 1 -2,-2 v-10 a2,2 0 0 1 2,-2 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml")"
cat > 'app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_bg" />
    <foreground android:drawable="@drawable/ic_fg" />
</adaptive-icon>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/values/themes.xml")"
cat > 'app/src/main/res/values/themes.xml' <<'AISNIP_EOF'
<resources>
    <color name="ic_bg">#6750A4</color>
    <style name="Theme.AISnip" parent="android:Theme.Material.Light.NoActionBar">
        <item name="android:windowBackground">@android:color/black</item>
    </style>
</resources>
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
