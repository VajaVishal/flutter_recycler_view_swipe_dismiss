# 🧹FlutterRecyclerViewSwipeDismiss

A simple, reusable Flutter widget that provides **Android RecyclerView–style swipe-to-dismiss** behavior using Dismissible.
Built in a **clean, package-ready structure** so you can later convert it into a Flutter library.

✅ Currently implemented as a normal Flutter app
📦 Future-ready for converting into a Flutter package

---
## ✨ Features
* 📜 ListView-based swipe-to-dismiss
* 👉 Swipe left or right to dismiss
* 🎨 Custom background for swipe actions (Done / Delete)
* 🧩 Generic widget (RecyclerViewSwipeDismiss<T>)
* 🔁 Reusable item builder
* 🧱 Clean folder structure
* 🚀 Easy to convert into a package later

---
## ✨ Preview
![screen-20260211-1656072](https://github.com/user-attachments/assets/7361cf0c-9f9d-4b9e-8565-f6228b560bba)

---
## ✨ Installation
Add this to your package's pubspec.yaml file:
```
dependencies:
  flutter_recycler_view_swipe_dismiss:
    path: ../flutter_recycler_view_swipe_dismiss  # For local development
```
from git:
```
dependencies:
  flutter_recycler_view_swipe_dismiss:
    git:
      url: https://github.com/yourusername/flutter_recycler_view_swipe_dismiss.git  # Your github path
``` 
Then run:
```
flutter pub get
```
---
## 📁 Project Structure
```
lib/
 ├── main.dart
 ├── app.dart
 ├── models/
 │    └── item_model.dart
 ├── screens/
 │    └── home_screen.dart
 └── widgets/
      └── recycler_view_swipe_dismiss.dart

```
---
## 🧩 Core Widget: RecyclerViewSwipeDismiss
This widget is **generic** and reusable:
```
RecyclerViewSwipeDismiss<ItemModel>(
  items: _items,
  itemBuilder: (context, item) {
    return ListTile(
      title: Text(item.title),
      leading: const Icon(Icons.list),
    );
  },
  onDismissed: (item) {
    setState(() {
      _items.remove(item);
    });
  },
)

```
---
## 🛠 Widget API
🔹RecyclerViewSwipeDismiss<T>
| Parameter     | Type                                    | Required | Description                     |
| ------------- | --------------------------------------- | -------- | ------------------------------- |
| `items`       | `List<T>`                               | ✅ Yes    | List of items to display        |
| `itemBuilder` | `Widget Function(BuildContext, T item)` | ✅ Yes    | Builds UI for each item         |
| `onDismissed` | `void Function(T item)`                 | ✅ Yes    | Callback when item is dismissed |

---

## 📸 Behavior
* Swipe ➡️ or ⬅️ on any list item
* Background changes (Done / Delete)
* Item gets removed from the list
* Callback **onDismissed** is triggered

---
## 🏗 Internal Architecture
* Built using:
  * ListView.builder for performance
  * Dismissible for swipe gestures
* Each item:
  * Has a stable ValueKey
  * Supports left & right swipe
  * Shows different backgrounds for actions
* Parent widget controls:
  * Data source (items)
  * Removal logic (onDismissed)
--- 

## 📜 License
MIT License
```
Copyright (c) 2025 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```
---
