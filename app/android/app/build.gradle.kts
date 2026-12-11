import java.io.FileInputStream
import java.util.Base64
import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Options --dart-define et --dart-define-from-file : Flutter les transmet à Gradle
// encodées en base64 et séparées par des virgules.
val dartDefines: Map<String, String> =
    (findProperty("dart-defines") as String?)
        ?.split(",")
        ?.filter { it.isNotBlank() }
        ?.map { String(Base64.getDecoder().decode(it)).split("=", limit = 2) }
        ?.filter { it.size == 2 }
        ?.associate { it[0] to it[1] }
        ?: emptyMap()

// APK à partager (--dart-define=ENV_MARKS=false) : nom « ZAKA » et version sans suffixe.
// Le bandeau « DEV » est retiré côté Dart par la même option (lib/app/flavor.dart).
val envMarks = dartDefines["ENV_MARKS"] != "false"

// Clé d'envoi Play Store (upload key) : android/key.properties, hors dépôt, créé par
// android/creer-cle-envoi.ps1. Sans ce fichier, la version release est signée avec la clé
// de debug : elle s'installe en APK, mais le Play Store la refuse.
val keyProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) FileInputStream(file).use { load(it) }
}
val hasUploadKey = !keyProperties.isEmpty

android {
    namespace = "com.zaka.zaka"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Identifiant définitif une fois l'app publiée sur le Play Store.
        applicationId = "com.zaka.zaka"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Nécessaire depuis AGP 9 pour les resValue des flavors (nom de l'app).
    buildFeatures {
        resValues = true
    }

    // Un seul flavor, pour l'unique projet Firebase zaka-dev-01 (futur projet de production).
    // Son google-services.json est dans src/dev/.
    // Lancer avec : flutter run --flavor dev --dart-define=FLAVOR=dev
    flavorDimensions += "env"
    productFlavors {
        // Pas de suffixe : com.zaka.zaka, en dev comme sur le Play Store.
        create("dev") {
            dimension = "env"
            if (envMarks) versionNameSuffix = "-dev"
            resValue("string", "app_name", if (envMarks) "ZAKA Dev" else "ZAKA")
        }
    }

    signingConfigs {
        if (hasUploadKey) {
            create("upload") {
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            // Clé d'envoi Play Store si android/key.properties existe, sinon clé de debug.
            signingConfig = signingConfigs.getByName(if (hasUploadKey) "upload" else "debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
