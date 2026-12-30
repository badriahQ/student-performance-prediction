# Student Performance Prediction in R

Can we predict which students will fail from their study habits and background? We tested this with logistic regression in R, and found that a **93.9% accuracy score can hide a model that does not work**.

## What happened

About 94% of the students in the dataset passed. The model learned to predict "Pass" for everyone:

| | Actually failed | Actually passed |
|---|---|---|
| **Predicted fail** | 0 | 0 |
| **Predicted pass** | 91 | 1,409 |

Accuracy on the test set was 93.93%, but the model identified **none of the 91 students who failed**, and those were the students we wanted to find.

![Number of students who passed and failed](pass_fail_distribution.png)

## Why

- **Imbalanced classes:** with so few failures, always predicting "Pass" already gives high accuracy.
- **Weak predictors:** none of the variables was statistically significant at the 5% level. That includes attendance (p = 0.29), study hours (p = 0.60), stress level (p = 0.24), and sleep (p = 0.38).
- **No separation:** the predicted probabilities of passing fall between about 0.90 and 0.97 for students who passed and for students who failed.

![Predicted probability of passing for both groups](predicted_probability.png)

## What we learned

- Check the class balance before trusting accuracy.
- Compare every model with a simple baseline, such as always predicting the most common class.
- For rare outcomes, report recall, precision, and ROC-AUC along with the confusion matrix.

## Next steps

- Use class weights or resampling, and tune the decision threshold.
- Look for data with stronger predictors, such as grades from earlier semesters.

## Approach

1. **Target:** created `Pass_Fail`, where a total score of 60 or above is a pass.
2. **Predictors:** gender, department, attendance, weekly study hours, stress level, and sleep hours.
3. **Checks:** found no missing values and no duplicate rows.
4. **Split:** 70% training and 30% testing.
5. **Model:** logistic regression with `glm()`, and plots with `ggplot2`.

## Dataset

[Students Grading Dataset](https://www.kaggle.com/datasets/mahmoudelhemaly/students-grading-dataset) from Kaggle, with 5,000 students.

## How to run

1. Download the dataset from Kaggle and save it as `Students Performance Dataset.csv` next to the script.
2. Install the plotting library: `install.packages("ggplot2")`
3. Run `student_performance.R`.

## About

Team project by four Data Science students at the University of Jeddah for the Introduction to Data Science course (CEDS 311).
