# Android İzinleri

android/app/src/main/AndroidManifest.xml dosyasında <manifest> etiketinin hemen içine şunu ekle:

```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

# iOS İzinleri

ios/Runner/Info.plist dosyasına şunu ekle:

```xml
<key>NSCameraUsageDescription</key>
<string>Tarif fotoğrafı çekmek için kamera izni gerekiyor</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Tarif fotoğrafı seçmek için galeri izni gerekiyor</string>
```
