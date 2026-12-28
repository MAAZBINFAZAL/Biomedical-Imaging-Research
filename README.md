# Biomedical imaging research

**Maaz Bin Fazal · Grand Valley State University**

Can a segmentation mask overlap a reference more closely and still produce a worse measurement? In the kidney CT study, boundary refinement improved overlap in all 15 test cases, but reduced absolute volume error in only five. In the cardiac study, automated estimates followed the variation in manual measurements while consistently overestimating the affected area.

[Kidney CT report](kidney/report.pdf) · [Myocardial infarct report](infarct/report.pdf) · [Image processing](image-processing) · [Plotting code](analysis/plot.py)

![Mean kidney overlap against volume error and paired manual and automated infarct estimates](figures/comparison.png)

The chart uses [kidney summary statistics](kidney/results.csv) and [slice measurements](infarct/results.csv) transcribed from the reports. To regenerate it from the repository root, install Matplotlib and run `python analysis/plot.py`. No scans are needed for the chart.

## Kidney segmentation and volumetry

The KiTS19 analysis measures kidney tissue (label 1) excluding tumor tissue. The development set contained 45 cases and the held-out test set contained 15. The network split the development cases into 40 training and five validation cases.

| Implementation | Mean test Dice | Mean absolute volume error |
| --- | ---: | ---: |
| [Intensity and morphology](kidney/KidneyIntensity60.m) | 81.69% | 68.27 mL |
| [Boundary refinement](kidney/KidneyBoundary60.m) | 82.34% | 70.28 mL |
| [2.5D U-Net](kidney/KidneyMethod3_MyDrive.ipynb) | 88.42% | 47.16 mL |

![Kidney CT with reference mask, prediction and contour comparison](figures/kidney.jpg)

*Case 00020, slice 36. The reference and predicted contours help locate differences that a single volume measurement can hide.*

**Running the methods**

1. Supply [KiTS19](https://github.com/neheller/kits19) cases in separate development and test folders. Each case directory should contain imaging and segmentation NIfTI files.
2. In MATLAB with Image Processing Toolbox, run `KidneyIntensity60` and select the two folders. Run `KidneyBoundary60` and select the resulting `KidneyIntensityResults` directory.
3. For the network, open the linked notebook in Colab. Follow its storage instructions and model attribution notes. The comparison chart and tables use the December 14 analysis. The linked report is the final submission. The notebook has not been independently matched to the training run.

## Myocardial infarct quantification

The [conventional MATLAB pipeline](infarct/03_Code/Automated_TTC_Infarct_Analysis_Conventional.m) uses tissue color in CIELAB space and Otsu thresholding. The [frequency-domain pipeline](infarct/03_Code/Automated_TTC_Infarct_Analysis_FrequencyDomain.m) explores the effect of smoothing on segmentation.

![TTC photographs and paired manual and automated masks](figures/infarct.jpg)

*From left to right, each row shows the original slice, two tissue masks, and two infarct masks.*

The conventional estimates exceeded manual Fiji measurements by **18.33 percentage points on average**. All four test slices came from a single heart. The frequency-domain comparison was visual, so the paired measurements only describe the conventional pipeline.

**Running the methods** — Place the input folders `Training`, `Test` and `05_Manual_Tracing` under `infarct/` or edit the configuration near the top of each script. Run the scripts from `03_Code`. The original input datasets and trained weights are separate from this repository.

## Image processing

- [High-pass filtering](image-processing/HighPass.m) compares ideal, Butterworth and Gaussian filters on `TestPattern.tif`.
- [Laplacian filtering](image-processing/Laplacian.m) compares spatial and frequency-domain implementations on `Moon.tif`.

Supply the images in the MATLAB working directory. These studies are research demonstrations and have not been validated for clinical use.
