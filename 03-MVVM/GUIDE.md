# 03. MVVM (Model-View-ViewModel)

## 구조
```
View ←@Published binding→ ViewModel → Model
```

## MVP와의 차이
- MVP: Presenter가 View를 직접 호출 (명령형)
- MVVM: ViewModel이 @Published로 상태 발행, View가 자동 반응 (선언형)

## 내장 디자인패턴
- **Factory Method**: TaskItem 생성
- **Command**: 사용자 액션을 Command 객체로 캡슐화 → Undo 지원

## Start → Finish 비교 포인트
1. Combine 파이프라인으로 검색+필터 구현
2. Command 패턴으로 Undo 기능 구현
