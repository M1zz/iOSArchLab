# 02. MVP (Model-View-Presenter)

## 구조
```
View ←protocol→ Presenter → Model
  View는 Passive (멍청한 View)
  Presenter가 모든 로직 담당
```

## MVC와의 차이
- MVC: Controller가 View를 직접 조작
- MVP: Presenter가 View Protocol로 UI 업데이트 지시
- **View가 Passive** = Mock View를 끼울 수 있어 테스트 가능!

## 내장 디자인패턴
- **Observer**: Presenter → View Protocol 통신
- **Strategy**: 정렬 방식 교체 가능

## Start → Finish 비교 포인트
1. `TaskListViewProtocol`이 View와 Presenter를 분리하는 역할
2. Presenter만 단독 테스트 가능한 구조
3. Strategy 패턴으로 정렬 로직이 분리된 점
