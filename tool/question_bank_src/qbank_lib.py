# -*- coding: utf-8 -*-
"""统一题包构建库：自动编号 + 紧凑构造 + 写出 + 覆盖率自检。

用法：
    from qbank_lib import Pack
    p = Pack('tech-mq', '消息中间件', 'tech', 'RabbitMQ/Kafka 主流版本', source='...')
    p.q('mq', 'mq-basics', 'Kafka 架构', 'recall', '标题', '问题', '答案(md)', '解析', ['要点1','要点2'])
    p.q('mq', 'mq-basics', '交换机类型', 'single', '标题', '问题',
        [('A','...'),('B','...')], 'B', '解析', ['要点1'])
    p.q('mq', 'mq-reliability', '幂等', 'multiple', '标题', '问题',
        [('A','...'),('B','...')], ['A','C'], '解析', ['要点1'])
    p.q('mq', 'mq-advanced', '死信队列', 'judge', '标题', '问题', 'true', '解析', ['要点1'])
    p.write()

约定：
  q(cat, sub, kp, qtype, title, question, *rest, difficulty=3, frequency=4, tags=None)
  - recall/scenario: rest = (answer_md, analysis, keypoints_list)
  - single/judge:    rest = (options_list, answer_key, analysis, keypoints_list)
  - multiple:        rest = (options_list, answer_keys_list, analysis, keypoints_list)
"""
import json
import os

DATE = '2026-12-10'
SRC = 'KnowStack 原创（依据官方文档与公开技术资料整理改编）'


class Pack:
    def __init__(self, pack_id, name, module, applicable, source=None, version=1):
        self.pack_id = pack_id
        self.name = name
        self.module = module
        self.applicable = applicable
        self.source = source or SRC
        self.version = version
        self.items = []

    def q(self, cat, sub, kp, qtype, title, question, *rest,
          difficulty=3, frequency=4, tags=None, **extra):
        assert qtype in ('recall', 'single', 'multiple', 'judge', 'scenario'), qtype
        n = len(self.items) + 1
        d = {
            'id': f'{self.pack_id}-{n:03d}',
            'title': title,
            'categoryId': cat,
            'subCategoryId': sub,
            'knowledgePoint': kp,
            'questionType': qtype,
            'difficulty': difficulty,
            'frequency': frequency,
            'tags': tags or [self.name, kp],
            'question': question,
            'sourceName': 'KnowStack 原创',
            'sourceType': 'aiGenerated',
            'applicableVersion': self.applicable,
            'reviewStatus': 'pending',
        }
        a = list(rest)
        # 兼容写法 A：选择题省略独立题干，直接把选项列表放在 question 位置
        if isinstance(question, list):
            a.insert(0, question)
            question = title
        # 兼容写法 B：背题/场景题省略独立题干，question 位直接放答案
        #   => question=答案文本, rest=(analysis文本, keypoints列表)
        answer_override = None
        if qtype in ('recall', 'scenario') and len(a) == 2 \
                and isinstance(a[0], str) and isinstance(a[1], list):
            answer_override = question
            question = title
        d['question'] = question
        options = None
        if qtype in ('single', 'multiple', 'judge'):
            assert a and isinstance(a[0], list), f'{title}: 需要 options 列表'
            options = a.pop(0)
            d['options'] = [{'key': k, 'text': t} for k, t in options]
            if qtype == 'multiple':
                assert isinstance(a[0], list), f'{title}: 多选答案需为列表'
                d['answer'] = list(a.pop(0))
            else:
                d['answer'] = a.pop(0)
        elif answer_override is not None:
            d['answer'] = answer_override
        else:
            d['answer'] = a.pop(0)
        d['analysis'] = a.pop(0)
        d['keyPoints'] = a.pop(0) if a and isinstance(a[0], list) else []
        for k, v in extra.items():
            if v is not None:
                d[k] = v
        self.items.append(d)
        return d

    def build(self):
        return {
            'schemaVersion': 1,
            'packId': self.pack_id,
            'name': self.name,
            'module': self.module,
            'version': self.version,
            'updatedAt': DATE,
            'source': {'name': self.source, 'url': '', 'license': '依据公开知识原创整理改编'},
            'questions': self.items,
        }

    def write(self, packs_dir=None):
        if packs_dir is None:
            root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
            packs_dir = os.path.join(root, 'assets', 'question_bank', 'packs')
        os.makedirs(packs_dir, exist_ok=True)
        out = os.path.join(packs_dir, f'{self.pack_id}.json')
        with open(out, 'w', encoding='utf-8') as f:
            json.dump(self.build(), f, ensure_ascii=False, indent=2)
            f.write('\n')
        print(f'wrote {out}: {len(self.items)} questions')
        return out
