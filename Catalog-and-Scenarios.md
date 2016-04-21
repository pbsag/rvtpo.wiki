The RVTPO model uses CUBE's catalog, scenario, and application managers to handle model inputs and outputs.

>from this i get how to set up a scenario to run, but nothing about which files can be changed and what within those files can be changed. i think we need a section that talks about changes to land use data, highway network, and transit network. For example, to run a land use scenario change edit this file and these fields. To run a highway change, edit this file and these fields. Make sense?

## Setting up Scenarios
The scenario manager, in the image below, shows all of the scenarios that are included in the local Cube `Base/` folder. The RVTPO model distribution includes two scenarios:

  - `Base` A 2012 calibrated scenario representing base conditions.
  - `EC_2040` A scenario with 2040 input files.

![Scenario Manager](images/scenario.png)

To change scenarios, simply double-click on the scenario's name in this manager. This will update the catalog and application manager to point at this scenario's input and output folders.

To create a new scenario,

  1. Go to the `Scenario` tab at the top of the cube application, and either add a child scenario or append/insert a sibling scenario.

> this graphic breaks up the text in a weird way... is there anyway to fix that?

  ![Add scenario dialog](images/new_scenario.png)
  2. A dialog will appear inviting you to describe the scenario. Enter a description that will be useful to you and those coming after you.
  ![Scenario description dialog](images/describe_scenario.png)
  3. Another dialog will appear, inviting you to run the scenario. At this point, it is unlikely that the scenario has the proper input files, so click `Close`.
  4. Populate the model inputs directory, at `Base/{Scenario}/Input/`. Cube will create the `Base/{Scenario}` folder, but leaves it to the analyst to collect and set up the proper inputs.
  
To run the scenario, push `Run` on the scenario tab, and follow the dialogs.

## Catalog

The RVTPO model controls some parameters through catalog keys, shown below. For
the most part these keys should not be changed by the user, as the would affect
calibrated results. However, a few can be changed:

  - `Year` Identifies the year of the scenario. This key is written to several output files.
  - `Alternative` This key is also written to output files, and can identify particular scenario alternatives where many input files are shared.
  - `Select-Link` Identifies which links should be the focus of a [select link analysis](Highway-Assignment).

![RVTPO catalog keys.](images/keys.png)
