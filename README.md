# 🏗️ iOS Architecture & Design Pattern Lab

<p align="center">
  <img src="docs/assets/banner.svg" alt="iOSArchLab Banner" width="100%">
</p>

<p align="center">
  <strong>동일한 Task Manager 앱을 6가지 아키텍처로 구현하고,<br>12가지 디자인 패턴을 직접 체험하는 종합 학습 프로젝트</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5.9+-F05138?logo=swift&logoColor=white" alt="Swift">
  <img src="https://img.shields.io/badge/iOS-17+-000000?logo=apple&logoColor=white" alt="iOS">
  <img src="https://img.shields.io/badge/Xcode-15+-147EFB?logo=xcode&logoColor=white" alt="Xcode">
  <img src="https://img.shields.io/badge/dependencies-none-brightgreen" alt="No Dependencies">
</p>

---

## 📐 아키텍처 흐름

```
복잡도 증가 →

MVC → MVP → MVVM → MVVM+Coordinator → Clean Architecture → Redux/TCA-like
기초    분리     반응형      네비게이션 분리       레이어 분리        단방향 흐름
```

## 🗂️ 프로젝트 구조

모든 아키텍처 모듈은 **`Start`**(뼈대 + TODO) → **`Finish`**(완성본) 구조입니다.

```
iOSArchLab/
│
├── Shared/TaskItem.swift              ← 모든 아키텍처가 공유하는 도메인 모델
│
├── 01-MVC/                            Singleton, Delegate
│   ├── GUIDE.md
│   ├── Start/                         TODO 뼈대
│   └── Finish/                        완성본
│
├── 02-MVP/                            Observer, Strategy
│   ├── GUIDE.md
│   ├── Start/
│   └── Finish/
│
├── 03-MVVM/                           Factory, Command (Undo)
│   ├── GUIDE.md
│   ├── Start/
│   └── Finish/
│
├── 04-MVVM-Coordinator/               Coordinator, Builder
│   ├── GUIDE.md
│   ├── Start/
│   └── Finish/
│
├── 05-CleanArchitecture/              Repository, Adapter, Facade
│   ├── GUIDE.md
│   ├── Start/Domain/
│   └── Finish/{Domain, Data}/
│
├── 06-Redux/                          State, Reducer, Effect
│   ├── GUIDE.md
│   ├── Start/
│   └── Finish/
│
├── DesignPatterns/
│   ├── Creational/   Singleton, Factory, AbstractFactory, Builder
│   ├── Structural/   Adapter, Decorator, Facade, Composite
│   └── Behavioral/   Observer, Strategy, Command, State
│
└── docs/                              ← GitHub Pages
    └── index.html
```

## 🎯 아키텍처별 요약

| # | 아키텍처 | 핵심 배움 | 내장 디자인패턴 | 난이도 |
|---|---------|----------|---------------|-------|
| 01 | **MVC** | Apple 기본, Massive VC 체감 | Singleton, Delegate | ⭐ |
| 02 | **MVP** | Passive View, Protocol 분리 | Observer, Strategy | ⭐⭐ |
| 03 | **MVVM** | Combine 바인딩, 반응형 | Factory, Command | ⭐⭐⭐ |
| 04 | **MVVM+C** | 화면 전환 분리, 딥링크 | Coordinator, Builder | ⭐⭐⭐⭐ |
| 05 | **Clean** | 레이어 분리, DIP, UseCase | Repository, Adapter, Facade | ⭐⭐⭐⭐ |
| 06 | **Redux** | 단방향 흐름, 순수 함수 | State, Reducer, Middleware | ⭐⭐⭐⭐⭐ |

## 📅 학습 로드맵 (3주)

### Phase 1 — 기초 (Week 1)
1. `01-MVC/Start` 완성 → Finish 비교
2. `DesignPatterns/Creational` 학습
3. `02-MVP/Start` 완성 → MVC와 차이 비교

### Phase 2 — 중급 (Week 2)
4. `DesignPatterns/Behavioral` 학습
5. `03-MVVM/Start` 완성 (Combine + Command Undo)
6. `04-MVVM-Coordinator/Start` 완성

### Phase 3 — 고급 (Week 3)
7. `DesignPatterns/Structural` 학습
8. `05-CleanArchitecture/Start` 완성
9. `06-Redux/Start` 완성 → Reducer 테스트 작성

### Phase 4 — Mastery
10. 6가지 코드 횡단 비교 → 장단점 정리 문서 작성

## 🔧 시작하기

```bash
git clone https://github.com/YOUR_USERNAME/iOSArchLab.git
cd iOSArchLab
open 01-MVC/Start/    # 여기서부터 시작!
```

> 각 폴더의 `GUIDE.md`를 먼저 읽고, `Start/`의 TODO를 완성한 후, `Finish/`와 비교하세요.

## 🌐 GitHub Pages

이 프로젝트의 전체 구조를 시각적으로 정리한 페이지:

👉 **[https://YOUR_USERNAME.github.io/iOSArchLab](https://YOUR_USERNAME.github.io/iOSArchLab)**

## 📋 Requirements

- Xcode 15+
- iOS 17+
- Swift 5.9+
- 외부 의존성 없음 (순수 Swift + SwiftUI)

## 📄 License

MIT License — 자유롭게 사용하세요.
