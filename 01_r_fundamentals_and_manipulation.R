# ===================================================================== ----
# R PROGRAMMING & DATA MANIPULATION FUNDAMENTALS: COMPLETE LEARNING LOG ----
# ===================================================================== ----
# 1. R Basics: Vectors, Data Types & Basic Operations ----
a<-1
a+2
a
1:6
die <- 1:6
a<-2
ls()
rm(a)
die-1
die/2
die*die
die+1:2
die+1:4
2:3+1:6
round(3.1415)
factorial(3)
mean(die)
round(mean(die))
sample(
  x=1:4, 
  size=2
  )
sample(
  x=die,
  size=1
)
sample(
  die,
  size=1
)
round(
  3.145,
  corners=2
)
args(round)
round(
  3.1415,
  digits=2
)
sample(
  die,
  size=1
)
sample(
  die,
  size=2
)
args(sample)
sample(
  die,
  size=2,
  replace=TRUE
)

dice <- sample(
  die,
  size=2,
  replace=TRUE
)
sum (dice)

die <- 1:6
dice <- sample(
  die,
  size=2,
  replace=TRUE
)
sum(dice)

# 2. Writing Custom Functions in R ----
roll <- function(){
  die<-1:6
  dice<- sample(
    die,
    size=2,
    replace=TRUE
  )
  sum(dice)
}
roll()


roll2<- function(){
  die<-1:6
  dice<-sample(
    die,
    size=2,
    replace=TRUE
  )
  dice
}
roll2()
roll3<- function(){
  dice<- sample(
    die,
    size=2,
    replace=TRUE
  )
  sum(dice)
}
roll3()
roll4 <- function(bones){
  dice<-sample(
    bones,
    size=2,
    replace=TRUE
  )
  sum(dice)
}
roll4()
roll4(bones=1:6)
roll5 <- function(bones = 1:6) {
  dice <- sample(
    bones,
    size=2,
    replace=TRUE
  )
  sum(dice)
}
roll5()
roll5( bones=1:8)
save.image()

fonksiyonum1 <- function(){
  degerler <- sample(
    1:10,
    size=3
  )
  sqrt(
    sum(
      degerler
    )
  )
}
fonksiyonum1()

fonksiyonum2 <- function(){
  degerler <- sample(
    1:5,
    size=3,
    replace = TRUE
  )
  round(
    mean(
      degerler
    )^2
  )
}
pi

fonksiyonum3 <- function(r){
  pi*r^2
}
fonksiyonum3(r=3)
fonksiyonum3(r=2)
die <- c(1, 2,3, 4, 5, 6 )
die  
is.vector(die)
bes <- 5
is.vector(bes)
length(bes)
length(die)
typeof(die)
text <- c(
  "Hello",
  "World"
)
typeof(text)
isimler <- c(
  "Ali",
  "Veli",
  "Ahmmet",
  "Zeynep"
)
typeof(isimler)
3>4
4<3
4>3
logic <- c( TRUE, FALSE, TRUE)
typeof(logic)
gender <- factor(
  c(
    "male",
    "female",
    "female",
    "male"
  )
)
list1 <- list(
  100:129,
  "R",
  list(
    TRUE,
    FALSE
  ))
list1
list2 <- list(
  c(
    "R",
    "Programlama"
  ),
  c(1,
    2,
    3
    ),
  list(
    c(
      TRUE,
      FALSE
    ),
    1
))
list2

list3 <- list(
  "1",
  list(
    1,
    TRUE
  ),
  list(
    c(
      "R",
      "Programlama"
    ),
    1:10
  ),
  TRUE,
  FALSE,
  TRUE
)
list3

