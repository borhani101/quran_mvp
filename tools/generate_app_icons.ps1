Add-Type -AssemblyName System.Drawing

function Save-ScaledIcon {
    param(
        [string]$Source,
        [string]$Destination,
        [int]$Size
    )

    $bitmap = [System.Drawing.Bitmap]::new($Size, $Size)
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $sourceImage = [System.Drawing.Image]::FromFile($Source)
    $graphics.DrawImage($sourceImage, 0, 0, $Size, $Size)
    $bitmap.Save($Destination, [System.Drawing.Imaging.ImageFormat]::Png)
    $sourceImage.Dispose()
    $graphics.Dispose()
    $bitmap.Dispose()
}

$root = Resolve-Path (Join-Path $PSScriptRoot '..')
$source = Join-Path $root 'assets/images/quran-tabagh-tanzil.png'

$androidSizes = @{
    'mipmap-mdpi' = 48
    'mipmap-hdpi' = 72
    'mipmap-xhdpi' = 96
    'mipmap-xxhdpi' = 144
    'mipmap-xxxhdpi' = 192
}
foreach ($folder in $androidSizes.Keys) {
    $destination = Join-Path $root "android/app/src/main/res/$folder/ic_launcher.png"
    Save-ScaledIcon -Source $source -Destination $destination -Size $androidSizes[$folder]
}

$iosIcons = @{
    'Icon-App-20x20@1x.png' = 20
    'Icon-App-20x20@2x.png' = 40
    'Icon-App-20x20@3x.png' = 60
    'Icon-App-29x29@1x.png' = 29
    'Icon-App-29x29@2x.png' = 58
    'Icon-App-29x29@3x.png' = 87
    'Icon-App-40x40@1x.png' = 40
    'Icon-App-40x40@2x.png' = 80
    'Icon-App-40x40@3x.png' = 120
    'Icon-App-60x60@2x.png' = 120
    'Icon-App-60x60@3x.png' = 180
    'Icon-App-76x76@1x.png' = 76
    'Icon-App-76x76@2x.png' = 152
    'Icon-App-83.5x83.5@2x.png' = 167
    'Icon-App-1024x1024@1x.png' = 1024
}
$iosFolder = Join-Path $root 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
foreach ($file in $iosIcons.Keys) {
    Save-ScaledIcon -Source $source -Destination (Join-Path $iosFolder $file) -Size $iosIcons[$file]
}

Write-Output "Generated Android and iOS app icons from $source"