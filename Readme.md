# SeoulSpace IndoorGML Modeler

> 2026년 서울시 디지털도시국 AI활용 공간 정보 구축 사업용 SketchUp Plugin

SketchUp의 닫힌 3D 공간을 IndoorGML의 `CellSpace`로 변환하고, 공간을 연결하는 이동 그래프를 편집·검증한 뒤 `.gml`로 내보냅니다. 작업 정보를 `.skp`에 저장하므로, 파일을 다시 열어 오류가 난 부분부터 이어서 수정할 수 있습니다.

![IndoorGML 생성·저장·재실행·편집·검증·출력 흐름](docs/images/indoorgml-workflow.png)

## 주요 기능

- **공간 생성·편집:** 닫힌 솔리드 그룹 또는 컴포넌트를 `CellSpace`로 등록하고 유형·분류·층을 편집합니다. 방, 문, 계단, 엘리베이터, 외부 출입문, 창문 등에 분류를 적용할 수 있습니다.
- **이동 그래프:** 공간의 노드(`State`)와 공간 간 연결(`Transition`)을 생성합니다. 연결을 판단할 때 AABB(축 정렬 경계 상자)로 후보를 좁힌 뒤 실제 면의 접촉을 검사합니다. 노드·연결은 모델의 선을 추가하는 대신 오버레이로 표시합니다.
- **검증·수정:** 검증 결과에서 오류 위치로 이동해 문제 객체를 수정하고 다시 검사할 수 있습니다. 빠른 검사는 원본 형상을 바꾸지 않으며, val3dity 검사와 701/704 오류에 대한 도구의 재검사 정책을 구분합니다.
- **GML 내보내기:** IndoorGML 1.0 Core/Navigation XML을 생성합니다. 지원되는 Solid의 내부 빈 공간(cavity)은 내부 셸로 내보낼 수 있습니다.

## 사용 흐름

닫힌 공간 그룹을 준비한 뒤 **CellSpace 생성 → 속성과 연결 확인 → 검증·수정 → GML 내보내기** 순서로 작업합니다. 중간에 SKP 파일을 저장했다가 다시 열어 CellSpace 정보를 이어서 편집할 수 있습니다. **Export 자체가 검증을 자동으로 실행하지 않으므로**, 부분 수정 후 최종 출력 전에는 전체 검사를 다시 실행합니다.

## 지원 범위

- SKP 내부 저장 형식은 `1.0.3`이며, 내보낸 XML은 OGC IndoorGML **1.0** 스키마 경로를 사용합니다.
- 검증은 XML 문법과 val3dity 기반 오류를 확인합니다. **XSD 검사나 전체 표준 적합성 인증을 수행하지 않습니다.**
- IndoorGML 가져오기, POI, CellSpaceBoundary, 다중 레이어, Route는 지원 범위에 포함되지 않습니다.

## 설치 및 참고

- [배포 저장소](https://github.com/UlolSkpProject/ULOL-Extension-Repository)의 패키지를 사용하세요. SeoulSpace Extension Manager에서 설치·업데이트할 수 있습니다. 네이티브 기능은 실행 중인 SketchUp의 Ruby 버전에 맞는 Windows 패키지를 사용하세요.
- 구현: [CellSpace 변환](indoor3d/application/cell_space_conversion.rb) · [공간 인접 계산](indoor3d/application/adjacency_service)
- [서드파티 구성요소 및 고지](indoor3d/licenses/THIRD_PARTY_NOTICES.txt) · [상세 기술 기록과 제작 배경 (Notion)](https://u-lo-l.notion.site/3D-418be883973b8168b979c58b2e7b5373)
- [이전 README의 상세 설정·개발 참고](https://github.com/UlolSkpProject/IndoorGML_3DSpace_Modeler/blob/17510d9d93ed4507a928d6a6684856ab47c1031e/Readme.md) (해당 커밋 기준)
