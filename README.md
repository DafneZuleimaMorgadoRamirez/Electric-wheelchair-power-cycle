# Electric-Wheelchair Power Cycle
 
 I wrote this MATLAB code for calculating electric wheelchair drive and power cycles from 3D inertial sensor data using the microtrip methodology.
 The scripts support the five standard urban slopes described in:
 
 > Morgado Ramirez, D. Z., Rasha, L., Barbareschi, G., Suzuki, T., Caplan, I., McKinnon, I., Brett, D. J. L., & Holloway, C. (2019).
 > **Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example.** _Journal of Energy Storage, 23_, 371–380. https://doi.org/10.1016/j.est.2019.01.027
 
 ## Open dataset
 
 The open dataset contains electric wheelchair power and drive cycles recorded under simulated standard outdoor conditions in a laboratory.
 
 - **Title:** *Electric wheelchair power and drive cycle 2016-2017*
 - **Repository:** [UK Data Service ReShare](https://reshare.ukdataservice.ac.uk/853486/)
 - **DOI:** [10.5255/UKDA-SN-853486](https://doi.org/10.5255/UKDA-SN-853486)
 
 ## Methodology
 
 The scripts process 3D inertial sensor data collected from the wheel of an electric wheelchair:
 
 1. Filter the raw sensor signals
 2. Resample the data
 3. Calculate distance
 4. Calculate velocity
 5. Combine microtrips into a power cycle
 6. Compare the numerical and experimental power cycles
 
 ## Repository contents
 
 ### Main program
 
 - `DistanceVelocity.m` — Filters and calculates velocity or distance from XSENS sensor data attached to the wheelchair wheel.
 
 ### Functions called by the main program
 
 - `resampleVector.m` — Interpolates data with a spline to change its sampling rate.
 - `createfigure6vectors.m` — Creates a figure for the x and y data from six 3D inertial sensors; z data is not used.
 
 ### Supporting code
 
 - `DataTipModified.m` — Displays the data cursor position while exploring a figure.
 - `xlswrite1.m` — Provides a workaround for an Excel process that remains open with xlswrite.m
 - `CreateEvalPolyfit.m` — Creates a figure and evaluates a polynomial fit.
 - `EditPowerCycle.m` — Fine tunes power cycle data for the [associated IEEE paper](https://doi.org/10.1016/j.est.2019.01.027).
 - `Get_data_from_Plot.m` — Creates data vectors from a plot.
 - `DistanceCalculation.m` — Calculates distance from 3D inertial sensor data.
 - `MovingAverageFilters.m` — Tests and identifies suitable moving average filter settings.
 
 ## Requirements
 
 - MATLAB R2015a or newer
 - MATLAB Signal Processing Toolbox
 
 ## Running the analysis
 
 1. Attach 3D inertial sensors to an electric wheelchair and collect data across known slopes and distances.
 2. Run the MATLAB scripts to filter and resample the raw data. Experimentation is required to identify suitable filter settings.
 3. Follow the microtrip procedure described in the [associated IEEE paper](https://doi.org/10.1016/j.est.2019.01.027), adapting the microtrips to the conditions you used to acquire the wheelchair data.
 
 ## Citation
 
 If you use this code for something similar, please cite our work. If you use the dataset, please cite the data set as recommended in the [UK Data Service ReShare](https://reshare.ukdataservice.ac.uk/853486/)
 
 Morgado Ramirez, D. Z., Rasha, L., Barbareschi, G., Suzuki, T., Caplan, I., McKinnon, I., Brett, D. J. L., & Holloway, C. (2019). **Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example.** _Journal of Energy Storage, 23_, 371–380. https://doi.org/10.1016/j.est.2019.01.027
 
 ```bibtex
 @article{MorgadoRamirez2019,
   title     = {Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example},
   author    = {Morgado Ramirez, Dafne Zuleima and Rasha, Lara and Barbareschi, Giulia and Suzuki, Tatsuto and Caplan, Irving and McKinnon, Iain and Brett, Dan JL and Holloway, Catherine},
   journal   = {Journal of Energy Storage},
   volume    = {23},
   pages     = {371--380},
   year      = {2019},
   publisher = {Elsevier},
   doi       = {10.1016/j.est.2019.01.027}
 }
 ```
