# SeoulSpace IndoorGML Modeler

> 2026년 서울시 디지털도시국 AI활용 공간 정보 구축 사업용 SketchUp Plugin

SketchUp의 닫힌 3D 공간을 IndoorGML의 `CellSpace`로 변환하고, 공간을 연결하는 이동 그래프를 편집·검증한 뒤 `.gml`로 내보냅니다. 작업 정보를 `.skp`에 저장하므로, 파일을 다시 열어 오류가 난 부분부터 이어서 수정할 수 있습니다.

![IndoorGML 생성·저장·재실행·편집·검증·출력 흐름도](docs/images/indoorgml-workflow-640w.png)

위 이미지는 HTML 화면 캡처가 아니라 작업 순서를 나타낸 흐름도입니다.

## 주요 기능

- **공간 생성·편집:** 닫힌 솔리드 그룹 또는 컴포넌트를 `CellSpace`로 등록하고 유형·분류·층을 편집합니다. 방, 문, 계단, 엘리베이터, 외부 출입문, 창문 등에 분류를 적용할 수 있습니다.
- **이동 그래프:** 공간의 노드(`State`)와 공간 간 연결(`Transition`)을 생성합니다. 연결을 판단할 때 AABB(축 정렬 경계 상자)로 후보를 좁힌 뒤 실제 면의 접촉을 검사합니다. 노드·연결은 모델의 선을 추가하는 대신 오버레이로 표시합니다.
- **검증·수정:** 검증 결과에서 오류 위치로 이동해 문제 객체를 수정하고 다시 검사할 수 있습니다. 빠른 검사는 원본 형상을 바꾸지 않으며, val3dity 검사와 701/704 오류에 대한 도구의 재검사 정책을 구분합니다.
- **GML 내보내기:** IndoorGML 1.0 Core/Navigation XML을 생성합니다. 지원되는 Solid의 내부 빈 공간(cavity)은 내부 셸로 내보낼 수 있습니다.

## 편집 화면과 작업 순서

![선택한 CellSpace의 층과 유형을 확인하는 편집 화면 예시](docs/images/indoor-editor-640w.png)

현재 HTML을 예시 데이터로 렌더링한 편집 화면입니다. 층·타입 필터로 표시 대상을 좁히고, 선택한 `CellSpace`의 ID·이름·연결 수와 유형을 확인할 수 있습니다.

![SketchUp 편집 모드에서 CellSpace와 State·Transition 오버레이를 확인하는 실제 작업 화면](docs/images/indoor-model-edit-640w.png)

SketchUp 모델 위에서 공간과 이동 그래프를 함께 확인하는 [업무 개선 성과 발표자료 7쪽](https://docs.google.com/presentation/d/1O5a7LyEsXLUOal2NFbw9KfPmGyLzunFOcLlTIvfd_CE/edit#slide=id.h488f87f6576401ec_9_54)의 작업 사례입니다. 발표 당시 화면이므로 현재 HTML로 렌더링한 편집 대화상자와 UI 배치가 다를 수 있습니다.

1. 닫힌 솔리드 그룹 또는 컴포넌트를 준비하고 `CellSpace`를 생성합니다. 편집 모드에서 층·타입으로 대상을 좁히고, 선택한 공간의 유형·분류·층을 확인합니다.
2. 공간의 `State`와 공간 사이의 `Transition`을 확인·편집합니다. 그래프는 SketchUp 모델에 선을 추가하지 않고 오버레이에 그립니다.
3. 검증 결과에서 오류 위치를 찾아 수정하고 재검사합니다. SKP 파일을 저장했다가 다시 열어 작업을 이어갈 수 있습니다.
4. 최종 전체 검사를 마친 뒤 GML을 내보냅니다. **Export 자체는 검증을 자동 실행하지 않습니다.**

### 공간 모델 작업 사례

| 작업 전 | 작업 후 |
| --- | --- |
| ![실내 공간 모델의 작업 전 모습](docs/images/indoor-model-before-320w.png) | ![공간 분류와 연결을 정리한 작업 후 모습](docs/images/indoor-model-after-320w.png) |

[업무 개선 성과 발표자료 7쪽](https://docs.google.com/presentation/d/1O5a7LyEsXLUOal2NFbw9KfPmGyLzunFOcLlTIvfd_CE/edit#slide=id.h488f87f6576401ec_9_54)에 제시된 동일 모델의 작업 전후 예시입니다. 색상은 해당 발표자료의 시각화이며, 현재 버전의 고정된 분류 색상 규칙을 뜻하지 않습니다.

![val3dity 실행과 오류 재검사 단계를 보여 주는 유효성 검사 진행 화면 예시](docs/images/indoor-validation-readme.png)

검사 진행 화면은 임시 파일 생성, val3dity 실행, 701/704 오류 재검사, 보고서 생성 단계를 구분합니다. 위 진행률은 예시이며 실제 결과는 모델에 따라 달라집니다.

| 내부 빈 공간(cavity) | 관통 구멍(hole) |
| --- | --- |
| ![외부 셸 안에 내부 빈 공간을 둔 입체 예시](docs/images/indoor-cavity-example-320w.png) | ![입체를 관통하는 구멍의 예시](docs/images/indoor-hole-example-320w.png) |

[Sustainable IndoorGML Modeler 발표자료 5쪽](https://docs.google.com/presentation/d/1Ip2npzO6BW4K-03ENxvLZZ0Ebws_ir6Q0_SDzcqIzdY/edit#slide=id.p5)의 검증 사례입니다. 내부에 갇힌 빈 공간과 외부로 이어지는 구멍은 서로 다른 형상이므로, 오류 위치를 확인할 때 구분해야 합니다.

![cavity와 hole 예시 모델 옆에 유효성 검사 결과가 표시된 작업 화면](docs/images/indoor-validation-model-640w.png)

같은 발표자료의 [6쪽](https://docs.google.com/presentation/d/1Ip2npzO6BW4K-03ENxvLZZ0Ebws_ir6Q0_SDzcqIzdY/edit#slide=id.p6)에 수록된 모델·검사 화면입니다. 표시된 `Valid` 결과는 해당 예시 모델의 결과이며 모든 모델의 검사 결과를 의미하지 않습니다.

## 검증 도구와 프로젝트 계보

이 도구는 [val3dity 2.2.0](https://github.com/tudelft3d/val3dity/releases/tag/2.2.0)을 별도 프로세스로 실행해 3D 형상과 IndoorGML 관련 오류를 검사합니다. 그 결과 중 701/704 겹침 오류는 이 확장의 재검사 정책으로 다시 판단합니다. 배포 패키지에는 Windows x64용 실행 파일과 필요한 고지가 포함됩니다.

[une-young/indoorgml-modeler](https://github.com/une-young/indoorgml-modeler)는 이전 SketchUp용 IndoorGML Modeler 프로젝트입니다. 현재 SeoulSpace 버전은 저장·복원, 이동 그래프, GML 출력, 검증을 다시 구현한 것으로, 이전 프로젝트의 모든 UI 기능을 그대로 제공한다는 뜻은 아닙니다.

## 지원 범위

- SKP 내부 저장 형식은 `1.0.3`이며, 내보낸 XML은 OGC IndoorGML **1.0** 스키마 경로를 사용합니다.
- 검증은 XML 문법과 val3dity 기반 오류를 확인합니다. **XSD 검사나 전체 표준 적합성 인증을 수행하지 않습니다.**
- IndoorGML 가져오기, POI, CellSpaceBoundary, 다중 레이어, Route는 지원 범위에 포함되지 않습니다.
