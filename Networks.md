## Highway Networks

The RVTPO highway network is a Cube `.net` file. There are two versions of this
file, for the two scenarios delivered with the model.

  - [`Base/Input/highway.net`](https://github.com/pbsag/rvtpo/blob/master/base/input/highway.net) is the highway network in 2012.
  - [`Base/EC_2040/Input/highway.net`](https://github.com/pbsag/rvtpo/blob/master/base/inputs/EC_2040/highway.net) is the existing plus committed highway network from the 2035 long-range plan, adjusted based on input from RVTPO and VDOT staff. These projects are listed in the table below.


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
|`DISTANCE` |Link distance in miles, if different from measured `LENGTH`               |
|`FACTYPE`  |Facility type (see table below)                                           |
|`LANES`    |Number of one-directional lanes.                                          |
|`POST_SPD` |Posted speed limit                                                        |
|`RTE_NAME` |Route name                                                                |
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
  - `DISTANCE`. When a user draws a new link, Cube automatically calculates the `LENGTH` field. But as many links are longer than their straight-line distances, calculations in the rvtpo model instead use the `DISTANCE` field that should be set manually if it is different from `LENGTH`
  - `DIR` is available to reverse one-way links that are drawn in the wrong direction. It is preferred to reverse these links or to draw them in the correct location.
  
The values of `FACTYPE` are described in the table below:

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


## Transit Networks
Transit networks in the RVTPO model are stored as `.LIN` files in each scenario.
The `Base` scenario therefore contains the 2012 transit network, and the `EC_2040`
scenario contains the long-term transit plan network. In addition, there are two additional
transit networks stored in [`_extra/lin_files`](https://github.com/pbsag/rvtpo/tree/master/_extra/lin_files):

  - [`half_headway.lin`](https://github.com/pbsag/rvtpo/blob/master/_extra/lin_files/half_headway.lin) is the 2012 network with all headways cut in two for a sensitivity analysis.
  - [`med_term.lin`](https://github.com/pbsag/rvtpo/blob/master/_extra/lin_files/med_term.lin) is the medium-term transit plan network.
  
Each transit line file is a text file where each route has the following attributes:

  - `NAME` The Route name or number.
  - `ONEWAY` Whether the route is oneway (`T` means one way). Because RVTPO runs its buses in paired route numbers, all routes are one-way.
  - `HEADWAY[1]` Peak period headway in minutes.
  - `HEADWAY[2]` Off-Peak period headway in minutes.
  - `MODE` The mode of the service. Buses are `21`, Starline trolley is `22`, and . See the [Mode Choice](Mode-Choice) and [Transit](Transit) module guides for details.
```
LINE NAME="11", ONEWAY=T, HEADWAY[1]=30, HEADWAY[2]=60, MODE=21,
     OPERATOR=1, N=3746, -3668, 3590, 3587, -3592, 3637, 3652,
     -3685, -3696, 3700, 3701, 5693, 3509, -3521, -3531, 3538,
     ...
```  

### Coding Scenarios
Documentation on editing transit line layers is available in the Cube application help. To edit a transit network for a new scenario:

  - Move a starting `.LIN` file into the scenario `Input/` directory, and rename it to `TROUTE.LIN`
  - Make the edits to `TROUTE.LIN` using a text editor or the Cube transit layer editing tools.
  - The edits can involve alignment changes, peak or off-peak headways, or changes to the transit mode.
