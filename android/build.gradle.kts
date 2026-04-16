// android/build.gradle.kts

import org.gradle.api.file.Directory

// ✅ Classic buildscript block for Google Services plugin
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // Google Services Gradle plugin with version
        classpath("com.google.gms:google-services:4.4.1")
    }
}

// ✅ Do NOT put any `plugins { ... }` block here.
//    (dev.flutter.flutter-plugin-loader belongs in settings.gradle.kts only)

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
