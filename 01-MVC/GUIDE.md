# 01. MVC (Model-View-Controller)

## 구조
```
Model ←→ Controller ←→ View
```

## 학습 포인트
- Apple의 기본 패턴, 가장 직관적
- Controller가 Model과 View를 모두 소유
- 문제점: Controller가 비대해짐 ("Massive View Controller")
- **이 문제를 다음 아키텍처들이 어떻게 해결하는지** 비교하는 것이 핵심

## 내장 디자인패턴
- **Singleton**: `TaskStorage.shared` — 전역 저장소 접근
- **Delegate**: `UITableViewDelegate` — Apple MVC의 핵심 통신 방식

## Start → Finish 비교 포인트
1. Controller에 모든 로직이 모여있는 것을 확인
2. "어디서 잘라야 할까?"를 고민해보기
3. 테스트를 작성하려면 어떤 문제가 있는지 체감
