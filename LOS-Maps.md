# Level of Service Maps
The Level of Service (LOS) Maps are generated based on the final highway assignment results. These maps are saved as ArcGIS `.mxd` templates. The map templates are added to Data pane under `Output\Maps`. The `.mxd` templates point to `output\output.mdb` file which contains the final highway assignment file, `output\loaded_network.net`.

![LOS Map Template](images/LOS_map_template.png)

LOS Maps represent link level volume-to-capacity ratios for daily and four time periods. The following are the definitions of LOS:

| V/C       | Description         |
|-----------|---------------------|
| < 0.7     | Uncongested         |
| 0.7 - 0.9 | Reaching Congestion |
| 0.9 - 1.1 | Congested           |
| > 1.1     | Over Congested      |

The `.mxd` templates contain more information than what is often displayed in a CUBE window. To take advantage of all ArcGIS features, it is recommend to open these templates in ArcGIS. The following figures show the difference.

![LOS map in CUBE](images/Cube_LOS_template.png)

![LOS map in ArcGIS](images/ArcGIS_LOS_mxd.png)