The RVTPO highway network is a Cube `.net` file. There are two versions of this
file, for the two scenarios delivered with the model.

## Master Network
The RVTPO model network for all scenarios are coded in one Master Network file
`MasterNetwork/Master_highway.net`.  The master network contains information for
all scenario links. The current (existing) link attributes are coded in field
suffixed with `_C`. The future year values are specified in fields suffixed with
respective year `_year`.   The first two attributes `F{year}_EXCL` act as binary
switches to use `_{year}` values in place of `_C` attributes. 

| Field Name | Description
|------------|-------------------------|
| F2040_EXCL_{PROJECT} | 2040 Only Link          |
| F2012_EXCL_{PROJECT} | 2012 Only Link          |
| DIST_C     | Existing Distance       |
| DIST_2012_{PROJECT}  | 2012 Distance           |
| DIST_2040_{PROJECT}  | 2040 Distance           |
| FT_C       | Existing Facility Type  |
| FT_2012_{PROJECT}    | 2012 Facility Type      |
| FT_2040_{PROJECT}    | 2040 Facility Type      |
| LANES_C    | Existing Facility Type  |
| LANES_2012_{PROJECT} | 2012 Facility Type      |
| LANES_2040_{PROJECT} | 2040 Facility Type      |
| SPD_C      | Existing Speed          |
| SPD_2012_{PROJECT}   | 2012 Speed              |
| SPD_2040_{PROJECT}   | 2040 Speed              |
| VDOT_CAP_{PROJECT}   | VDOT link specific capacity              |

**VDOT Capacity**
Capacities are computed via HCMR package where highway capacity manual formulas are computed for each link and are appended to the network as CAPE. However VDOT insists to have override feature to use a different capacity for any given link. The VDOT link capacity is coded "VDOT_CAP_{project}" attribute in the master network and is extracted by net manager as "VDOT_CAP" for sceanrio specific network. If the attribute “VDOT_CAP” carries a non-zero value then it is used in place of hcmr computed capacity

The following three capacities computed during a model run:
HCMR_CAP = original hwy capacity based on HCMR
VDOT_CAP = VDOT capacity to replace HCMR_CAP
CAPE = capacity per hour (from above two).

**Coding 2040 Network**
  - The first step is to add a new link feature using CUBE link editing tool. 
  - Set `F2040_EXCL` attribute to 1. This implies the link values need to be updated for 2040
  - Specify values in DIST_2040, FT_2040, LANES_2040 and SPD_2040
  - ![2040 exclusive links](images/MasterNetwork_2040_ExclusiveLinks.png) shows 2040 exclusive links in the `MasterNetwork/Master_highway.net`   
  

 The 2040 network included in the model is the existing plus committed highway
 network from the 2035 long-range plan, adjusted based on input from RVTPO and
 VDOT staff. The included projects are listed in the table below.  

| Project                                            | Change in Model                                                                            |
|----------------------------------------------------|--------------------------------------------------------------------------------------------|
| Interstate 81 - Exit 150                           | Redraw interchange links, add Gateway Crossing                                             |
| Interstate 581 - Valley View Interchange Phase II  | Add ramps to and from north, and build connection to the south                             |
| Route 11/460 west of Salem                         | Change from 1 to 2 lanes                                               |
| Route 221 - ARRA Project                           | Change from 1 to 2 lanes, reconfigured intersection with Route 688     |
| Route 634 (HardyRoad)                              | Change from 1 to 2 lanes                                                                   |
| 10TH STREET                                        | *Planned Improvements do not affect model capacity*                                                         |
| Orange Avenue - Route460                           | Change from 2 to 3 lanes                                               |
| Route 460 near Salem - widen to 3 lanes with curbs & sidewalks   | Change from type 5 to type 4                                                    |                              



### Network Fields
The fields in the network are shown in the table below.

|Field      |Description                                                               |
|:----------|:-------------------------------------------------------------------------|
|`A`        |Starting node                                                             |
|`B`        |Ending node                                                               |
|`ID`       |Link ID (see note below)                                                  |
|`LENGTH`   |Link distance in miles, as measured by CUBE                               |
|`DIR`      |Directional key, should be `0`                                            |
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
|`AAWDT`    |2012 VDOT count volume                                                    |
|`TMS_ID`   |Count location ID                                                         |
|`SCREENLN` |Screenline identifier                                                     |
|`TUNNEL`   |Y if a tunnel, N or NA if otherwise.                                      |
|`BRIDGE`   |Y if a bridge, N or NA if otherwise.                                      |
|`TRK_PHB`  |Y if trucks allowed, N if otherwise.                                      |
|`PED_PHB`  |Y if pedestrians allowed, N if otherwise.                                 |
|`TRAFF_PHB`|Y if vehicles allowed, N if otherwise.                                    |

A few notes on the fields:

  - `ID` is the linkid on the original shapefile VDOT provided as a starting point. Links that have been added to the network may not have this field, as Cube treats the `A:B` combination as its only unique link key.
  - `DIST_{year}`. When a user draws a new link, Cube automatically calculates the `LENGTH` field. But as many links are longer than their straight-line distances, calculations in the rvtpo model instead use the `DISTANCE` field that should be set manually if it is different from `LENGTH`
  - `DIR` is available to reverse one-way links that are drawn in the wrong direction. It is preferred to reverse these links or to draw them in the correct location.
  
The possible values of `FACTYPE` are described in the table below:

| FACTYPE|Name                         |
|-------:|:----------------------------|
|       1|Interstate/Principal Freeway |
|       2|Minor Freeway                |
|       3|Principal Arterial           |
|       4|Major Arterial               |
|       5|Minor Arterial               |
|       6|Major Collector              |
|       7|Minor Collector              |
|       8|Local                        |
|       9|High-speed Ramp              |
|      10|Low-speed Ramp               |
|      11|Centroid Connector           |
|      12|External Station Connector   |

### Coding Scenarios
The following attributes should not be changed because they are constructed by
Cube: `A`, `B`, `LENGTH`. The `AAWDT`, `TMS_ID`, and `SCREENLN` fields are only used for model
validation. `TUNNEL` and `BRIDGE` are purely informational, and do not affect
any model results.

Other fields in the input network may be changed as necessary to represent the
scenario under study. Fields that affect the link capacity are `FACTYPE`,
`LANES`, and `POST_SPD`. These same fields affect the free-flow travel time,
plus `LENGTH` or `DISTANCE` (the longer of the two is used). The `*_PHB` fields
will prohibit certain vehicle types from using that link.

New links will require the analyst to alter each of the network fields;
documentation on drawing new links is available in the CUBE application manager.
It is often easier to copy and paste an existing link with similar attributes
than to draw an entirely new one.
