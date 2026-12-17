# 매일 TIL 자동 커밋 절차

매일 저녁 예약 작업이 이 문서대로 그날 공부한 노트북을 찾아 이 저장소에 올린다.
사용자의 컴퓨터(Windows, C 드라이브)는 **읽기만** 하고, 아무것도 바꾸거나 지우지 않는다.

## 0. 준비
- 저장소 `taetae-park/AI-DataScience-TIL`을 push 권한으로 연결해 clone 한다.
- `.til/config.json`(과목 정의), `.til/manifest.json`(이미 올린 파일 목록)을 읽는다.
- 커밋 작성자: `taesang <power7865@gmail.com>`.

## 1. 새로 공부한 파일 찾기
살펴볼 곳 (재귀 탐색 시 `.venv`, `.git`, `__pycache__`, `.ipynb_checkpoints`, `data`, `outputs`, `chroma_db`, `node_modules`는 건너뛴다):
- config 각 과목의 `sources` 폴더 (`~` = `C:\Users\power`)
- `C:\` 최상위 폴더 목록 (새 폴더가 생겼는지 확인)

**제외**: config `other_repo_folders`의 폴더(자기 GitHub 저장소가 따로 있는 프로젝트. `C:\Code-Study-TIL`은 코딩 스터디 흐름에서 직접 올라가므로 읽지도 올리지도 않음), 시스템 폴더(Windows, Program Files 등).

올릴 후보: 확장자 `.ipynb` 또는 `.sql`, 크기 0보다 큼, 이름에 `답지`·`답안`·`정답`·`복사본`이 없고 `Untitled`로 시작하지 않는 파일.
- 이름이 `N장M강 …`(예: `3장1강 RAG 시스템 구현 실습문제.ipynb`, `1장 2강 …`) → **강의**
- 이름이 `prac`으로 시작 → **데일리 실습**
- 그 밖의 노트북 → **추가 실습** (`.sql`은 강의 형식일 때만)

판정:
- **새 파일**: 파일 수정 시각이 config `last_run`보다 뒤이고, manifest의 `src`에 없고, 같은 과목에 같은 강(장·강·제목)이나 같은 이름의 추가 실습이 아직 없으면 추가.
- **고친 파일**: manifest에 있는 `src`인데 크기가 달라졌으면 저장소 사본을 새 내용으로 바꾸고 manifest의 `size`를 갱신.
- 같은 강의 사본이 여러 개면(`(1)`, Downloads 사본 등) 과목 폴더에 있는 것 중 가장 큰 파일 하나만. `-과제제출` 사본이 있으면 그것을 우선.
- `~\Downloads`는 강의 파일만 본다: 이미 있는 과목 중 제목이 맞는 곳에 그 강이 없을 때만 넣는다.

## 2. 새 폴더 → 새 과목
`C:\` 최상위에 config `known_root_folders`에도, 과목 `sources`에도, `other_repo_folders`에도 없는 폴더가 생겼고 그 안에 노트북이 있으면 새 과목으로 만든다.
- 단, 그 폴더에 `.git`이 있고 원격(remote)이 다른 GitHub 저장소를 가리키면 별도 프로젝트이므로 올리지 않고 보고만 한다.
- 번호는 마지막 과목 다음 번호(`14_…`, `15_…`), 폴더 이름은 `번호_한글주제`(공백 없이 `_`).
- 노트북 제목과 첫 마크다운 셀을 보고 `title`, `short`, `topics`, `story`를 기존 과목과 같은 말투로 짓는다. `section`은 기존 구분(기초 다지기 / 머신러닝 / 딥러닝 / LLM·AI 응용) 중 맞는 것, 없으면 새로 만든다. `period`는 첫 파일 날짜부터.
- config `modules` 끝에 추가하고, `sources`에 그 폴더를, `known_root_folders`에 폴더 이름을 넣는다.
- 노트북이 없는 새 폴더는 `known_root_folders`에 넣지 말고 그대로 둔다(나중에 노트북이 생기면 그때 과목으로).

## 3. 저장소에 배치하는 규칙
- 강의: `과목/NN-M_제목.확장자` (예: `02-1_변수와 동적타이핑.ipynb`). 제목에서 `실습문제`/`실습파일`, `(1)`, `-과제제출`을 떼고 `_`와 연속 공백은 한 칸 공백으로.
- 데일리 실습: `과목/daily_prac/prac_MM-DD.ipynb` (이름의 날짜, 없으면 파일 수정일). 같은 날짜가 이미 있으면 `_b`, `_c`.
- 추가 실습: `과목/추가실습/원래이름.ipynb` (`kind: extra`, `ltitle`은 확장자 뺀 이름).
- manifest 항목: `module, kind(lec/prac/extra), date, dest, size, src` (+강의는 `ch, lec, ltitle`). `src`는 `C:\Users\power\`를 `~\`로 줄여 적는다.
- `date`는 파일 수정일(한국 시간)이고, 연도가 config `year`와 같으면 `MM-DD`, 다르면 `YYYY-MM-DD`.
- 새 파일이 들어간 과목은 config `period`의 끝 날짜를 그 날짜로 늘린다(`MM.DD` 또는 `YYYY.MM.DD`).

## 4. 올리기 전 검사 (꼭)
- 비밀값 검사: `sk-…`, `sk-ant-…`, `AIza…`, `hf_…`, `gsk_…`, `tvly-…`, `gh[pousr]_…`, `lsv2_…`, `RGAPI-…`, 그리고 `api_key|secret|token|password = "길이 12 이상 문자열"`. 발견하면 그 값을 `<REDACTED>`로 바꾸고 보고에 적는다.
- 노트북 JSON이 정상인지 확인. 10MB가 넘으면 출력(outputs)을 지우고, 그래도 95MB가 넘으면 올리지 않는다.
- `.env`, 데이터셋(csv/zip/xlsx), PDF·docx, 개인 서류는 절대 올리지 않는다.

## 5. README 갱신과 커밋
- `python3 .til/build_readme.py` 실행 (과목 README 전체 + 최상위 README의 AUTO 영역).
- 최상위 README 소개 문장의 기간("2026년 8월부터 12월까지", "4개월의 성장 기록")이 실제 기간과 달라졌으면 맞게 고친다. 그 밖의 손으로 쓴 부분은 건드리지 않는다.
- 커밋은 실행할 때마다 하나. 메시지 형식: `MM.DD [과목 짧은 이름] 주제1, 주제2 외 N개 + 데일리 실습` (과목이 여럿이면 ` / `로 이어 붙임). 수정만 있으면 `MM.DD [과목] ○○ 보완`.
- 커밋할 때 config `last_run`을 이번 실행 시작 시각(한국 시간, ISO 형식)으로 바꿔 함께 커밋한다.
- 새 파일도 수정도 없으면 커밋하지 않는다(`last_run`도 그대로 둔다).
- 일반 `git push`만 한다. force push, 기존 파일 삭제, 기록 다시 쓰기는 하지 않는다.

## 6. 보고
끝나면 사용자에게 짧게 알린다: 올린 파일 목록(과목별), 새로 만든 과목, 건너뛴 파일과 이유, 가린 비밀값.
새 파일이 없었으면 "오늘은 새로 올릴 공부 파일이 없었어요" 한 줄.
컴퓨터가 꺼져 있거나 Claude 데스크톱 앱이 닫혀 있어 접근하지 못했으면 그렇게 알리고 끝낸다(다음 실행에서 밀린 파일까지 함께 올라간다).
