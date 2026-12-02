MDS631 - Unit 7 Project
================

``` r
dental <- read.csv("final_data_mldc.csv")

# Clean dataset

# Keep only Age, Treatment, and Total.Paid columns
clean_dental <- dental[c("Age", "Treatment", "Total.Paid")]

# Rename 'Total.Paid' to 'Total_Bill' for easier referencing
colnames(clean_dental)[3] <- "Total_Bill"

# check for missing values - No missing data in any column
colSums(is.na(clean_dental))
```

    ##        Age  Treatment Total_Bill 
    ##          0          0          0

``` r
# convert the Treatment column to factor

clean_dental$Treatment <- as.factor(clean_dental$Treatment)

# Train regression model - Predicting Total_Bill based on Age and Treatment type

dental_model <- lm(Total_Bill ~ Age + Treatment, data = clean_dental)

summary(dental_model)
```

    ## 
    ## Call:
    ## lm(formula = Total_Bill ~ Age + Treatment, data = clean_dental)
    ## 
    ## Residuals:
    ##     Min      1Q  Median      3Q     Max 
    ## -6529.5   -74.2    25.5    67.7  5736.2 
    ## 
    ## Coefficients:
    ##                       Estimate Std. Error t value Pr(>|t|)    
    ## (Intercept)           1362.317    156.574   8.701  < 2e-16 ***
    ## Age                     -0.981      1.373  -0.715  0.47499    
    ## TreatmentBraces      13405.525    197.404  67.909  < 2e-16 ***
    ## TreatmentCleaning     -807.462    183.444  -4.402 1.21e-05 ***
    ## TreatmentCrown        1502.351    230.189   6.527 1.13e-10 ***
    ## TreatmentExtraction   -619.168    217.982  -2.840  0.00461 ** 
    ## TreatmentFilling      -492.777    236.073  -2.087  0.03714 *  
    ## TreatmentImplants    21974.658    207.790 105.754  < 2e-16 ***
    ## TreatmentOPD         -1164.322    152.730  -7.623 6.36e-14 ***
    ## TreatmentOPD + X-Ray -1029.025    152.612  -6.743 2.80e-11 ***
    ## TreatmentRCT          1766.648    229.987   7.682 4.16e-14 ***
    ## ---
    ## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
    ## 
    ## Residual standard error: 897.5 on 886 degrees of freedom
    ## Multiple R-squared:  0.9729, Adjusted R-squared:  0.9726 
    ## F-statistic:  3187 on 10 and 886 DF,  p-value: < 2.2e-16

``` r
# save trained model

saveRDS(dental_model, file = "dental_cost_model.rds")
```
