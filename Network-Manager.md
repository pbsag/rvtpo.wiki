##Master Network
The RVTPO model network for all scenarios are coded in one Master Network file `MasterNetwork/Master_highway.net`. 
The master network contains information for all scenario links. The current (existing) link attributes are coded in field suffixed with `_C`. The future year values are specified in fields suffixed with respective year `_year`.  
The first two attributes `F{year}_EXCL` act as binary switches to use `_{year}` values in place of `_C` attributes. 

| Field Name | Description
|------------|-------------------------|
| F2040_EXCL | 2040 Only Link          |
| F2012_EXCL | 2012 Only Link          |
| DIST_C     | Existing Distance       |
| DIST_2012  | 2012 Distance           |
| DIST_2040  | 2040 Distance           |
| FT_C       | Existing Facility Type  |
| FT_2012    | 2012 Facility Type      |
| FT_2040    | 2040 Facility Type      |
| LANES_C    | Existing Facility Type  |
| LANES_2012 | 2012 Facility Type      |
| LANES_2040 | 2040 Facility Type      |
| SPD_C      | Existing Speed          |
| SPD_2012   | 2012 Speed              |
| SPD_2040   | 2040 Speed              |


**Coding 2040 Network**
  - The first step is to add a new link feature using CUBE link editing tool. 
  - Set F2040_EXCL attribute to 1. This implies the link values need to be updated for 2040
  - Specify values in DIST_2040, FT_2040, LANES_2040 and SPD_2040
  - ![2040 exclusive links](images/MasterNetwork_2040_ExclusiveLinks.png) shows 2040 exclusive links in the `MasterNetwork/Master_highway.net`   

##Extract Scenario Network 
The extraction is handled as a part of Network setup routine and needs no user modification to the script. This is done in three stages:

  1.  Add existing links
```c
IF(DIST_C > 0)
  DISTANCE = DIST_C
  FACTYPE = FT_C
  LANES = LANES_C
  POST_SPD = SPD_C
ENDIF
```

  2. Add new or year/scenario specific links
```c
IF(F{year}_EXCL = 1)
  DISTANCE = DIST_{year}
  FACTYPE = FT_{year}
  LANES = LANES_{year}
  POST_SPD = SPD_{year}
ENDIF
```

  3.  Deletes other scenario links with no distance values
```c
IF (DISTANCE =0) DELETE
```