# 05. Clean Architecture

## 구조
```
Presentation → Domain ← Data
Domain은 아무것도 import하지 않음 = 순수 비즈니스 로직
```

## 내장 디자인패턴
- **Repository**: 데이터 접근 추상화
- **Adapter**: DTO ↔ Domain Entity 변환
- **Facade**: UseCase = 복잡한 비즈니스를 단순 인터페이스로

## Start → Finish 비교 포인트
1. Domain이 Foundation만 import하는지 확인
2. UseCase 안에 비즈니스 규칙이 숨어있음
3. Repository Protocol(Domain) vs 구현체(Data) 분리
