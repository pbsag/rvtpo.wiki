> here also we need to be clear about the variables that are allowed to change for any given scenario


The RVTPO model uses socioeconomic tables defined by the MPO. The starting
variables are shown in the table below.

|variable | 2012 total|definition                     |
|:--------|----------:|:------------------------------|
|N, Z     |           | TAZ ID                        |
|DISTRICT |           | District                      |
|COUNTY   |           | County TAZ is located in      |
|ACRES    |   158960.2| Acres in TAZ                  |
|POP      |     257292|Population (in households)     |
|HH       |     113015|Households                     |
|WORK     |     126846|Workers                        |
|VEH      |     199984|Vehicles                       |
|EMP      |     134859|Employment                     |
|EMP_NOSG |   124206|Employment minus Special Generators     |
|SCHOOL   |      35388|K-12 Students                  |
|IND      |      21536|Industrial employment          |
|RET      |      22621|Retail employment              |
|HTRET    |      10727|High traffic retail employment |
|SER      |      49504|Service employment             |
|OFF      |      23048|Office employment              |
|SG_RET   |       2711|Special generator: retail      |
|SG_AIR   |        535|Special generator: air         |
|SG_COL   |       1118|Special generator: college     |
|SG_HOS   |       3059|Special generator: hospital    |
|SG_NAME  |           |Name of the special generator  |
|ID       |           |ID for R plotting              |


Special generators are regional malls, colleges, and other types of destinations
that likely have special trip attraction patterns, and that are treated
separately in the destination choice model.
