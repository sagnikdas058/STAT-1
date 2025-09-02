# Age guessing experiment

# Install the package
install.packages("readxl")
library(readxl) # attach the library

## Find out your working directory
getwd()
setwd("C:/Users/kjana/Dropbox/2024-IndStatInstitute/teaching/2025-Augest-Nov/activity1")
getwd()

age.guess.data <-read_excel("activity1-data.xlsx") # import the data to R
View(age.guess.data)   # view the data 

head(age.guess.data)

cleaned.data=age.guess.data[1:30,2:11]
View(cleaned.data)

# Find the max of first column
max(cleaned.data[,2])

#### Compute the column max of each column of the cleaned data
col.max.guess.data=apply(cleaned.data,2,max)
print(col.max.guess.data)

#### Compute the column max of each column of the cleaned data
col.min.guess.data=apply(cleaned.data,2,min)
print(col.min.guess.data)

#### Compute the column mean of each column of the cleaned data
col.mean.guess.data=apply(cleaned.data,2,mean)
print(col.mean.guess.data)

#### Compute the column absolute mean of each column of the cleaned data
col.abs.mean.guess.data=apply(abs(cleaned.data),2,mean)
print(col.abs.mean.guess.data)

#### Compute the column absolute sd of each column of the cleaned data
col.sd.guess.data=apply((cleaned.data),2,sd)
print(col.sd.guess.data)