# 3. Data Structures & Subsetting (Data Frames, Lists, Matrices) ----
df <- data.frame(
  isim = c(
    "Ali",
    "Ahmet",
    "Zeynep"
  ),
  sinif = c(
    1,
    4,
    3
  ),
  not = c(
    3.2,
    2.89,
    2.76
  )
)
View (df)
x <- read.csv("notlar.csv", header=TRUE)
View(x)
write.csv(
  x,
  file = "notlar2.csv",
  row.names = FALSE
)
View(x)
x [1,1]
x [1, c(1,2,3)]
x[1,1:3]
x[1, ]
new <- x[1,]
View(new)
x [c(1,1), ]
vec <- c(
  6,
  1,
  3,
  6,
  10,
  5
)
vec [ c(1,2,3)]
vec[ 1:3]
vec[ c(1,6)]
vec[c(2,2)]
vec[c(1, 6, 1, 6)]
x[ c(1,2),1]
x[ c(1,2), ]
x[ c(1,2), c(1,2,3)]
x[ c(1,2), 1:3]
x[ c(1,2),c(1,2)]
new1 <- x[c(1,2),c(1,2)]
x[c(1,2),1]
x [ ,3]
x[1000, ]
nrow(x)
x[nrow(x), ]
x[100, c(2,3)]
x[1, ]
x[ ,1]
x[ ,c(1,3)]
x[-1, ]
x[-(2:1000), ]
x[-(2:nrow(x)), ]
x[1, ]
x[-(2:nrow(x)), ]
x[c(-1,1), ]
x[-1,1]
x[-c(1, 3, 5), ]
x[ ,-3]
x[-3,-1]
x[1, c(TRUE, TRUE, FALSE)]
vec[c(FALSE,TRUE,FALSE,TRUE, FALSE, TRUE)]
3>4
3<4
x[1, c("isim", "sinif", "not")]
x[ ,"not"]
x$not
mean(
  x$not
)
median(
  x$not
)
vec <- c(0, 0, 0, 0, 0, 0)
vec[1]
vec[1] <- 1000
vec
vec [4:6] <- vec [4:6] + 1
vec
vec [7] <- 0
vec
x1 <- x
x1$new <- 1:1000
View(x1)
x1$new <- NULL
View(x1)
save.image()
notlar1 <- x[25:100, ]
View(notlar1)
x$not
set.seed(12345)
x$not[sample(
  1: nrow(x),
  size= 5
)]
set.seed(12345)
indis1 <- sample(
  1: nrow(x),
  size= 5
)
x$not[indis1]
x[indis1, ]
View(x)
x[c(1,3,10), ]
x$not [c(1, 3, 10)]
mean(
  x$not[c(1, 3, 10)])
notlar_ilk_uc <- x$not[c(1, 3, 10)]
mean(notlar_ilk_uc)
View(x)
1<2
3<4
5>6
1> c(0, 1, 2)
1 %in% c(3, 4, 5)
c(1,2) %in% c(3,4,5)
c(1,2,3) %in% c(3,4,5)
c (1,2,3,4) %in% c(3,4,5)
x$sinif 
x$sinif == 3
x[x$sinif==3, ]
x$not[x$sinif==3]
mean(
  x$not[x$sinif==3]
)
not_sinif_3 <- x$not[x$sinif==3]
mean( not_sinif_3)
round(
  mean(
    not_sinif_3
  ),
  digits=2
)
sum(
  notlar_ilk_uc
)
sum(TRUE)
sum(FALSE)
x$isim == "Ali"
sum(x$isim=="Ali")
x$not[x$isim=="Ali"]
mean(x$not[x$isim=="Ali"])
round(
  mean(
    x$not[x$isim=="Ali"]
  ),
  digits=2
)
x2 <- x
x2$sinif [x2$sinif==3] <- 4
sum (x2$sinif==3)
x3 <- x
x3
x3$sinif!=1
x3[x3$sinif !=1, ]
x3 <- x3[x3$sinif !=1, ]
sum(x3$sinif==1)
View(x3)
x3 <- x
x3$sinif %in% c(2,3,4)
x3 <- x3[ x3$sinif %in% c(2,3,4), ]
sum(x3$sinif==1)
x3$sinif == c(2,3,4)
x[x$sinif==3 | x$sinif==4, ]
x[x$sinif %in% c(3,4), ]
x[x$sinif==c(3,4), ]


