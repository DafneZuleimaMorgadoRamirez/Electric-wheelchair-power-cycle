# Electric-wheelchair-power-cycle
Electric wheelchair power cycle calculation in MATLAB from 3D inertial sensors

## Electric Wheelchair Power & Drive Cycle Analysis (MATLAB)

This repository contains the custom MATLAB processing scripts and numerical validation models for constructing electric wheelchair drive and power cycles using the microtrip methodology. It is specific to the five standard urban slopes used in the work that is published in the research paper Morgado Ramirez, D. Z., Rasha, L., Barbareschi, G., Suzuki, T., Caplan, I., McKinnon, I., Brett, D. J. L., & Holloway, C. (2019). Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example. Journal of Energy Storage, 23, 371–380. [https://doi.org/10.1016/j.est.2019.01.027](https://doi.org/10.1016/j.est.2019.01.027)

---

## 📊 Open dataset

The open data set contains electric wheelchair power and driving cycles in simulated standard outdoor conditions. It is publicly archived and available on the UK Data Service ReShare. The dataset title is Electric wheelchair power and drive cycle 2016-2017. DOI: 10.5255/UKDA-SN-853486. URL:  [https://reshare.ukdataservice.ac.uk/853486/](https://reshare.ukdataservice.ac.uk/853486/)

---

## 🛠️ Overview of Code & Methodology

The scripts in this repository perform signal processing and power cycle calculations on multi-channel sensor telemetry:
1. Signal Processing & Filtering: Timestamp synchronisation across asynchronous sensor streams (IMU wheel rotation & Hall effect battery current logger). * Moving average filtering (window = 100). * Zero-phase 5th-order low-pass Butterworth filtering (1 Hz cutoff frequency) applied to speed and power telemetry.
2. Microtrip Processing & Drive Cycle Construction: Extraction of representative microtrips across five standard urban surfaces (flat pavement, 2.5% cross-slope, 4% cross-slope, 6.1% ascending ramp, 12% bus ramp). Combination of microtrips into representative electric wheelchair drive cycles (UCL-EWDC) and power cycles (UCL-EWPC).
3. Numerical Validation: Vehicle dynamics modelling estimating battery power draw ($P_E$) and comparing numerical vs. experimental power cycles (achieving 1.07% maximum power error margin).

---

## 📂 Repository contents

MATLAB scripts

Main programme: DistanceVelocity.m : basic steps to filter and calculate velocity or distance from XSENS sensors attached to wheel of an electric wheelchair.

Functions called by main programme
resampleVector.m :interpolation with a spline to change sampling rate of any data
createfigure6vectors: specifically to create a figure for the x and y data of six 3D inertial sensors. No z data.

Extras
DataTipModified.m : used to display the position of the data cursor while exploring a figure with data
xlswrite1.m : I made this one because because in the presence of a Google Desktop Search installation, calling Add, and then SaveAs after adding data, to create a new Excel file, will leave an Excel process hanging and this xlswrite is a workaround that to prevent the Excel process hanging.
CreateEvalPolyfit.m : create figure and evaluate a polynomial fit
EditPowerCycle.m : to fine tune the power cycle data specifically for the IEEE paper
Get_data_from_Plot.m : create data vectors from plot
DistanceCalculation.m : calculate distance from 3D inertial sensors
MovingAverageFilters.m : code use to test and find most suitable filter settings

Add files names and what they do here
MATLAB script for signal filtering (Butterworth algorithm) and time-series synchronisation.
MATLAB script calculating mean, peak power, and MAD for representative microtrip selection.
Mathematical vehicle dynamics model calculating estimated power draw.

---

## 🚀 Requirements and usage

Software: MATLAB R2015a or newer
Dependencies: Signal Processing Toolbox

---

### Running the Analysis

1. Use 3D inertial sensors and attach them to an electric wheelchair to get the data, while using the data in varied known slopes of known distance and known slope.
2. Use the MATLAB scripts to filter and resample your raw data. Trial and error or experimentation is a must when seeking a suitable filter.
3. Follow the steps for the analysis of your data as described in the paper Morgado Ramirez, D. Z., Rasha, L., Barbareschi, G., Suzuki, T., Caplan, I., McKinnon, I., Brett, D. J. L., & Holloway, C. (2019). Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example. Journal of Energy Storage, 23, 371–380. [https://doi.org/10.1016/j.est.2019.01.027](https://doi.org/10.1016/, except, this time for your own defined microtrips based on the conditions you chose when acquiring your 3D inertial data.

---

## 📜 Citation

If you use this code or dataset in your research, please cite Morgado Ramirez, D. Z., Rasha, L., Barbareschi, G., Suzuki, T., Caplan, I., McKinnon, I., Brett, D. J. L., & Holloway, C. (2019). Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example. Journal of Energy Storage, 23, 371–380. [https://doi.org/10.1016/j.est.2019.01.027](https://doi.org/10.1016/

bibtex
@article{MorgadoRamirez2019,
 title={Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation example},
 author={Morgado Ramirez, Dafne Zuleima and Rasha, Lara and Barbareschi, Giulia and Suzuki, Tatsuto and Caplan, Irving and McKinnon, Iain and Brett, Dan JL and Holloway, Catherine},
journal={Journal of Energy Storage},
volume={23},
pages={371--380},
year={2019},
publisher={Elsevier},
doi={10.1016/j.est.2019.01.027}
}
