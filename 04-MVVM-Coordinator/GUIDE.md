# 04. MVVM + Coordinator

## 구조
```
Coordinator → manages → ViewModel → binds → View
     ↓
 Navigation (화면 전환을 ViewModel에서 분리)
```

## 내장 디자인패턴
- **Coordinator**: 화면 전환 로직 전담
- **Builder**: ViewModel 조립

## Start → Finish 비교 포인트
1. Coordinator가 NavigationPath를 소유
2. ViewModel은 "detailRequested"만 호출, 실제 전환은 Coordinator
3. Builder로 복잡한 ViewModel 생성을 깔끔하게 처리
