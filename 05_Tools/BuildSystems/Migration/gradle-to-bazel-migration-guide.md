# Gradle to Bazel Migration Guide

Use this playbook when porting Android/Kotlin services from Gradle to Bazel.

## Preparation
- Inventory Gradle plugins, custom tasks, and buildSrc conventions.
- Enable Bazel's Android ruleset (`rules_android`) and Kotlin rules (`rules_kotlin`).
- Export dependency graphs via `./gradlew :app:dependencies --scan` to understand scope.

## Migration steps
1. **Establish WORKSPACE baseline**
   - Mirror Maven repositories via `maven_install`; lock versions via `--experimental_generate_json_trace_profile`.
2. **Translate modules incrementally**
   - Start with leaf modules; create `BUILD.bazel` using `kt_jvm_library`, `android_library`, or `android_binary`.
   - Keep Gradle build running for untouched modules.
3. **Bridge tooling**
   - Use Bazel's `--experimental_android_databinding` for projects relying on DataBinding/ViewBinding.
   - Generate IDE files via `bazel intellij` plugin to keep developers productive.
4. **Testing + CI**
   - Run Bazel in remote execution mode to surface hermeticity issues early.
   - Maintain Gradle CI until Bazel achieves parity (pass rate, performance, signing).
5. **Cutover**
   - Flip deploy pipelines to Bazel artifacts only after three green release trains.
   - Remove Gradle tasks, update docs, and archive leftover scripts in `/Archive`.

## Risk mitigation
- Maintain feature flags for Bazel-only behavior changes.
- Keep artifact naming consistent (APK/Bundle IDs) to avoid downstream breakage.
- Budget extra time for annotation processors and code generation quirks.

## References
- Bazel Android Rules: https://bazel.build/rules/android
- Kotlin Bazel Rules: https://github.com/bazelbuild/rules_kotlin
- Gradle to Bazel talk (Square): https://www.youtube.com/watch?v=9RjdrH3woSg
