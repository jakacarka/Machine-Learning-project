
dental <- read.csv("final_data_mldc.csv")

# Clean dataset

# Keep only Age, Treatment, and Total.Paid columns
clean_dental <- dental[c("Age", "Treatment", "Total.Paid")]

# Rename 'Total.Paid' to 'Total_Bill' for easier referencing
colnames(clean_dental)[3] <- "Total_Bill"

# check for missing values - No missing data in any column
colSums(is.na(clean_dental))

# convert the Treatment column to factor

clean_dental$Treatment <- as.factor(clean_dental$Treatment)

# Train regression model - Predicting Total_Bill based on Age and Treatment type

dental_model <- lm(Total_Bill ~ Age + Treatment, data = clean_dental)

summary(dental_model)

# save trained model

saveRDS(dental_model, file = "dental_cost_model.rds")

