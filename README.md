# 회귀분석 (R)

2026학년도 1학기 「회귀분석」 수업에서 진행한 과제와 실습 코드를 정리한 저장소입니다.
단순·다중회귀 적합부터 잔차 진단, 이상치·영향점, 다중공선성, 변수선택까지 회귀분석의 전 과정을 R로 다뤘습니다.

## 과제

| | 과제 | 데이터 | 다룬 내용 |
|---|---|---|---|
| 01 | [올림픽 100m 우승 기록 회귀분석](assignments/01_olympic-100m/) | 1900~2024 올림픽 남녀 100m 우승 기록 | 회귀계수 직접 계산, 상관계수 t검정, 신뢰·예측구간, 여자 10초 돌파·남녀 역전 시점 예측 |
| 02 | [시멘트 데이터: 다중공선성 진단과 변수선택](assignments/02_cement-multicollinearity/) | 시멘트 발열량 데이터 (17건) | VIF, 잔차 진단, Shapiro-Wilk, Mallows Cp, PRESS, 전진·후진·단계적 선택 |

## 실습

[labs/](labs/)에는 수업 실습 코드를 직접 실행하며 개념 설명을 주석으로 달아 둔 R 스크립트 5개가 있습니다. 적합결여검정, 다중공선성과 변수선택, 잔차 진단과 변환, 이상치·영향점, 분산안정화 변환을 다룹니다.

## 실행 방법

- 모든 코드는 **저장소 최상위 폴더를 작업 디렉터리로** 두고 실행합니다. (RStudio: Session → Set Working Directory)
- 02 과제의 `.Rmd`는 파일이 있는 폴더 기준으로 knit됩니다.
- 사용 패키지: `readxl`, `ggplot2`, `car`, `MASS`, `olsrr`, `gvlma`, `performance`, `see`, `devtools`(`regbook` 설치용)

## 폴더 구성

```
regression-analysis-r/
├── data/                              # 과제·실습 데이터 (교재 데이터는 미포함)
├── assignments/
│   ├── 01_olympic-100m/
│   └── 02_cement-multicollinearity/
└── labs/
```
