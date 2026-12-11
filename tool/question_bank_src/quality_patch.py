# -*- coding: utf-8 -*-
"""现有题包质量修补（可重复执行，幂等）。

解决的问题：
  1. 旧题包把一级分类直接写入 categoryId、subCategoryId 留空，导致二级分类筛选不到题目；
     按知识点关键词重新挂载到合法的二级分类。
  2. pm-scenarios 场景题缺少 analysis，补齐理论依据 / 风险提示 / 复盘建议。
  3. 极少数题目缺少 keyPoints，按知识点补齐。
  4. 技术类高频背题补充 interviewAnswer（结论 + 要点 + 面试提示）。
  5. 修改过的题包 version 提升到 2，确保 App 首次启动后能增量更新已有本地题包。

注意：执行顺序应在各生成器之后、build_manifest.dart 之前。
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
BANK = os.path.join(ROOT, 'assets', 'question_bank')
PACKS = os.path.join(BANK, 'packs')

# (二级分类, 关键词列表)。按顺序匹配，先具体后通用。
RULES = {
    'tech-java-basic': ('java-basic', [
        ('java-basic-string', ['string', '字符串', 'stringbuilder', 'stringbuffer', '常量池', 'intern']),
        ('java-basic-new-features', ['java 8', 'java 17', 'java 21', 'java8', 'java17', 'java21',
                                    'lambda', 'stream api', 'optional', 'var 关键字', '新特性',
                                    '接口默认方法', '函数式']),
        ('java-basic-collection', ['hashmap', 'hashtable', 'arraylist', 'linkedlist', 'list', 'map',
                                   'set', '集合', '迭代器', 'concurrenthashmap', 'treemap', 'hashset',
                                   '数组', '时间复杂度', '红黑树']),
        ('java-basic-reflection', ['反射', '泛型', '注解', 'spi', '动态代理', '序列化', '类型擦除']),
        ('java-basic-io', ['io', 'nio', '输入流', '输出流', '字节流', '字符流', 'bufferedreader']),
    ], 'java-basic-oop'),
    'tech-java-concurrent': ('java-concurrent', [
        ('concurrent-pool', ['线程池', 'threadpool', 'executors', '阻塞队列', 'completablefuture',
                             'forkjoin', '拒绝策略', 'cachedthreadpool', '虚拟线程']),
        ('concurrent-jmm', ['jmm', 'happens-before', 'volatile', '内存模型', '并发三特性',
                            'final 语义', '可见性', '有序性']),
        ('concurrent-locks', ['cas', 'aqs', 'reentrantlock', '锁', 'lock', 'semaphore', '读写锁',
                              'stampedlock', '乐观锁', '悲观锁', 'synchronized', '监视器锁']),
        ('concurrent-containers', ['原子类', '并发容器', 'threadlocal', '上下文传递', '同步工具类']),
        ('concurrent-design', ['死锁', '高并发', '线程安全', '并发风险']),
    ], 'concurrent-basics'),
    'tech-jvm': ('jvm', [
        ('jvm-troubleshooting', ['排查', '工具', 'oom', '内存泄漏', 'cpu', '堆快照', '线程状态', '故障']),
        ('jvm-tuning', ['参数', '调优', 'gc 日志', 'gc日志', '收集器选型', '分代调优', '元空间参数', '堆参数']),
        ('jvm-classloading', ['类加载', '双亲委派', '类初始化', '类卸载', '准备阶段', '自定义类加载器']),
        ('jvm-gc', ['gc', '收集器', '垃圾', '引用类型', '对象存活', '内存分配', 'cms', 'g1', 'zgc',
                    '分代', '回收', '对象创建']),
    ], 'jvm-memory'),
    'tech-database': ('database', [
        ('other-db', ['mongodb', 'nosql']),
        ('mysql-arch', ['主从', '分库分表', '架构', '扩展', '备份', '自增主键', '存储引擎',
                        '存储结构', '字符集', 'binlog', '两阶段提交']),
        ('mysql-optimize', ['执行计划', 'explain', 'sql 优化', 'sql优化', '慢查询', '分页',
                            '计数优化', '排序优化', '写入优化', '隐式转换', '索引失效', '索引设计']),
        ('mysql-transaction', ['事务', 'mvcc', '锁', '隔离级别', '幻读', '间隙锁', '死锁',
                               '并发问题', '日志', 'redolog', 'undolog']),
    ], 'mysql-index'),
    'tech-redis': ('redis', [
        ('redis-lock', ['分布式锁', 'redlock', 'redisson']),
        ('redis-consistency', ['一致性', '双写', '缓存更新', '多级缓存']),
        ('redis-cache-problems', ['穿透', '击穿', '雪崩', '热 key', '大 key', '缓存三大问题', '布隆过滤器']),
        ('redis-persistence', ['rdb', 'aof', '主从', '哨兵', 'cluster', '持久化']),
    ], 'redis-ds'),
    'tech-redis-ext': ('redis', [
        ('redis-lock', ['分布式锁', 'redlock', 'redisson']),
        ('redis-consistency', ['一致性', '双写', '缓存更新', '多级缓存']),
        ('redis-cache-problems', ['穿透', '击穿', '雪崩', '热 key', '大 key', '缓存三大问题', '布隆过滤器']),
        ('redis-persistence', ['rdb', 'aof', '主从', '哨兵', 'cluster', '持久化']),
    ], 'redis-ds'),
    'tech-mq': ('mq', [
        ('mq-advanced', ['积压', '死信', '延迟', '事务消息', '顺序消息实现']),
        ('mq-reliability', ['丢失', '幂等', '重复', '顺序性', 'acks', 'exactly-once', '持久化', '可靠性']),
    ], 'mq-basics'),
    'tech-spring': ('spring', [
        ('spring-cloud', ['微服务', '注册中心', 'eureka', '网关', '配置中心', 'cap 选型',
                          '服务稳定性', '可观测性', 'feign']),
        ('spring-boot', ['spring boot', 'springboot', '自动装配', 'starter', '可执行 jar',
                         '外部化配置', '条件装配', '启动流程', '核心注解', '常用注解']),
    ], 'spring-framework'),
    'tech-distributed': ('distributed', [
        ('dist-id-lock', ['雪花', '唯一 id', '分布式 id', '分布式锁', '一致性哈希']),
        ('dist-transaction', ['事务', 'tcc', 'saga', '幂等']),
        ('dist-design', ['限流', '负载均衡', '高并发', '秒杀', '设计']),
    ], 'dist-theory'),
    'tech-dist-ext': ('distributed', [
        ('dist-id-lock', ['雪花', '唯一 id', '分布式 id', '分布式锁']),
        ('dist-transaction', ['事务', 'tcc', 'saga', '幂等']),
        ('dist-design', ['限流', '负载均衡', '高并发', '秒杀', '系统设计']),
    ], 'dist-theory'),
    'tech-frontend': ('frontend', [
        ('fe-vue', ['vue', 'composition', 'ref', 'reactive', 'computed', 'watch', 'pinia', '组件',
                    '生命周期', '虚拟dom', 'nexttick', 'keep-alive', 'v-model']),
    ], 'fe-basic'),
    'tech-algorithm': ('algorithm', [
        ('algo-leetcode', ['两数之和', '链表高频', 'lru', '高频题']),
        ('algo-dp', ['动态规划', '背包', '回溯', '贪心']),
        ('algo-search-sort', ['二分', '排序', '快排', '双指针', '滑动窗口', '查找']),
    ], 'algo-structure'),
    'tech-devops': ('devops', [
        ('ops-observability', ['可观测', 'prometheus', '日志', '链路', '监控', 'grafana']),
        ('ops-cicd', ['ci/cd', 'jenkins', 'maven', '构建', '流水线']),
        ('ops-docker', ['docker', 'kubernetes', 'k8s', '容器']),
    ], 'ops-linux'),
    'tech-ai-ext': ('ai', [
        ('ai-vector-db', ['向量', 'embedding', 'ann', 'hnsw', '相似度', '维度', '归一化', '召回率']),
        ('ai-agent', ['agent', 'mcp', 'react', 'function calling', '工具调用']),
        ('ai-llm', ['transformer', 'token', 'prompt', '微调', 'lora', '幻觉', '量化', '上下文']),
    ], 'ai-rag'),
    'tech-agent': ('ai', [('ai-agent', ['agent', 'mcp', 'react', 'function'])], 'ai-agent'),
    'tech-rag': ('ai', [('ai-agent', ['agent'])], 'ai-rag'),
    'tech-rag-agent-ext': ('ai', [('ai-agent', ['agent', 'mcp', 'react', 'function calling'])], 'ai-rag'),
    'pm-core': ('pm-basic', [
        ('pm-schedule', ['关键路径', '进度', '三点估算', '里程碑', '压缩', '赶工', '快速跟进']),
        ('pm-cost', ['成本', '挣值', 'evm', 'eac', 'etc', 'tcpi', '投资回收']),
        ('pm-quality', ['质量', '控制图', '帕累托', '审计']),
        ('pm-integration-scope', ['章程', '变更', '配置', '范围', 'wbs', '需求', '收尾', '整体']),
        ('pm-stakeholder', ['干系人', '发起人', '客户']),
    ], 'pm-basic'),
    'pm-domains': ('pm-basic', [
        ('pm-agile', ['敏捷', 'sprint', 'scrum', '看板', '燃尽', '用户故事', '故事点', '站会', '自组织']),
        ('pm-stakeholder', ['干系人', '发起人', '客户', '权力利益', 'salience', '满意度']),
        ('pm-risk-procurement', ['风险', '合同', '供应商', '采购', '应急', '蒙特卡洛']),
        ('pm-resource-comm', ['raci', '团队', '沟通', '冲突', '资源', '绩效', '虚拟团队', '周报', '问题升级']),
    ], 'pm-basic'),
    'pm-knowledge': ('pm-basic', [
        ('pm-schedule', ['关键路径', '进度', '三点', '赶工', '快速跟进', '甘特图', '里程碑', '依赖关系']),
        ('pm-cost', ['成本', '挣值', 'eac', '投资回收', '估算方法']),
        ('pm-quality', ['质量', '控制图', '帕累托', '审计', '七种']),
        ('pm-integration-scope', ['章程', '变更', '配置', '范围', 'wbs', '需求', '过程组', '知识领域']),
        ('pm-stakeholder', ['干系人', '发起人', '客户', 'salience']),
    ], 'pm-basic'),
    'pm-ext': ('pm-scenario', [
        ('pm-scenario-cost', ['成本', '预算', '采购']),
        ('pm-scenario-schedule', ['进度', '工期', '赶工', '关键路径']),
        ('pm-scenario-quality', ['质量', '测试', '技术方案验证']),
        ('pm-scenario-scope', ['需求', '范围', '加功能', '签字']),
        ('pm-scenario-risk', ['风险', '离职', '故障', '迁移']),
        ('pm-scenario-closing', ['验收', '复盘', '收尾']),
    ], 'pm-scenario-team'),
    'pmp-exam': ('pmp', [
        ('pmp-pmbok8', ['pmbok8', '第八版']),
        ('pmp-pmbok7', ['pmbok7', '绩效域', '原则']),
        ('pmp-agile', ['敏捷', 'scrum', '引导']),
        ('pmp-calc', ['挣值', '计算', 'evm', '浮动', '进度压缩']),
        ('pmp-scenario', ['冲突', '变更', '风险', '沟通', '质量']),
    ], 'pmp-pmbok6'),
    'pmp-ext': ('pmp', [
        ('pmp-pmbok8', ['pmbok8', '第八版']),
        ('pmp-pmbok7', ['pmbok7', '绩效域', '十二原则', '八大绩效']),
        ('pmp-agile', ['敏捷', 'scrum', '宣言', '混合', '速度', '估算']),
        ('pmp-calc', ['挣值', '计算', 'evm', 'pert', '浮动', 'emv', '沟通渠道', '决策树']),
        ('pmp-scenario', ['冲突', '变更', '风险', '不满', '质量', '进度落后']),
    ], 'pmp-pmbok6'),
    'ruankao-exam': ('ruankao', [
        ('ruankao-essay', ['论文']),
        ('ruankao-case', ['案例', '挣值', '变更', '风险', '质量', '进度']),
    ], 'ruankao-comprehensive'),
    'ruankao-ext': ('ruankao', [('ruankao-essay', ['论文'])], 'ruankao-case'),
}


def load_categories():
    path = os.path.join(BANK, 'categories.json')
    data = json.load(open(path, encoding='utf-8'))
    return {c['id']: c.get('parentId') for c in data['categories']}


def text_of(q):
    return f"{q.get('knowledgePoint', '')} {q.get('title', '')} {q.get('question', '')}".lower()


def pick_sub(pack_id, q, parents):
    rule = RULES.get(pack_id)
    if not rule:
        return None
    cat, choices, default = rule
    text = text_of(q)
    for sub, keywords in choices:
        if any(kw in text for kw in keywords):
            return cat, sub
    return cat, default


def first_sentence(text):
    clean = re.sub(r'^[#*\s]+', '', text or '').strip()
    for sep in ['。', '！', '？', '\n']:
        idx = clean.find(sep)
        if 0 < idx <= 140:
            return clean[:idx + 1]
    return clean[:140]


def patch_pack(path, parents):
    pack = json.load(open(path, encoding='utf-8'))
    pack_id = pack['packId']
    changed = False
    for q in pack['questions']:
        cat = q.get('categoryId')
        sub = q.get('subCategoryId')
        # 旧题包：一级分类挂在 categoryId 且无 subCategoryId
        if not sub and parents.get(cat) is None:
            mapped = pick_sub(pack_id, q, parents)
            if mapped and mapped[1] in parents and parents[mapped[1]] == mapped[0]:
                q['categoryId'], q['subCategoryId'] = mapped
                changed = True
        if not q.get('analysis') and q.get('questionType') == 'scenario':
            parts = []
            for key, label in [('theoryReference', '考查依据'), ('riskAnalysis', '风险提示'),
                               ('practicalTips', '复盘建议')]:
                if q.get(key):
                    parts.append(f'**{label}**：{q[key]}')
            if parts:
                q['analysis'] = '\n\n'.join(parts)
                changed = True
        if not q.get('keyPoints'):
            q['keyPoints'] = [q.get('knowledgePoint', '知识点'), '核心考点']
            changed = True
        if (pack['module'] == 'tech' and q.get('questionType') == 'recall'
                and q.get('frequency', 0) >= 5 and not q.get('interviewAnswer')):
            points = q.get('keyPoints') or []
            bullets = '\n'.join(f'{i}. {p}' for i, p in enumerate(points[:5], 1))
            q['interviewAnswer'] = (
                f"**一句话回答**：{first_sentence(str(q.get('answer', '')))}\n\n"
                f"**展开要点**：\n{bullets or '- 按知识点展开说明'}\n\n"
                '**面试提示**：先给结论，再按要点展开；结合项目中的取舍与踩坑经历会更有说服力。'
            )
            changed = True
    if changed:
        pack['version'] = max(int(pack.get('version', 1)), 2)
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(pack, f, ensure_ascii=False, indent=2)
            f.write('\n')
    return changed


def main():
    parents = load_categories()
    changed = 0
    for name in sorted(os.listdir(PACKS)):
        if not name.endswith('.json') or name.startswith('jvm-book-'):
            continue
        if patch_pack(os.path.join(PACKS, name), parents):
            changed += 1
            print(f'patched {name}')
    print(f'patched packs: {changed}')


if __name__ == '__main__':
    main()
