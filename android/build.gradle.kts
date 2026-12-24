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
// Some plugins (e.g. connectivity_plus 5) compile against an older Android SDK
// than their dependencies allow. 34 is the minimum those need; smart_auth 2 does
// not compile against 35 or newer.
subprojects {
    afterEvaluate {
        extensions
            .findByType(com.android.build.api.dsl.CommonExtension::class.java)
            ?.let { android ->
                if ((android.compileSdk ?: 0) < 34) android.compileSdk = 34
            }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
