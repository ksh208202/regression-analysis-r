## 2. 회귀분석-기초통계학 복습 p.7
library(readxl)

# 1. 데이터 불러오기
df_raw <- read_excel("data/olympic_100m.xlsx")


# 2. 필요한 열 선택 (연도 + 남자24)
df <- df_raw[, c("연도", "남자24")]

# 3. 결측값 제거 (빈칸 제거)
df <- na.omit(df)

# 4. 변수 설정
year24 <- df$연도
record24 <- df$남자24

# 5. 기본 통계량
n24 <- length(year24)

x_bar24 <- mean(year24)
y_bar24 <- mean(record24)

Sxx24 <- sum(year24^2) - n24 * x_bar24^2
Syy24 <- sum(record24^2) - n24 * y_bar24^2
Sxy24 <- sum(year24 * record24) - n24 * x_bar24 * y_bar24

r24 <- Sxy24 / sqrt(Sxx24 * Syy24)

# 출력
n24; x_bar24; y_bar24
Sxx24; Syy24; Sxy24
r24

#t통계량
t_stat24 <- sqrt(n24 - 2) * r24 / sqrt(1 - r24^2)
t_stat24

#p-value
p_value24 <- pt(t_stat24, df = n24 - 2)
p_value24

#상관관계 test
cor.test(year24, record24, alternative = "less")

##2. 회귀분석-기초통계학 복습 p.18

# 2. 1900~2004 남자 기록 선택
df04 <- df_raw[, c("연도", "남자04")]

# 3. 결측 제거
df04 <- na.omit(df04)

# 4. 변수 설정
x04 <- df04$연도
y04 <- df04$남자04

# 5. 기본 통계량
n04 <- length(x04)

xbar04 <- mean(x04)
ybar04 <- mean(y04)

# 6. Sxx, Sxy 계산
Sxx04 <- sum(x04^2) - n04 * xbar04^2
Sxy04 <- sum(x04 * y04) - n04 * xbar04 * ybar04

# 7. 회귀계수
beta1_hat04 <- Sxy04 / Sxx04
beta0_hat04 <- ybar04 - beta1_hat04 * xbar04

# 출력
n04
xbar04; ybar04
Sxx04; Sxy04
beta1_hat04
beta0_hat04

#회귀모델
model04 <- lm(남자04 ~ 연도, data = df04)
summary(model04)

##2.회귀분석-기초통계학 복습 p.20
library(readxl)
library(ggplot2)


# -----------------------------
# 2. 남자 (1900~2024)
# -----------------------------
df_male24 <- df_raw[, c("연도", "남자24")]
df_male24 <- na.omit(df_male24)

model_male24 <- lm(남자24 ~ 연도, data = df_male24)

beta1_male24 <- coef(model_male24)[2]
beta0_male24 <- coef(model_male24)[1]

# -----------------------------
# 3. 여자 (1928~2004)
# -----------------------------
df_female04 <- df_raw[, c("연도", "여자04")]
df_female04 <- na.omit(df_female04)

model_female04 <- lm(여자04 ~ 연도, data = df_female04)

beta1_female04 <- coef(model_female04)[2]
beta0_female04 <- coef(model_female04)[1]

# -----------------------------
# 4. 여자 (1928~2024)
# -----------------------------
df_female24 <- df_raw[, c("연도", "여자24")]
df_female24 <- na.omit(df_female24)

model_female24 <- lm(여자24 ~ 연도, data = df_female24)

beta1_female24 <- coef(model_female24)[2]
beta0_female24 <- coef(model_female24)[1]

# -----------------------------
# 5. 결과 출력
# -----------------------------
beta1_male24; beta0_male24
beta1_female04; beta0_female04
beta1_female24; beta0_female24

library(ggplot2)
# 남자 + 여자 데이터 합치기 (그래프용)
df_male24$gender <- "Male (1900~2024)"
df_female04$gender <- "Female (1928~2004)"
df_female24$gender <- "Female (1928~2024)"

colnames(df_male24)[2] <- "record"
colnames(df_female04)[2] <- "record"
colnames(df_female24)[2] <- "record"

df_all <- rbind(df_male24, df_female04, df_female24)

# 그래프
ggplot(df_all, aes(x = 연도, y = record, linetype = gender)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Olympic 100m Winning Times",
       x = "Year",
       y = "Record (seconds)") +
  theme_minimal()

# README용 그림 저장
dir.create("assignments/01_olympic-100m/figures", showWarnings = FALSE)
ggsave("assignments/01_olympic-100m/figures/olympic_100m_trend.png", width = 7, height = 4.5, dpi = 150)

##2.회귀분석-기초통계학 복습 p.23
# 남자
model_male04 <- lm(남자04 ~ 연도, data = df04)
model_male24 <- lm(record ~ 연도, data = df_male24)

# 여자
model_female04 <- lm(record ~ 연도, data = df_female04)
model_female24 <- lm(record ~ 연도, data = df_female24)

#계수 꺼내기
# 남자
b0_male04 <- coef(model_male04)[1]
b1_male04 <- coef(model_male04)[2]

b0_male24 <- coef(model_male24)[1]
b1_male24 <- coef(model_male24)[2]

# 여자
b0_female04 <- coef(model_female04)[1]
b1_female04 <- coef(model_female04)[2]

b0_female24 <- coef(model_female24)[1]
b1_female24 <- coef(model_female24)[2]

#여자 10초 돌파시점
# 1928~2004
year_break04 <- (10 - b0_female04) / b1_female04

# 1928~2024
year_break24 <- (10 - b0_female24) / b1_female24

year_break04
year_break24

# 남녀 역전 시점
# 04년도
year_cross04 <- (b0_male04 - b0_female04) / (b1_female04 - b1_male04)
year_cross04

# 24년도
year_cross24 <- (b0_male24 - b0_female24) / (b1_female24 - b1_male24)
year_cross24
