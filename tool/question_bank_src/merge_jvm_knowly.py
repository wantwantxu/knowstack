# -*- coding: utf-8 -*-
"""把 jvm-knowly 的种子题库转换为 KnowStack 题包。

数据来源：同目录 jvm_knowly_seed.json，由 jvm-knowly 项目导出：
  cd jvm-knowly
  esbuild --bundle 导出脚本 -> node 输出 seedQuestions/seedKnowledgePoints/seedChapters

转换规则：
  - 按教材章节拆成 13 个题包 jvm-book-ch01 ... jvm-book-ch13
  - stem -> question/title，选项与答案平移，逐选项分析并入 analysis
  - 章节映射到 KnowStack 的 categoryId/subCategoryId（必要时自动补充 JVM 子分类）
  - 标注来源为 jvm-knowly，reviewStatus=verified（源项目已审核）
"""
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
BANK = os.path.join(ROOT, 'assets', 'question_bank')
RAW = os.path.join(HERE, 'jvm_knowly_seed.json')
DATE = '2026-12-10'

# 章节 -> (KnowStack 一级分类, 二级分类, 题包名)
CHAPTER_MAP = {
    'ch01': ('jvm', 'jvm-overview', 'JVM 体系与规范'),
    'ch02': ('jvm', 'jvm-memory', 'Java 内存区域与 OOM'),
    'ch03': ('jvm', 'jvm-gc', '垃圾收集器与内存分配'),
    'ch04': ('jvm', 'jvm-troubleshooting', '监控与故障处理工具'),
    'ch05': ('jvm', 'jvm-tuning', '调优案例分析与实战'),
    'ch06': ('jvm', 'jvm-classfile', 'Class 文件结构'),
    'ch07': ('jvm', 'jvm-classloading', '虚拟机类加载机制'),
    'ch08': ('jvm', 'jvm-execution', '字节码执行引擎'),
    'ch09': ('jvm', 'jvm-execution', '类加载与执行子系统案例'),
    'ch10': ('jvm', 'jvm-compile', '前端编译与优化'),
    'ch11': ('jvm', 'jvm-compile', '后端编译与优化'),
    'ch12': ('java-concurrent', 'concurrent-jmm', 'Java 内存模型与线程'),
    'ch13': ('java-concurrent', 'concurrent-locks', '线程安全与锁优化'),
}

DIFFICULTY = {'entry': 2, 'normal': 3, 'hard': 4, 'scenario': 5}

NEW_CATEGORIES = [
    {'id': 'jvm-overview', 'name': 'JVM 体系与规范', 'module': 'tech', 'parentId': 'jvm', 'order': 6},
    {'id': 'jvm-classfile', 'name': 'Class 文件结构与字节码', 'module': 'tech', 'parentId': 'jvm', 'order': 7},
    {'id': 'jvm-execution', 'name': '类加载案例与执行引擎', 'module': 'tech', 'parentId': 'jvm', 'order': 8},
    {'id': 'jvm-compile', 'name': '前端与后端编译优化', 'module': 'tech', 'parentId': 'jvm', 'order': 9},
]


def ensure_categories():
    path = os.path.join(BANK, 'categories.json')
    data = json.load(open(path, encoding='utf-8'))
    existing = {c['id'] for c in data['categories']}
    added = 0
    for cat in NEW_CATEGORIES:
        if cat['id'] not in existing:
            data['categories'].append(cat)
            added += 1
    if added:
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(data, f, ensure_ascii=False, indent=2)
            f.write('\n')
    print(f'categories.json: 新增 {added} 个 JVM 子分类')


def sub_for_question(q, default_sub):
    """第9章案例题按知识点细分到类加载或执行引擎。"""
    if q['chapterId'] == 'ch09':
        text = ' '.join(q.get('knowledgePointIds') or [])
        if 'classloader' in text or 'load' in text:
            return 'jvm-classloading'
    return default_sub


def convert(q, seq, chapter, cat, sub, kp_by_id):
    kid = (q.get('knowledgePointIds') or [''])[0]
    kp_name = kp_by_id.get(kid, {}).get('name', kid or 'JVM')
    analysis = q.get('analysis', '').strip()
    per_option = q.get('optionAnalysis') or {}
    if per_option:
        details = '\n'.join(
            f'- **{key}**：{per_option[key]}' for key in sorted(per_option.keys())
        )
        analysis = f'{analysis}\n\n**逐项辨析**\n{details}'

    answer = q['answer']
    if q['type'] == 'single':
        answer = answer[0]
    correct_keys = set(answer if isinstance(answer, list) else [answer])
    key_points = [kp_name]
    if q.get('bookRef'):
        key_points.append(f"教材依据：{q['bookRef']}")
    for opt in q['options']:
        if opt['key'] in correct_keys and len(key_points) < 6:
            text = opt['text']
            key_points.append(text if len(text) <= 60 else text[:57] + '...')

    return {
        'id': f"jvmbook-{chapter.lower()}-{seq:03d}",
        'title': q['stem'],
        'categoryId': cat,
        'subCategoryId': sub_for_question(q, sub),
        'knowledgePoint': kp_name,
        'questionType': q['type'],
        'difficulty': DIFFICULTY.get(q.get('difficulty'), 3),
        'frequency': 4 if q.get('difficulty') in ('hard', 'scenario') else 3,
        'tags': ['jvm-knowly 合并', '《深入理解Java虚拟机》第3版', kp_name],
        'question': q['stem'],
        'options': [{'key': o['key'], 'text': o['text']} for o in q['options']],
        'answer': answer,
        'analysis': analysis,
        'keyPoints': key_points,
        'sourceName': 'jvm-knowly（《深入理解Java虚拟机（第3版）》题库）',
        'sourceType': 'original',
        'applicableVersion': 'HotSpot JDK 8/11 为主，部分题目涉及 JDK 17/21 差异',
        'sourceDate': DATE,
        'verifiedAt': DATE,
        'reviewStatus': 'verified',
    }


def main():
    ensure_categories()
    raw = json.load(open(RAW, encoding='utf-8'))
    kp_by_id = {k['id']: k for k in raw['knowledgePoints']}
    packs_dir = os.path.join(BANK, 'packs')
    os.makedirs(packs_dir, exist_ok=True)

    by_chapter = {}
    for q in raw['questions']:
        by_chapter.setdefault(q['chapterId'], []).append(q)

    total = 0
    for chapter in sorted(by_chapter):
        if chapter not in CHAPTER_MAP:
            raise SystemExit(f'未映射章节：{chapter}')
        cat, sub, name = CHAPTER_MAP[chapter]
        pack_id = f'jvm-book-{chapter.lower()}'
        questions = [
            convert(q, i, chapter, cat, sub, kp_by_id)
            for i, q in enumerate(by_chapter[chapter], 1)
        ]
        pack = {
            'schemaVersion': 1,
            'packId': pack_id,
            'name': f'JVM 教材题库 · {name}',
            'module': 'tech',
            'version': 1,
            'updatedAt': DATE,
            'source': {
                'name': 'jvm-knowly 题库（依据《深入理解Java虚拟机（第3版）》整理）',
                'url': '',
                'license': '依据公开教材知识整理，题目由 jvm-knowly 项目维护',
            },
            'questions': questions,
        }
        out = os.path.join(packs_dir, f'{pack_id}.json')
        with open(out, 'w', encoding='utf-8') as f:
            json.dump(pack, f, ensure_ascii=False, indent=2)
            f.write('\n')
        total += len(questions)
        print(f'wrote {os.path.basename(out)}: {len(questions)} questions')
    print(f'total merged: {total}')


if __name__ == '__main__':
    main()
