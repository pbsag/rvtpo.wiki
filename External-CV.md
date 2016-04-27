
## External Trips

![External Trips Application](images/io_ee.png)

**Inputs**

  - `EXTERNALTRIPS.DBF` External station volumes.
  - `EE_Seed.MAT` Seed matrix for EE trips.
  - `se.dbf` Socioeconomic file for the scenario
  - `Output\IMPED11.MAT` Free-flow travel time and distance skims.

**Parameters**

**Outputs**

  - `Output/NHBNR_PA_{year}.DBF` Non-home-based, non-resident productions and attractions.
  - `Output/IEEI_{year}_{period}.MAT` Internal-External trip matrix by period.
  - `Output/EE_{year}_{period}.MAT` External-External trip matrix by period.

The total volume of external trips is determined by two numbers in the `EXTERNALTRIPS.DBF` input table. The `EXTTOTAL` field is the count supplied by VDOT, which is multiplied by the `AADT_FAC` field in future years. That is, to adjust the total number of external stations, an analyst adjusts the `AADT_FAC` column. The split between EE and IEEI trips is based on data in the base year and does not require editing.

### External-External Trips
The EE model takes the volume of EE trips allotted by the `EXTERNALTRIPS.DBF`
file and distributes them to the other external stations using iterative
proportional fitting. The seed matrix for the IPF process is the `EE_Seed.MAT`
input file.


### Internal-External Trips
Internal-external trips produced at the external stations are "attracted" to zones in the model region according to the coefficients given in the table below, which are hard-coded into the [`EE_TripGen.s`](https://github.com/pbsag/rvtpo/blob/master/CUBE/EE_TripGen.S) script. These trips are distributed via a gravity model, coded in [`EE_TripDistribution.s`](https://github.com/pbsag/rvtpo/blob/master/CUBE/EE_TripDistribution.S).

| Variable                   | Coefficient       |
|----------------------------|-------------------|
| Households                 | 0.424             |
| Industry                   | 0.235             |
| Service                    | 0.158             |
| High-traffic Retail+Office | 0.148             |
| Retail                     | 0.208             |
| Special Generator          | 0.225             |

## Commercial Vehicles

![Commercial Vehicle Application](images/io_cv.png)
