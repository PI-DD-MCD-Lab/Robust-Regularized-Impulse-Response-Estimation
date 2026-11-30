# Robust Regularized Impulse Response Estimation

MATLAB source accompanying **Regularized System Identification in the Presence of Outliers: a Variational EM Approach**.

## Setup

Download both MAT files from the [dataset folder](https://cuhko365-my.sharepoint.com/:f:/g/personal/tschen_cuhk_edu_cn/IgCvo19aMJhMRrRHV1dhJcp4AZ-Fg6wbJp9sI-wqY9R74Ko?e=5TbwhM) and place them in this repository root. Keep their original filenames. In MATLAB, change the current folder to this repository and run `mkdir('out')` before experiments.

The source uses System Identification Toolbox, Control System Toolbox, Optimization Toolbox, and Statistics and Machine Learning Toolbox functions. `metaBatchRun.m` additionally uses Parallel Computing Toolbox and `combvec` (Deep Learning Toolbox).

## Entry points

- `varfir5.m`: main estimator; its built-in example loads `water_tank_data_paper.mat`.
- `batch_run2.m`: simulation comparison using `generatedSystems3.mat`.
- `metaBatchRun.m`: parameter sweep; writes results to `out/`.
- `evaluateRuns2.m` and `varfirPlot.m`: evaluation and plotting helpers.
- `make_sys3.m`: random system generator.

## Dataset

[Download the dataset](https://cuhko365-my.sharepoint.com/:f:/g/personal/tschen_cuhk_edu_cn/IgCvo19aMJhMRrRHV1dhJcp4AZ-Fg6wbJp9sI-wqY9R74Ko?e=5TbwhM)

- `generatedSystems3.mat`: pre-generated systems used by the simulation driver.
- `water_tank_data_paper.mat`: water-tank example data.

Data are distributed separately from the code. Extract them into the root rather than a nested directory because the original scripts use relative filenames.

## Release notes

The MATLAB sources are preserved byte-for-byte from the supplied `chen2020outlier.zip`; OS metadata and datasets are excluded from this code repository. Existing third-party copyright notices are retained. The repository's existing LICENSE is unchanged.

This packaging release has not been validated by executing the MATLAB experiments. The optional Student-t simulation branch in `batch_run2.m` references `dof` without an active assignment; the supplied parameter-sweep driver uses the Gaussian-mixture (`GM`) branch.
