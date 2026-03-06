# 06. Redux / TCA-like (단방향 데이터 흐름)

## 구조
```
View → Action → Reducer → State → View
                   ↓
              Effect (비동기)
```

## 핵심 원칙
1. **Single Source of Truth**: State 하나에 집중
2. **State is Read-Only**: Action으로만 변경
3. **Pure Functions**: Reducer는 순수 함수
4. **Side Effects**: Effect가 처리

## Start → Finish 비교 포인트
1. State가 불변 — Reducer가 새 State 반환
2. Action이 enum으로 모든 이벤트 나열
3. Reducer 순수 함수 → 테스트 매우 쉬움
