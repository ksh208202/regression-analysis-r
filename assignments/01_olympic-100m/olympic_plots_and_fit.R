if(!require(readxl)) {
  install.packages("readxl")
  library(readxl)
}

###########################
dfrm1 <- read_xlsx("data/olympic_100m.xlsx",sheet=1)
dfrm1 <- data.frame(dfrm1)
str(dfrm1)

plot(여자24~연도,data=dfrm1)
plot(여자24~연도,xlim=c(1896,2028),data=dfrm1)

##############################
dfrm2 <- read_xlsx("data/olympic_100m.xlsx",sheet=2)
dfrm2 <- data.frame(dfrm2)
str(dfrm2)

plot(기록24~연도,xlim=c(1896,2028),data=dfrm2)

plot(기록24~연도,xlim=c(1896,2028),pch=성별,data=dfrm2) #pch = point character

dfrm2$성별 <- as.factor(dfrm2$성별)
plot(기록24~연도,xlim=c(1896,2028),pch=c(1,2)[성별],data=dfrm2)

################ point character
plot(0,0,xlim=c(0,26.5),ylim=c(-0.05,34.25),xlab="",ylab="",type="n",axes=F)
# pch: Plot symbols 0:25. Overlay with numbers 0 - 25
grayscale <- gray(seq(from=0.1, by=0.05, length=13))
xpos <- seq(from=1, by=2, length=13) # x축 좌표 
ypos <- rep(23,13)  # y축 좌표 
ypos2 <- ypos-4    # y축 좌표
points(ypos ~ xpos, cex=3, col=grayscale, pch=0:12)
points(ypos2 ~ xpos, cex=3, col=rev(grayscale), pch=13:25)
text(ypos ~ xpos, labels=0:12, cex=0.75) 
text(ypos2 ~ xpos, labels=13:25, cex=0.75)


#########################

reg1 <- lm(여자24~연도,data=dfrm1)
summary(reg1)

str(reg1)
reg1$coefficients

reg1$fitted.values
predict(reg1)

predict(reg1,newdata=dfrm1)
predict(reg1,newdata=dfrm1,interval="confidence")
predict(reg1,newdata=dfrm1,interval="prediction",level=0.9)

reg1$residuals
residuals(reg1)
