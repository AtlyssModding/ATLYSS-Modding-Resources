This is a public resource of shaders for custom map creators, these were sourced from the [**Atlyss: Mod Devs**](https://discord.gg/PCryMfmJGw) Discord server.\
`.SHADERGRAPH` files (SG) require ShaderGraph to be installed through the Package Manager before being usable.\
Deprecated Shaders that were replaced can be found in the [LEGACY](LEGACY) folder.

Official shaders provided by Kiseff.
```
- unlit_colorAdjust
- unlit_colorAdjust_Cutout
- unlit_colorAdjust_noHue
- diffuse_colorAdjust
- diffuse_standard
- LODDER Triplanar Terrain Standard
```
Recreated/restored shaders as well as custom shaders that were used for Fray Fields & Fray Valley.
```
- diffuse_colorAdjust_RESTORED (Legacy)
- diffuse_standard_RESTORED (Legacy)
- custom_vertexcolor
- textureblend
- ColorAdjust
- quakeliquid
- quakeliquid_RESTORED (Legacy)
- AtlyssPanUv
- projector light
- projector multiply
- projector tattoo
- projectoradditive
- additiveparticleshader
- MovingTexture (SG)
- MovingSkybox (SG)
```
The foliage shader made by Dipi11. The "Skybox" variant just has the vertex shader (that makes the foliage blow in the wind) turned off. But the shader primarily simulates spherical normals to hide low-poly foliage.
```
- FoliageShaderSphereize (SG)
- FoliageShaderSphereizeSkybox
```
These legacy shaders require `TerrainSplatmapCustom.cginc` to work. This is only required for the terrain, needing the material to be set to `_mat_TerrainTriPlanar.mat`. (Edited by WolfKann to increase layer compatibility)
```
- LODDER Triplanar Terrain Standard (Edit)
- LODDER Triplanar Terrain Specular
- LODDER Triplanar Terrain Diffuse
```
#
## Contributors
- `Nessie:` "ColorAdjust", "diffuse_standard_RESTORED", "quakeliquid_RESTORED". ([**Github**](https://github.com/Nestorboy) - [**Thunderstore**](https://thunderstore.io/c/atlyss/p/Nessie/))
- `Rootbeer:` Official shaders by Kiseff. "custom_vertexcolor", "textureblend", "panuv", "projector light/multiply/tattoo/additive", "additiveparticleshader". ([**Thunderstore**](https://thunderstore.io/c/atlyss/p/Rootbeer/))
- `Zera:` "MovingTexture", "MovingSkybox". ([**Github**](https://github.com/LefiloMandering) - [**Thunderstore**](https://thunderstore.io/c/atlyss/p/ZenFishes/))
- `Dipi11:` "FoliageShaderSphereize/Skybox". ([**Thunderstore**](https://thunderstore.io/c/atlyss/p/Dipi11/))
- `Toman:` "diffuse_colorAdjust_RESTORED".
- `WolfKann:` Edits to the LODDER shaders, source below. ([**Github**](https://github.com/WolfKann) - [**Thunderstore**](https://thunderstore.io/c/atlyss/p/WolfKann/))
- This [**Unity Discussions**](https://discussions.unity.com/t/free-triplanar-terrain-shaders/605376) thread was the source of the LODDER Triplanar shaders.
