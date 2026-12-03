# 3D Human Eyeball Explorer (Three.js + `three.json` Multi-Scale Atlas)

An interactive 3D anatomical, histological (tissue/cellular), and biochemical (molecular/nanoscale) model of the human eye built with **Three.js** and **`eyeball.three.json`** (`THREE.ObjectLoader` schema).

## How to Open

- **Direct Open (No Server Needed):** Double-click `index.html` in File Explorer to launch directly in Chrome, Edge, or Firefox.
- **Local Web Server (Optional):** Run `powershell -ExecutionPolicy Bypass -File .\start-server.ps1` and open `http://localhost:8080`.

## Controls & Multi-Scale Navigation

1. **Orbit / Pan / Zoom:**
   - **Left-drag** to orbit 360° around the eyeball, tissue block, or molecular complex.
   - **Right-drag** to pan.
   - **Scroll wheel** (or **+ / -** toolbar buttons) to zoom smoothly in and out.
2. **Cursor Structure Inspection:**
   - Move your cursor over any structure on the eyeball (or any cell/molecule in microscopic views) to highlight it in 3D and see a live anatomical tooltip.
   - **Click** a structure to lock selection, inspect its physiological metrics, and glide the camera onto it.
   - Press **`Tab`** when hovering overlapping transparent layers (e.g., Cornea over Iris/Lens) to cycle deeper.
3. **Zoom into Tissue & Molecular Levels:**
   - **Keep scrolling in** past close-up range on any structure (watch the bottom-center microscope dive meter fill), **double-click** any 3D structure, or click **Zoom to Tissue** / **Zoom to Molecular** in the right inspector or top scale bar.
   - **Scroll out** past outer range or press **`Esc`** to ascend back (`Molecular → Tissue → Macro Eyeball`).
4. **Live Physiological & Ocular Pathology Simulations:**
   - Switch between **Sagittal Cutaway**, **Whole Eye**, and **Exploded** dissection modes.
   - Adjust **Pupil Light Reflex** (`2.0 – 8.0 mm`) and **Lens Accommodation** (`15 – 30 D`) in real time.
   - Simulate 5 common ocular conditions with a **Progression / Severity** slider and multi-scale mechanism cards:
     - **Vitreous Floaters & PVD** (syneresis, collagen clumps, retinal shadows, Weiss ring, detached posterior hyaloid)
     - **Cataract** (nuclear sclerosis, radial cortical spokes, scattered light rays)
     - **Retinal Detachment** (horseshoe tear, traction strand, subretinal fluid, undulating bullous retina)
     - **Epiretinal Membrane** (glistening cellophane maculopathy, radial striae, tortuous vessels)
     - **Macular Hole** (cystoid cuff, full-thickness foveal defect, VMT cone, operculum)
   - Click **Export three.json** in the bottom bar to export the live Three.js `ObjectLoader` JSON scene.
