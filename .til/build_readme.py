"""manifest.json + config.json 으로 README를 다시 만든다.

- 각 과목 폴더의 README.md 는 통째로 다시 만든다.
- 최상위 README.md 는 <!--AUTO:...--> 표시 사이만 바꾼다 (나머지는 손으로 쓴 부분).

사용: 저장소 최상위에서  python3 .til/build_readme.py
"""
import json
import re
from collections import OrderedDict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CFG = json.loads((ROOT / ".til/config.json").read_text(encoding="utf-8"))
MAN = json.loads((ROOT / ".til/manifest.json").read_text(encoding="utf-8"))
YEAR = CFG["year"]
SUB = CFG["sub_labels"]


def period(mod, items):
    if mod.get("period"):
        return mod["period"]
    ds = sorted((o["date"] for o in items), key=lambda x: d(x))
    return [ds[0].replace("-", "."), ds[-1].replace("-", ".")]


def link(dest, mid):
    return "<" + dest[len(mid) + 1:] + ">"


def module_readme(mod, items):
    mid = mod["id"]
    a, b = period(mod, items)
    lecs = [o for o in items if o["kind"] == "lec"]
    pr = [o for o in items if o["kind"] == "prac"]
    ex = [o for o in items if o["kind"] == "extra"]
    head = f"# {mid[:2]}. {mod['title']}"
    meta = f"**기간** {full(a)} ~ {b}  ·  강의 실습 {len(lecs)}개 · 데일리 실습 {len(pr)}개"
    if ex:
        meta += f" · 추가 {len(ex)}개"
    L = [head, "", meta, "", f"> {mod['story']}", "", f"**다룬 내용**: {mod['topics']}", ""]
    if lecs:
        groups = OrderedDict()
        for o in sorted(lecs, key=lambda o: (o.get("sub", ""), o["ch"], o["lec"])):
            groups.setdefault(o.get("sub", ""), []).append(o)
        L += ["## 강의 실습", ""]
        for sub, os_ in groups.items():
            if sub:
                L += [f"### {SUB.get(sub, sub)}", ""]
            L += ["| 날짜 | 강 | 주제 |", "|---|---|---|"]
            for o in os_:
                L.append(f"| {o['date']} | {o['ch']}장 {o['lec']}강 | [{o['ltitle']}]({link(o['dest'], mid)}) |")
            L.append("")
    if ex:
        L += ["## 추가 실습", "", "| 날짜 | 파일 |", "|---|---|"]
        for o in sorted(ex, key=lambda o: o["date"]):
            L.append(f"| {o['date']} | [{o['ltitle']}]({link(o['dest'], mid)}) |")
        L.append("")
    if pr:
        L += ["## 데일리 실습 (prac)", "", "수업 시간에 그날그날 따라 치고 연습한 노트북입니다.", ""]
        L.append(" · ".join(f"[{o['date']}]({link(o['dest'], mid)})" for o in sorted(pr, key=lambda o: o["dest"])))
        L.append("")
    L += ["---", "[← 전체 목차로](../README.md)", ""]
    (ROOT / mid / "README.md").write_text("\n".join(L), encoding="utf-8")


def d(x):
    """'MM.DD'(기본 연도) 또는 'YYYY.MM.DD' -> 'YYYY-MM-DD'"""
    x = x.replace(".", "-")
    return x if len(x) > 5 else f"{YEAR}-{x}"


def full(x):
    """표시용: 'MM.DD' -> 'YYYY.MM.DD', 이미 연도가 있으면 그대로"""
    return d(x).replace("-", ".")


def top_blocks(by_mod):
    g = ["```mermaid", "gantt", f"    title {YEAR}년 학습 타임라인", "    dateFormat YYYY-MM-DD", "    axisFormat %m/%d"]
    sections = OrderedDict()
    for m in CFG["modules"]:
        sections.setdefault(m["section"], []).append(m)
    for s, ms in sections.items():
        g.append(f"    section {s}")
        for m in ms:
            if m.get("gantt"):
                for name, a, b in m["gantt"]:
                    g.append(f"    {name} :{d(a)}, {d(b)}")
            else:
                a, b = period(m, by_mod[m["id"]])
                g.append(f"    {m['short']} :{d(a)}, {d(b)}")
    g.append("    section 프로젝트")
    for name, a, b in CFG["projects_gantt"]:
        g.append(f"    {name} :crit, {d(a)}, {d(b)}")
    g.append("```")
    rows = ["| # | 기간 | 주제 | 주요 내용 | 파일 |", "|---|---|---|---|---|"]
    for m in CFG["modules"]:
        a, b = period(m, by_mod[m["id"]])
        rows.append(f"| {m['id'][:2]} | {a} ~ {b} | [{m['title']}](<{m['id']}/README.md>) | {m['topics']} | {len(by_mod[m['id']])} |")
    first = CFG["modules"][0]
    s0 = period(first, by_mod[first["id"]])[0]
    s1 = max((period(m, by_mod[m["id"]])[1] for m in CFG["modules"]), key=d)
    stats = (f"- 기간: {full(s0)} ~ {full(s1)}\n"
             f"- 기록: {len(CFG['modules'])}개 과목 · 파일 {len(MAN)}개 (강의 실습 노트북·SQL + 데일리 실습)")
    return {"TIMELINE": "\n".join(g), "TOC": "\n".join(rows), "STATS": stats}


def main():
    by_mod = {m["id"]: [] for m in CFG["modules"]}
    for o in MAN:
        by_mod[o["module"]].append(o)
    for m in CFG["modules"]:
        module_readme(m, by_mod[m["id"]])
    top = (ROOT / "README.md").read_text(encoding="utf-8")
    for k, v in top_blocks(by_mod).items():
        top, n = re.subn(rf"(<!--AUTO:{k}-->\n).*?(\n<!--/AUTO:{k}-->)", lambda mm: mm.group(1) + v + mm.group(2), top, flags=re.S)
        assert n == 1, f"README.md 에 AUTO:{k} 표시가 없음"
    (ROOT / "README.md").write_text(top, encoding="utf-8")
    print(f"README 갱신: 과목 {len(CFG['modules'])}개, 파일 {len(MAN)}개")


if __name__ == "__main__":
    main()
