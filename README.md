# SketchUp 8 STL Cleanup Plugin

This is a lightweight Ruby plugin for **SketchUp 8** designed to clean up messy mesh geometry after importing STL files.

## Overview

When importing STL files into SketchUp, flat surfaces are often triangulated with many unnecessary edges. These extra lines prevent standard operations like **Push/Pull** and make the model difficult to edit. 

This plugin automatically detects edges shared by two faces with the same normal vector (coplanar) and removes them, merging the triangles back into a single, clean face.

## Key Features

* **Coplanar Edge Removal**: Identifies and deletes edges that divide flat surfaces.
* **One-Click Optimization**: Instantly simplifies complex STL meshes into editable geometry.
* **Undo Support**: Operations are wrapped in a single transaction, allowing you to undo the cleanup with one command (Ctrl+Z).
* **SketchUp 8 Compatible**: Specifically written for the Ruby 1.8 environment used in older SketchUp versions.

## Installation

1.  Download `clean_stl_edges.rb`.
2.  Copy the file into your SketchUp 8 `Plugins` folder:
    * **Windows**: `C:\Program Files (x86)\Google\Google SketchUp 8\Plugins`
    * **Mac**: `/Library/Application Support/Google SketchUp 8/SketchUp/Plugins`
3.  Restart SketchUp.

## How to Use

1.  Import your STL file into SketchUp.
2.  Select the specific geometry you want to clean (or leave everything unselected to process the entire active model).
3.  Go to the top menu: **Tools** > **Clean STL Edges**.
4.  A message box will appear showing the number of edges successfully removed.

## License

This project is open-source. Feel free to use, modify, and distribute it.

---
Developed by **Mrs. Fancy Pants Lab**
