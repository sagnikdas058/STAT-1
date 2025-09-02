### Age guessing experiment

# Install the package
install.packages("readxl")
library(readxl) #attach the library

## Find out your working directory
getwd()
setwd("C:\\Users\\R O G\\Downloads\\STATISTICS-1")
getwd()

activity1_data <-read_excel("C:\\Users\\R O G\\Downloads\\STATISTICS-1\\activity1-data.xlsx")
View(activity1_data)  # view the data

head(activity1_data)


cleaned.data=activity1_data[1:30,2:11]
View(cleaned.data)

#Find the max of first column
max(cleaned.data[,2])

#### Compute the column max of each column of the cleaned data
col.max.guess.data=apply(cleaned.data,2,max)
print(col.max.guess.data)

#### Compute the column min of each column of the cleaned data
col.min.guess.data=apply(cleaned.data,2,min)
print(col.min.guess.data)

#### Compute the column mean of each column of the cleaned data
col.mean.guess.data=apply(cleaned.data,2,mean)
print(col.mean.guess.data)

#### Compute the column mean of each column of the cleaned data
col.abs.mean.guess.data=apply(abs(cleaned.data),2,mean)
print(col.abs.mean.guess.data)
range(col.abs.mean.guess.data)
#### Compute the sd of each column of the cleaned data
col.sd.guess.data=apply((cleaned.data),2,sd)
print(col.sd.guess.data)
range(col.sd.guess.data)
