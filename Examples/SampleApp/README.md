# SampleApp

An app target plus two local Swift packages (`Core` with `Network` and `Core`, `Features` with `FeatureHome` and `FeatureSetting`), tested through `SampleApp.xctestplan`. `Scripts/simulate-xcode-cloud.sh` uses this example to reproduce Xcode Cloud end to end: a shallow clone of a PR branch, `ci_post_clone.sh`, and optionally `build-for-testing` and `test-without-building`.