x$not < mean(x$not) - (2*sd(x$not)) |
  x$not > mean(x$not) + (2*sd(x$not))
sum(
  x$not < mean(x$not) - (2*sd(x$not)) |
    x$not > mean(x$not) + (2*sd(x$not))
)
x4 <- x[x$not < mean(x$not) - (2*sd(x$not)) |
          x$not > mean(x$not) + (2*sd(x$not)), ]
View(x4)
save.image()
x$sinif == 4 & x$isim == "Ali"
sum(
  x$sinif==4 & x$isim=="Ali"
)
x$not [x$sinif==4 & x$isim=="Ali"]
mean(
  x$not [ x$sinif==4 & x$isim=="Ali"]
)
round(
  mean(
    x$not[x$sinif==4 & x$isim=="Ali"]
  ),
  digits = 2
)
x$sinif==3 | x$sinif==4
x[ x$sinif==3 | x$sinif==4, ]
x$sinif %in% c(3,4)
x[ x$sinif %in% c(3,4), ]
sum(
  x$sinif==3 | x$sinif==4
)
sum(
  x$sinif %in% c(3,4)
)
sum(x$sinif==c(3,4))
x$not < mean(x$not) - (2*sd(x$not)) |
  x$not > mean(x$not) + (2*sd(x$not))
sum(
  x$not < mean(x$not) - (2*sd(x$not)) | 
    x$not > mean(x$not) + (2*sd(x$not))
)
x5 <- x[x$not < mean(x$not) - (2*sd(x$not)) | 
          x$not > mean(x$not) + (2*sd(x$not)), ]
View(x5)


set.seed(12345)
ortalama_tumu <- mean(x$not)
ortalama_random <- mean(ortalama_random)
ortalama_random <- x$not[sample(
  1:nrow(x),
  10
)]
100* ((ortalama_tumu - ortalama_random)/ortalama_tumu)
mean(
  x$not[x$sinif==1]
) - 
  mean(
    x$not[x$sinif==4]
  )
alt_sinir <- mean(
  x$not[x$sinif==3] - (
    2*sd(x$not[x$sinif==3])
  )
)
ust_sinir <- mean(
  x$not[x$sinif==3] + (
    2*sd(x$not[x$sinif==3])
  )
)
paste0(
  alt_sinir,
  " < not < ",
  ust_sinir
)
paste0(
  round(
    alt_sinir,
    digits = 2
  ),
  " < not < ",
  round(
    ust_sinir,
    digits=2
  )
)


# Working with Missing Data (NA) ----


vec_na <- c( NA, 1:50)
vec_na
mean(vec_na)
mean(
  vec_na,
  na.rm = TRUE
)
mean(1:50)
c(1, 2, 3, NA)==NA
is.na(NA)
vec_na2 <- c(1, 2, 3, NA)
is.na(vec_na2)
!is.na(NA)
!is.na(vec_na2)
vec_na2 [!is.na(vec_na2)]
x6 <- x
set.seed (12345)
x6$not[sample(
  1:nrow(x),
  size=60
)] <- NA
View(x6)
mean(
  x6$not,
  na.rm = TRUE
)

sum(
  is.na(x6$not)
)
mean(
  is.na(x6$not)
)
!is.na(x6$not)
x7 <- x6[!is.na(x6$not), ]
sum(
  is.na(
    x7$not
  )
)


# Data Manipulation Practice: nycflights13 ----

install.packages("tidyverse")
library(tidyverse)
install.packages("nycflights13")
library(nycflights13)
View(flights)

filter(
  flights,
  month==1,
  day==1
)

jan1 <- filter(
  flights,
  month==1,
  day==1
)
View(jan1)

( dec25 <- filter(
  flights,
  month==12,
  day==25
))

