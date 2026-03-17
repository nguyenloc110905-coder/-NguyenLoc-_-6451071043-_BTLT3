# NguyenLoc_6451071043_BTLT3

**Ho Ten:** Nguyen Loc  
**MSSV:** 6451071043  
**Mon hoc:** Lap Trinh Ung Dung Tren Thiet Bi Di Dong  
**Bai tap lon:** BTLT3 - Gesture & Touch Events

---

## Cac bai da lam (chon ngau nhien 5/10)

| STT | Ten bai | Thu muc |
|-----|---------|---------|
| Bai 1 | Tap co ban - GestureDetector + SnackBar | `Bai1/` |
| Bai 2 | Double Tap doi mau - Toggle Blue/Red | `Bai2/` |
| Bai 4 | Dem so lan Tap - Counter App | `Bai4/` |
| Bai 6 | Keo hinh tron - Drag Gesture | `Bai6/` |
| Bai 8 | Gesture trong Grid Layout - 3x3 Grid | `Bai8/` |

---

## Cau truc thu muc moi bai

```
BaiX/
  pubspec.yaml
  lib/
    main.dart
    apps/
      app.dart          # MaterialApp widget
    models/
      *_model.dart      # Data models
    views/
      home_screen.dart  # Main screen UI
    utils/
      constants.dart    # MSSV, ten sinh vien, hang so
    widget/
      *_widget.dart     # Custom reusable widgets
```

---

## Mo ta cac bai

### Bai 1 - Tap co ban
- AppBar tieu de `Tap Demo`
- Container o giua man hinh
- Khi tap vao Container: hien SnackBar `You tapped the box!`
- Widget: `GestureDetector`, `Scaffold`, `Center`, `Container`, `ScaffoldMessenger`

### Bai 2 - Double Tap doi mau
- Hinh vuong o giua man hinh
- Double tap: doi mau qua lai giua Blue va Red (co animation)
- Widget: `GestureDetector`, `StatefulWidget`, `AnimatedContainer`

### Bai 4 - Dem so lan Tap
- Hien thi `Tap count: 0`
- Nut `Tap Here` tang dem moi khi nhan
- Nut Reset tren AppBar
- Widget: `StatefulWidget`, `Column`, `ElevatedButton`, `Text`

### Bai 6 - Keo hinh tron
- Hinh tron co the keo den bat ky vi tri nao tren man hinh
- Hien thi toa do (x, y) hien tai
- Giu hinh tron trong gioi han man hinh
- Widget: `GestureDetector`, `onPanUpdate`, `Stack`, `Positioned`

### Bai 8 - Gesture trong Grid Layout
- GridView 3x3 gom 9 o vuong
- Moi lan tap vao o: o do doi mau (co animation)
- Widget: `GridView`, `GestureDetector`, `AnimatedContainer`, `StatefulWidget`
