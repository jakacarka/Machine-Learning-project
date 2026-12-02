# MDS 631 - Unit 7 Project: Dental Clinic Cost Prediction API

This repository contains the machine learning model training pipeline, REST API deployment script, 
and project documentation for predicting total dental clinic treatment bills based on patient age and treatment type.

## Project Overview

Using anonymized patient records from a dental clinic (`final_data_mldc.csv`, $n = 897$), 
a multiple linear regression model was trained in Base R (`lm()`) to estimate `Total_Bill` from patient `Age` and `Treatment` category ($R^2 = 0.9729$). 
The trained model is serialized to disk and deployed as a local REST API using the R `plumber` package.

## Repository Contents

* **[MDS631---Unit-7-Project.md](MDS631---Unit-7-Project.md)** – Knitted GitHub Markdown report containing the data cleaning workflow, missing-value verification, regression model training, and full `summary()` output. *(Source file: `MDS631---Unit-7-Project.Rmd`)*
* **[dentalplumber.R](dentalplumber.R)** – Plumber REST API script defining the `POST /predict` endpoint for generating real-time cost predictions. *(Also available in rendered Markdown format as [dentalplumber.md](dentalplumber.md))*
* **[dental_cost_model.rds](dental_cost_model.rds)** – Pre-trained linear regression model artifact ready to be loaded directly by the API.
* **[Unit 7 Project Deployment Summary.pdf](Unit%207%20Project%20Deployment%20Summary.pdf)** – Project summary covering dataset rationale, model architecture, Swagger UI testing instructions, and real-world deployment considerations.

## How to Run and Test the API

1. Ensure the `plumber` package is installed in R (`install.packages("plumber")`).
2. Place `dentalplumber.R` and `dental_cost_model.rds` in the same R working directory.
3. Run the following commands in the R console to start the server:
   ```r
   library(plumber)
   pr <- plumb("dentalplumber.R")
   pr$run(port = 33000)
   ```
4. When the Swagger UI opens in your browser, select **Try it out**.
5. Enter sample inputs (e.g., `Age`: `45`, `Treatment`: `Braces`) and click **Execute** to view the predicted bill amount in the server response.
