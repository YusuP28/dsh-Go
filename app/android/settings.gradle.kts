pluginManagement {
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        // Default: repo resmi, urutan menentukan asal artefak. Mirror Aliyun
        // hanya saat diminta lewat DSH_MAVEN_MIRRORS=1, untuk jaringan yang
        // memblokir repo resmi; saat aktif ia dicoba lebih dulu.
        if (System.getenv("DSH_MAVEN_MIRRORS") == "1") {
            // Mirror resmi Google untuk Maven Central. Didahulukan karena IP
            // runner bersama sering kena 429 dari repo.maven.apache.org.
            maven { url = uri("https://maven-central.storage-download.googleapis.com/maven2/") }
            maven { url = uri("https://maven.aliyun.com/repository/google") }
            maven { url = uri("https://maven.aliyun.com/repository/central") }
            maven { url = uri("https://maven.aliyun.com/repository/gradle-plugin") }
        }
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.5.3" apply false
    id("org.jetbrains.kotlin.android") version "2.4.0" apply false
}

include(":app")
