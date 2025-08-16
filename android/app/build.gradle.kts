
plugins {
    id("com.android.application") version "8.7.3"  // Ajoutez la version ici
    id("org.jetbrains.kotlin.android") version "1.9.22"  // Ajoutez la version ici
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") version "4.4.1"  // Ajoutez la version ici
}
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

