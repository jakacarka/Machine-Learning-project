dentalplumber
================

``` r
library(plumber)
```

    ## Warning: package 'plumber' was built under R version 4.5.3

``` r
model <- readRDS("dental_cost_model.rds")

#* @apiTitle Dental Clinic Cost Prediction API
#* @apiDescription Predicts the total amount paid based on patient age and treatment type.

#* Predict the total bill amount
#* @param Age:numeric The age of the patient
#* @param Treatment:character The type of treatment (e.g., "Braces", "OPD", "Cleaning")
#* @post /predict
function(Age, Treatment) {
    Age = as.numeric(Age)
    Treatment = as.character(Treatment)
    model <- readRDS("dental_cost_model.rds")
    newdata <- data.frame(Age = Age, Treatment = Treatment)
    predict(model, newdata)
}
```

    ## function (Age, Treatment) 
    ## {
    ##     Age = as.numeric(Age)
    ##     Treatment = as.character(Treatment)
    ##     model <- readRDS("dental_cost_model.rds")
    ##     newdata <- data.frame(Age = Age, Treatment = Treatment)
    ##     predict(model, newdata)
    ## }
