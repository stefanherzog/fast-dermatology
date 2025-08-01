# Modeling discrimination ability and evidence accumulation of dermatologists under time pressure

This summarizes the R code and analysis plans that have been preregistered for analyzing the full data set of the above mentioned project. 


# Overview 

| file/folder | contains |
|:--|:--|
| `analysis/` | Rmd analysis files |
| `code/` | R scripts |
| `data/` | Raw data |
| `output/` | Processed files (processed data, model files, figures) | 
| `public/` | Project webpage | 
| `_workflowr.R` | For workflowR management |
| `_workflowr.yml` | For workflowR management |
| `fast-dermatology.Rproj` | RStudio project file | 


# What has changed from the initial preregistration? 

On July 23 2018 we uploaded our initial preregistration on OSF (see <https://osf.io/kzemr> and [`prereg1.pdf`](https://osf.io/7cux9)).

On September 20 2023 we registered an addendum on OSF. In short, the addendum said the following (see <https://osf.io/s2bjk> for the full addendum): Due to the complexity of our planned analyses, we have decided to modify our preregistration approach. Instead of specifying exact model details beforehand, we will use data partitioning and a holdout sample strategy (see [Srivastava, 2018](https://doi.org/10.31234/osf.io/bwr48)). We will create a stratified random subsample of 20% of participants as an exploration dataset, develop our full analysis pipeline based on this subset, and preregister the complete analysis code. We will then apply this preregistered analysis to the full dataset, pooling the exploration and holdout samples. If challenged, we are open to re-running the analysis on just the holdout dataset. We will document any deviations from the preregistered analysis and consider robustness checks or multiverse analysis if substantial changes are needed.

In this repository we implement this full analysis pipeline. The code preregistered here has been developed on a subset of 20% of the processed participant data, but before seeing the full data. By that we follow a data partitioning approach as described in [Srivastava (2018)](https://doi.org/10.31234/osf.io/bwr48). While we, for the majority of the choices, follow the initial preregistration, we have made a number of changes in this preregistration that have partly been informed by the above mentioned subset of the data. We plan to apply this preregistered code to the full data set, and will only make changes where necessary or where we as a team consider them justified. Any changes to the preregistered code will be documented using a git-diff of the initial preregistration code and the final code. We will provide explanations for each substantive change, including the rationale behind the modification and its potential impact on the results.

Below follows an overview of the specific changes made in this preregistration, compared to the initial preregistration: 


## 1. Specific R code 

We have developed specific R code for formatting and transforming the data, running the models, and hypotheses testing (see mostly the [`analysis/`](/analysis) folder). 


## 2. Hypotheses 

In the document [`hypotheses.Rmd`](/analysis/hypotheses.Rmd), we have specified precisely:

a. our general approach, 
b. what sub-parts each hypothesis consists of, 
c. how each sub-hypothesis will be tested in R, 
d. how the posterior distribution could be plotted. 
      
While the variables **Experience** and **Case difficulty** were already planned to be treated continuously in the initial preregistration, a binary wording (e.g., experts/novices) was used inside the hypotheses for ease of interpretation. We now consider a continuous description of the variables (e.g., more/less experienced) to be more precise and thus changed some already existing hypotheses with respect to their wording. 

We have added a number of additional hypotheses to look at some aspects of the data in more detail. Thus, the numbering of the already existing hypothesis has changed. When referring to a numbered hypothesis (e.g., H5), we mean the hypothesis as it is described in the [`hypotheses.Rmd`](/analysis/hypotheses.Rmd) file and *not* the number of the hypothesis in the old preregistration. 

What exactly have we changed about the hypotheses? (For further details, see the [`hypotheses.Rmd`](/analysis/hypotheses.Rmd) file.) 

- We have added H1: "Decrease in accuracy under (high) time pressure." 
- We have added H2: "Sanity check: Lower accuracy for more difficult items." 
- We have added H3: "High time pressure is less detrimental for more easy items."  
- H4 was H1 in the preregistration from before the data collection. 
- We have added H5: "Sanity check: Positive interaction between experience and difficulty." 
- H6 was H2 in the preregistration from before the data collection. 
- H7 was H3 in the preregistration from before the data collection. 
- We have removed which was H4 in the preregistration from before the data collection, as we already look at the effects of time pressure through the lens of the other hypotheses. 

  
 
## 3. Measure of diagnostic performance 

In the initial preregistration, diagnostic performance was proposed to be measured by sensitivity, specificity, and balanced accuracy. Balanced accuracy is calculated as the average of sensitivity and specificity, and (same as both other measures) is dependent on the individual choice-threshold. In contrast, the signal detection framework allows to distinguish between a measure of bias (the individual threshold, also called $c$) and discrimination ability ($d'$). In this framework, discrimination is thus threshold-independent and provides a measure of how good a diagnostician is in distinguishing signal from noise. Together with the fact that it is elegant to implement SDT in a mixed-level regression framework, we therefore decided to use discrimination ability as the measure of diagnostic performance when testing our hypotheses. 
    

## 4. Experience variable 

In the initial preregistration, we proposed to calculate an experience index ($exp$) for each dermatologist by averaging their respective percentile ranks on two variables (number of years of experience in dermoscopy and number of patients seen by dermoscopy per month during the last 5 years). For the case that the two variables would not correlate at least moderately (i.e., Spearman correlation $r_s < .25$), we preregistered to run the corresponding analyses separately for the two variables.

We decided on slightly diverging from this approach: If the two variables do not correlate at least moderately, we will use only the variable that is more predictive of performance in the control group.



## 5. Case difficulty 

According to the initial preregistration, a higher case difficulty is akin to a higher predicted probability that an image is going to be classified correctly. As this could be considered somewhat counter-intuitive, we decided to code case difficulty in the opposite direction for ease of interpretation. Thus, higher difficulty values would indicate a lower predicted probability to be correctly classified (as based on previous data). Note that we use the terms "case difficulty" and "item difficulty" interchangeably.



## 6. Post-stratification 

The *Harris Interactive Physician Panel*, from which the participants of the study were sampled, is representative of the general U.S. physician population and is continuously authenticated with the [American Medical Association’s Masterfile](https://www.ama-assn.org/about/physician-professional-data/ama-physician-professional-data). To simplify our analyses we decided to refrain from using poststratification weights. We therefore also will not compare the statistical models with and without poststratification weights. 

    
    

## 7. Modeling approach 

As preregistered, our analyses will be performed with Bayesian mixed-effects regression models using the R package [brms](https://cran.r-project.org/web/packages/brms). After developing the R code on 20% of the participants from the full data set, we decided on testing the hypotheses with models following the framework of signal detection theory (SDT).

Next to testing the hypothesized effects on accuracy via effects on $d'$ in the SDT framework, we also plan to explore the effects on the response criterion ($c$ or $\log(\beta)$), studying potential decision biases as part of the exploratory analyses. 

Further, we will model the data with a drift diffusion model (DDM) to get a deeper understanding of what changes in which cognitive parameters likely lead to the changes observed within the SDT framework. The DDM parameters we plan to investigate are mentioned under the "Further planned analyses" section in the [`hypotheses.Rmd`](/analysis/hypotheses.Rmd) document. 

For both the DDM and SDT model, we use weakly informative and, for the case of the DDM, we also set initialization values to aid model fit. The exact model specifications are preregistered and specified in the [`models_run.Rmd`](analysis/models_run.Rmd) document. These model specifications have relatively complex random effect structures for participants and stimuli (random intercepts, random slopes, and correlation term), which we derived from the design of the study and theoretical considerations. If a model does not converge, first, we will increase the number of MCMC iterations and see whether this resolves the issue. If that does not resolve the issues, we will check for degenerate random effects (see [Bates et al., 2015](https://arxiv.org/abs/1506.04967)) and, if there are none or removing them does not help with convergence, we will use more informative priors. 


## 8. Miscellanea 

In our original preregistration [`prereg1.pdf`](https://osf.io/7cux9) we said that the time-pressure condition will be contrast coded. To aid the interpretability of the model’s coefficients, we decided to use a treatment coding where the control condition is the reference level. Note that this amounts to only a reparameterization of a model and thus does not change any conclusions. 
