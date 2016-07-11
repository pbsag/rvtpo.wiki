The RVTPO highway network is a Cube `.net` file. There are two versions of this
file, for the two scenarios delivered with the model.

## Master Network
The RVTPO uses a master network to manage all scenarios
`MasterNetwork/Master_highway.net`, and the user selects which projects to run with
the scenario keys `Year` and `Project`. The current (existing) link attributes are coded in fields
suffixed with `_C`; alternative scenarios are coded in fields suffixed by `_{NETALT}`.

| Field Name | Description
|------------|-------------------------|
| DIST_C          | Existing Distance   |
| DIST_{NETALT}   | Scenario Distance   |
| FT_C          | Existing Facility Type   |
| FT_{NETALT}   | Scenario Facility Type   |
| LANES_C          | Existing Lanes  |
| LANES_{NETALT}   | Scenario Lanes  |
| SPD_C          | Existing Speed Limit  |
| SPD_{NETALT}   | Scenario Speed Limit  |
| ONLY_{NETALT}   | New link in scenario (does not exist in C)|
| VDOTC_{NETALT}   | Scenario-specific override capacity to bypass HCM calculations   |

**VDOT Capacity**
Capacities are computed via [the hcmr package](Netowrk-Setup) where highway
capacity manual formulas are computed for each link and are appended to the
network. However, VDOT insists to have override feature to use a
different capacity for any given link. The VDOT link capacity is coded
"VDOT_CAP" attribute in the master network and is extracted by net
manager as "VDOT_{NETALT}" for scenario-specific network. If the attribute “VDOT_CAP”
carries a non-zero value for that scenario then *the asserted value is used in place of the HCM-computed capacity.*

The RVTPO calculates the following three capacities during a model run:

  - `HCMR_CAP` original capacity based on HCM and the link attributes.
  - `VDOT_CAP` = Asserted capacity, ignoring link attributes.
  - `CAPE` = Level-of-service E capacity, which will be `HCMR_CAP` if no value for `VDOT_CAP` exists.


### Coding Scenarios
The following attributes should not be changed because they are constructed by
Cube: `A`, `B`, `LENGTH`. The `AAWDT`, `TMS_ID`, and `SCREENLN` fields are
only used for model validation. `TUNNEL` and `BRIDGE` are purely
informational, and do not affect any model results.

To add a scenario named `alternative` to the master network, 

  - Create new fields `DIST_alternative`, `FT_alternative`, `LANES_alternative`, `SPD_alternative`, 
  `ONLY_alternative`, and `VDOT_alternative`
  

Other fields in the input network may be changed as necessary to represent the
scenario under study. Fields that affect the link capacity are `FACTYPE`,
`LANES`, and `POST_SPD`. These same fields affect the free-flow travel time,
plus `LENGTH` or `DISTANCE` (the longer of the two is used). The `*_PHB` fields
will prohibit certain vehicle types from using that link.

New links will require the analyst to alter each of the network fields;
  documentation on drawing new links is available in the CUBE application manager.
  It is often easier to copy and paste an existing link with similar attributes
  than to draw an entirely new one.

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
| DIST_C     | Existing Distance       |
| DIST_BASE  | 2012 Distance           |
| DIST_EC2040  | 2040 Distance           |
| FT_C       | Existing Facility Type  |
| FT_BASE    | 2012 Facility Type      |
| FT_EC2040    | 2040 Facility Type      |
| LANES_C    | Existing Facility Type  |
| LANES_BASE | 2012 Facility Type      |
| LANES_EC2040 | 2040 Facility Type      |
| SPD_C      | Existing Speed          |
| SPD_BASE   | 2012 Speed              |
| SPD_EC2040   | 2040 Speed              |
| ONLY_EC2040| Link only exists in EC2040         |
| ONLY_BASE  | Link only exists in Base |
| VDOT_CAP_{PROJECT}   | VDOT link specific capacity              |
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
  - `DIR` is available to reverse one-way links that are drawn in the wrong direction. It is preferred to reverse these links or to draw them in the correct direction.
  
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
