install.packages(c("ggplot2", "dplyr", "ggpubr", "corrplot", "BSDA"))

# Load libraries
library(ggplot2)
library(dplyr)
library(ggpubr)
library(corrplot)
library(BSDA)

# Preview the dataset
head(house.data)
summary(house.data)

# ---------------------------------------------
# 1. CENTRAL LIMIT THEOREM (Sampling distribution of means)
set.seed(123)
sample_means <- replicate(1000, mean(sample(house.data$price, 50, replace = TRUE)))
hist(sample_means, main="CLT - Sampling Distribution of Means", xlab="Sample Mean", col="skyblue", breaks=30)
abline(v=mean(house.data$price), col="red", lwd=2, lty=2)

# ---------------------------------------------
# 2. MEAN, VARIANCE, STANDARD DEVIATION
mean_price <- mean(house.data$price)
var_price <- var(house.data$price)
sd_price <- sd(house.data$price)

# Print them
cat("Mean Price:", mean_price, "\n")
cat("Variance:", var_price, "\n")
cat("Standard Deviation:", sd_price, "\n")

# ---------------------------------------------
# 3. QUARTILES
quartiles <- quantile(house.data$price, probs = c(0.25, 0.5, 0.75))
print(quartiles)

# ---------------------------------------------
# 4. WEIGHTED MEAN
weighted_sqft <- weighted.mean(house.data$sqft_living, w = house.data$price)
cat("Weighted Mean of sqft_living (by price):", weighted_sqft, "\n")

# ---------------------------------------------
# 5. COEFFICIENT OF VARIATION
cv_price <- sd_price / mean_price
cat("Coefficient of Variation:", cv_price, "\n")

# ---------------------------------------------
# 6. CORRELATION MATRIX
numeric_data <- house.data %>%
  select(price, bedrooms, bathrooms, sqft_living, sqft_lot, floors, sqft_above, sqft_basement)

cor_matrix <- cor(numeric_data, use="complete.obs")
corrplot(cor_matrix, method="color", type="lower", tl.cex = 0.8)

# ---------------------------------------------
# 7. REGRESSION (Y on X)
model_y_on_x <- lm(price ~ sqft_living, data = house.data)
summary(model_y_on_x)

# Scatter + regression line
ggplot(house.data, aes(x = sqft_living, y = price)) +
  geom_point(alpha = 0.3, color = "darkblue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(title = "Regression: Price ~ Sqft Living", x = "Sqft Living", y = "Price")

# Residual plot
plot(model_y_on_x$residuals, main = "Residuals of Price ~ Sqft Living", col="purple")

# QQ plot for normality of residuals
qqnorm(model_y_on_x$residuals)
qqline(model_y_on_x$residuals)

# ---------------------------------------------
# 8. REGRESSION (X on Y)
model_x_on_y <- lm(sqft_living ~ price, data = house.data)
summary(model_x_on_y)

# ---------------------------------------------
# 9. RANK CORRELATION (SPEARMAN)
rank_corr <- cor(house.data$price, house.data$sqft_living, method = "spearman")
cat("Spearman Rank Correlation (price & sqft_living):", rank_corr, "\n")

# ---------------------------------------------
# 10. HYPOTHESIS TESTING

# T-test: Is the average price different from $500,000?
t_test_result <- t.test(house.data$price, mu = 500000)
print(t_test_result)

# Z-test: Assuming population SD is known (e.g., 200000)
z_test_result <- z.test(house.data$price, mu = 500000, sigma.x = 200000)
print(z_test_result)
  