filter(
  flights,
  month == 11 | month == 12
)
filter(
  flights,
  month %in% c(11,12))

filter(
  flights,
  arr_delay <= 120,
  dep_delay <= 120
)

filter(
  flights,
  arr_delay >= 120
)

filter(
  flights,
  dest== "IAH" | dest== "HOU"
)
filter(
  flights,
  dest %in% c("IAH", "HOU")
)

View(airlines)
airlines [grepl("United|American|Delta", airlines$name), ]
filter(airlines, grepl("United|American|Delta", name))

filter(
  flights,
  carrier %in% c("AA", "DL", "UA")
)

filter(
  flights,
  month >=7,
  month <=9)

filter(
  flights, month %in% 7:9
)

filter(
  flights,
  arr_delay > 120,
  dep_delay <= 0
)

filter(
  flights, 
  is.na(dep_delay)
)

arrange(
  flights,
  year,
  month,
  day
)
arrange(
  flights,
  desc(dep_delay)
)
head(
  arrange(
    flights,
    desc(
      distance/air_time
    )
  )
)
arrange(
  flights,
  desc(distance)
)
arrange(
  flights,
  desc(air_time))

select(
  flights,
  year,
  month,
  day
)
select(
  flights,
  year:day
)

select(
  flights,
  -(year:day)
)

flights_sml <- select(
  flights,
  year:day,
  dep_delay,
  arr_delay,
  distance,
  air_time
)
View(flights_sml)

flights_sml <- mutate(
  flights_sml,
  gain=dep_delay-arr_delay,
  speed=distance/air_time*60
)
View(flights_sml)
arrange(
  flights_sml,
  desc(speed)
)
summarise(
  flights,
  delay = mean(
    dep_delay,
    na.rm=TRUE
  )
)
by_day <- group_by(
  flights,
  year,
  month,
  day
)
by_day
summarise(
  by_day,
  delay = mean(
    dep_delay,
    na.rm=TRUE
  )
)
by_day_mean_delay <- summarise(
  by_day,
  delay = mean(
    dep_delay,
    na.rm=TRUE
  )
)
View(by_day_mean_delay)

by_month <- group_by(
  flights,
  year,
  month
)
by_month
summarise(
  by_month,
  delay = mean( dep_delay, na.rm=TRUE)
)
by_dest <- group_by(
  flights,
  dest
)
delay_dest <- summarise(
  by_dest,
  count = n(),
  dist = mean(distance, na.rm=TRUE),
  delay = mean(arr_delay, na.rm=TRUE)
)
View(delay_dest)

delays <- flights %>%
  group_by(dest) %>%
  summarise(
    count=n(),
    dist=mean(distance, na.rm=TRUE),
    delay=mean(arr_delay, na.rm=TRUE)
  )
View(delays)

not_cancelled <- flights %>%
  filter(
    !is.na(dep_delay),
    !is.na(arr_delay)
  )
number_carrier <- not_cancelled %>%
  group_by(dest) %>%
  summarise(carriers=n_distinct(carrier)) %>%
  arrange(desc(carriers))
View(number_carrier)

not_cancelled %>%
  group_by(year, month, day) %>%
  summarise(
    first = min(dep_time),
    last= max(dep_time)
  )

not_cancelled %>%
  group_by(year, month, day) %>%
  summarise(n_early=sum(dep_time<500))

not_cancelled %>%
  group_by(year, month, day) %>%
  summarise(hour_prop=mean(arr_delay>60))

flights %>%
  group_by(carrier) %>%
  summarise(arr_delay=mean(arr_delay,na.rm=TRUE)) %>%
  arrange(desc(arr_delay))
filter(
  airlines, carrier=="F9"
)

popular_dest <- flights %>%
  group_by(dest) %>% 
  summarise(travels=n()) %>%
  arrange(desc(travels))
View(popular_dest)
View(filter(
  airports,
  faa=="ORD"|faa=="ATL"
))
