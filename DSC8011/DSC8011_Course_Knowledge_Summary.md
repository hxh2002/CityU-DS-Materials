# DSC8011 Social Foundations of Data Science
## 课程知识总结（Weeks 1–7）· 面向 Individual Essay 1 论文评析

> 覆盖材料：Weeks 1–7 全部讲义、Concept Map 集成图、Rubric 学生指南、Syllabus、四篇课堂练习论文、Week 5–6 阅读包（Wang et al. 2023）、Week 7 智能手机案例、Castelo et al. (2025) 原文。
> 全部关键术语采用「**English 中文**」对照。英文示范句可直接改写进作业，但必须替换成你自己论文中的事实与页码。

---

## 0. 这份资料怎么用

| 你的处境 | 先读 |
| --- | --- |
| 完全没头绪，明天要交 | §1 评分地图 → §2 五段框架 → §12 目标论文解剖 → §13 句型库 |
| 想拿高分（Gap 满分 30） | §2、§10 概念辨析、§12.6 五个候选 gap |
| 概念混淆（信度/效度/不变性） | §10 十二组辨析表 |
| 复习考试 | §3–§9 逐周 + §14 术语速查 + §15 自测题 |

**一句话总纲**：这门课不问你「这篇论文好不好」，只问你「**这条主张的哪一环证据不足，缺的证据长什么样**」。

---

## 1. 作业与评分：一页地图

### 1.1 五段结构与分值

| 段落 | 分值 | 必须回答 | 最容易丢分的地方 |
| --- | --- | --- | --- |
| **Claim 主张** | 15 | 作者究竟断言什么？对谁、何地、何时、比较什么？ | 把话题/标题当成 claim；把观测结果当成作者的 broader interpretation |
| **Records 记录** | 20 | 参与者如何被选、变量如何测、数据如何分析？结果由哪些记录产生？ | 罗列方法不解释它如何支撑结果；没有页码；没有 documented strength |
| **Gap 缺口** | 30 | 证据与主张之间哪一环最薄弱？用哪个课程概念解释？它如何改变估计/不确定性/解释/适用范围？ | 泛泛说 "sample is biased"；不标注证据状态；不承认设计已有的保护 |
| **Check 检查** | 20 | 什么证据能检验这个缺口？不同结果分别意味着什么？ | 只说 "use a mixed model" / "collect more data"，不说明比较与预期结果 |
| **Conclusion 结论** | 15 | 现在最可辩护的结论是什么？什么仍不确定？什么结果会改变你的判断？ | 重复或全盘否定作者；把 concern 当成「无效应」的证明 |

**算分**：`criterion points = maximum points × rating ÷ 4`。rating 为 0–4，可给半档。

### 1.2 评分锚点（把 4 分的描述压缩成可执行动作）

| 段落 | 拿 3 分 | 拿 4 分（多做的事） |
| --- | --- | --- |
| Claim | 准确复述 + 位置 + 主张类型 + population/setting/time/comparison | 把 **observed result 观测结果** 与 **broader interpretation / proposed use 更广解释或拟用用途** 分开；说明你评审的是哪一条、为什么 |
| Records | 说清生成与分析的关键步骤 + 页码 + 区分 observed / compared / assigned units + 解释一个 documented strength | 只选与结论有关的设计细节；区分 reported / inferred / missing；说明该优势防住了什么、**防不住什么** |
| Gap | 用论文证据 + 正确概念 + 机制 + **evidence status** + 承认设计已有的保护 | 用 **rival explanation 竞争解释** 或论文自带 safeguard 检验你的担忧；指出最重要的未决环节；说明方向/大小哪些已知、哪些未知 |
| Check | 指定所需证据 + 比较或模式 + 不同结果如何 strengthen / weaken / narrow + 区分「用现有记录」与「需新数据」 | 说明该检查的 **assumption 假设**、可行性、仍无法解决什么；不同结果如何区分你的担忧与竞争解释 |
| Conclusion | 现在支持什么、仍不确定什么、为什么；兼顾 strength 与 gap；分开观测发现与因果/总体/政策主张 | 形成精确判断、保留作者合理贡献、说明未决问题如何限制用途、写出「什么结果会改变我的判断」 |

### 1.3 三类证据状态（Gap 段必须选一个）

| 状态 | 含义 | 写法 |
| --- | --- | --- |
| **Demonstrated problem 已证实的问题** | 论文自己的数字/表格显示问题确实发生 | "Table 2 shows X; this is a demonstrated problem because …" |
| **Plausible concern 合理的担忧** | 有机制上的理由可能发生，但未被证明 | "This is a plausible concern: if …, the estimate could …" |
| **Reporting gap 报告缺口** | 报告缺少判断所需的信息；**未报告 ≠ 未做** | "The paper does not report …; this is a reporting gap, not evidence that bias occurred." |

> 高频扣分：把 reporting gap 写成 demonstrated problem（"they did not report attrition, so the result is biased"）。

### 1.4 六条硬规则

1. 每个事实都带位置：`p.3`, `§2.4`, `Table 1`, `Figure 3`, `SI Appendix, Table S5`。
2. 必须写 **一个 documented strength**，并说明它挡住了什么威胁、挡不住什么。
3. 一个优先诊断胜过六个缺点；**清晰的概念 + 机制 + 后果** 才有分。
4. 不要用「不显著」证明「无差异」；不要用「有担忧」证明「无效应」。
5. 描述性论文不因「不是实验」而失败；测量工具不因「是自评」而失效 —— 要问**具体用途**需要什么证据。
6. 允许支持作者。评分指南明确：**a critique can support the authors**，堆缺点不加分。

### 1.5 提交前 Checklist

- [ ] Claim：我写的是作者的主张（不是我的主张），有位置，有类型，有 scope。
- [ ] Records：我解释了关键步骤，给了页码，写了一个 documented strength 及其保护范围。
- [ ] Gap：我给了机制（改变 estimate / uncertainty / interpretation / scope 中的哪一个），并标注 evidence status。
- [ ] Check：我说了查什么、怎么比、两种结果分别意味着什么、还剩下什么没解决。
- [ ] Conclusion：我说了现在支持什么、仍不确定什么、什么证据会改变判断。

---

## 2. 总框架：Claim → Records → Gap → Check → Conclusion

### 2.1 七周主线（每周只加一个问题，前面的检查不能丢）

| 周 | 问题 | 核心概念锚点 | 这一步仍可能错在哪 |
| --- | --- | --- | --- |
| **1 Claim** | 究竟断言什么？ | description / association / prediction / causation；target quantity；intended use | 清晰的主张也可能建立在薄弱记录上 |
| **2 Production** | 事件如何变成记录？ | **DGP 数据生成过程**；found / made / hybrid data；recruitment / recording / coding / linkage / filtering；observation unit / denominator | 记录再准确也可能漏掉人 |
| **3 Representation** | 记录代表谁？ | target population / sampling frame / observed sample；coverage / nonresponse / self-selection；probability sampling / sampling error / selection bias | 再有代表性的样本也可能测错构念 |
| **4 Measurement** | 这个分数意味着什么？ | construct / operationalisation / indicator / proxy / score；validity；reliability；measurement invariance | 有意义的分数也可能进入误导性比较 |
| **5 Comparison** | 在比较哪些单位与情境？ | within / between；aggregation；composition；confounding；ecological fallacy；Simpson's paradox；interaction；overlap | 比较对了，还要查依懒与因果 |
| **6 Dependence** | 哪些记录共享信息？ | clustering / repeated measures / pseudoreplication；ICC；design-appropriate uncertainty | 不确定性对了，仍不等于因果 |
| **7 Causality** | 什么支持干预主张？ | causal estimand；potential outcomes / counterfactual；identification；random assignment；noncompliance / attrition / ITT / interference | 识别对了，还要查执行与外推 |

> 讲义原句：**"Keep the earlier questions."** 一个可辩护的分数仍可能进入误导性比较；正确的比较仍需要合适的不确定性；正确的不确定性仍不建立因果。

### 2.2 五段与概念的对应（选 1–2 个真正贴合的，不要全用）

| 段落 | 优先调用 |
| --- | --- |
| Claim | 四类主张、scope、target quantity、intended use、narrow estimand |
| Records | DGP 五阶段、found/made/hybrid、单位与分母、documented safeguard、random assignment、ITT |
| Gap | 依论文性质选：coverage/selection；construct validity；comparability；confounding/aggregation；pseudoreplication；attrition/noncompliance/interference |
| Check | benchmark、prospective test、cognitive interview、measurement invariance test、local comparison、cluster-aware uncertainty、attrition sensitivity |
| Conclusion | 分开 observed result / causal claim / population claim / policy use；写 residual limitation |

### 2.3 主张四级阶梯（判断 claim 类型的最快工具）

| 层级 | 英文表述 | 需要什么证据 |
| --- | --- | --- |
| **Description 描述** | "X is higher in group A than group B." | 可比的测量 + 合适的样本 |
| **Association 关联** | "X and Y vary together." | 关联设计 + 排除共同原因的部分证据 |
| **Prediction 预测** | "X predicts Y at a later time." | 未来时间切分 + 事前锁定 + 命名基线 |
| **Causation 因果** | "Changing X changes Y." | 反事实 + 识别策略（随机分配或可辩护的调整） |
| （第五级）**Decision benefit 决策收益** | "Changing X will improve Y enough to matter." | 预设的最小实际重要效应 + 前瞻检验 |

**判定动作**：把句子补全为 `for whom / where / when / which outcome / compared with what`。补不全，就说明 claim 还没被准确复述。

---

## 3. Week 1｜Claim：社会主张与数据生成过程

### 3.1 本周一句话

任何社会主张都是某个 **data-generating process 数据生成过程** 的终点；评审要「往回走到过程，再往前走回谁承担错误」。

### 3.2 核心概念

| 术语 | 含义 | 用法 |
| --- | --- | --- |
| **Social claim 社会主张** | 由记录转化、借科学权威与传播获得授权、可能推动决策的陈述 | 分析对象 |
| **Data-generating process (DGP) 数据生成过程** | 产生观测数据的整套人的、记录的与随机机制 | 三层：human / recording / stochastic |
| **Human layer 人的层** | norms 规范、institutions 制度、incentives 激励、access 可及性 | 决定「人们做了什么」 |
| **Recording layer 记录层** | interfaces 界面、eligibility 资格、logging 日志、labels 标签 | 决定「什么变得可读」 |
| **Stochastic layer 随机层** | sampling 抽样、noise 噪声、dependence 相依、model assumptions 模型假设 | 决定「哪一次实现出现」 |
| **Realization 一次实现** | 观测数据只是过程的一次抽样结果 | 反驳「数据是中性输入」 |
| **Narrow target 窄目标 / narrow estimand 窄估计量** | 把主张收窄到真正被测量、被随机化、被观察的单位与时间 | 写 Claim 与 Conclusion 的锚 |
| **Rival explanation 竞争解释** | 同样能解释该观察的替代机制 | Gap 4 分要求用它检验自己 |
| **Residual limitation 残余局限** | 修复后仍未解决的限制 | Conclusion 必写 |

### 3.3 四个诊断动作

1. **Reconstruct 重建**：画出 human → recording → stochastic 的链条。
2. **Challenge 质疑**：提出有机制依据的威胁（不是 "limitation" 套话）。
3. **Repair 修复**：改动链条上**最早可行**的一环。
4. **Test 检验**：设计一个能证明自己错的比较（**falsifiable 可证伪**）。

### 3.4 课程案例锚点

| 案例 | 断点 |
| --- | --- |
| Google Flu Trends | **capture + drift 捕获与漂移**：算法混淆、非平稳、过拟合 |
| Rwanda 贫困地图 | **selection 选择**：五道门（ownership / provider / activity / response / linkage） |
| 医疗风险分数（Obermeyer） | **proxy 代理标签**：cost = need + access + trust + treatment + prices |
| Facebook 情绪传染 | **construct 构念**：词 ≠ 情绪；外加治理问题 |

### 3.5 英文句式

> The authors claim that …, as stated in the Abstract (p.1) and the Significance Statement. This is a **causal claim** about …, not merely a description. I assess this claim rather than the broader policy implication because the trial can speak to the former but not the latter.

> The reported result is that … (p.3, Fig. 1). The authors' broader interpretation — that … — is a further step that requires evidence about mechanisms and populations outside the trial.

---

## 4. Week 2｜Production：记录如何变成证据

### 4.1 本周一句话

先问「**谁为了什么目的造了这条记录**」，再问「这条记录代表谁、除以谁」。

### 4.2 核心概念

| 术语 | 含义 | 例子 |
| --- | --- | --- |
| **Found data 现成数据** | 为其他目的而创建、被复用的记录 | 公开帖子、通话详单、街景图像 |
| **Made data 制造数据** | 为当前问题刻意采集 | 问卷、评分、实验反应、人工标注 |
| **Hybrid data 混合数据** | 既有记录 + 刻意采集的测量/标注 | 街景图像 + ACS 统计 + 人工标注 |
| **Provenance 来源链** | 记录从产生到可分析的路径 | 谁记录、为何记录、经过哪些系统 |
| **Eligibility 资格** | 谁有机会出现在记录里 | 只有 iPhone 用户 |
| **Capture and filtering 捕获与过滤** | 系统留存、剔除或未能记录了什么 | 只保留公开推文、剔除含 URL 帖子 |
| **Linkage 链接** | 把两份来源按标识对齐 | 调查受访者 ↔ 话单 |
| **Observation unit 观察单位** | 一条记录描述什么 | 一条帖子、一名儿童、一国一年、一个交易日 |
| **Denominator 分母** | 比率下面「本应被计入」的总体 | 帖子数 ≠ 人数 ≠ 独立检验数 |
| **Aggregation 聚合** | 把多条记录合成摘要 | 日情绪分数、地区均值 |

### 4.3 五个生产阶段（Records 段可以直接照此写）

1. **Source and purpose 来源与目的**：谁造、为何造。
2. **Eligibility and action 资格与行动**：谁能出现、谁实际产生了痕迹。
3. **Capture and filtering 捕获与过滤**：系统保留/排除/未记录什么。
4. **Measurement and labels 测量与标签**：文本、图像、事件如何变成变量。
5. **Analysis 分析**：分组、时点与模型如何把记录变成结果。

### 4.4 判断规则

- **More records ≠ more people ≠ more coverage ≠ more independent tests.**（记录多不等于人更多、覆盖更广、独立检验更多。）
- 一个精心设计的分数是**测量规则**，本身不产生代表性样本。
- 低应答率只是「该查的问题」，不是偏倚的已知方向或大小。
- 缺失的事实在证据确立前保持 **unknown**，不要替它填方向。

### 4.5 英文句式

> The evidence comes from … (p.6). Records were produced by … and linked to … . Because each row is a …, the number of rows is not the number of … . This is a **documented strength** because …; it does not protect against … .

---

## 5. Week 3｜Representation：谁被代表

### 5.1 本周一句话

**覆盖是相对于目标总体而言的**；没有 target，就不能说样本「不完整」。

### 5.2 核心概念

| 术语 | 含义 | 判定问题 |
| --- | --- | --- |
| **Target population 目标总体** | 主张要描述的全部单位 | 谁、何地、何时？ |
| **Sampling frame 抽样框** | 接触合格单位的名单或操作规则 | 平台 + 访问规则 + 日期窗口？ |
| **Observed sample 观测样本** | 产生可用记录并通过分析规则的单位 | 谁真的留下了？ |
| **Coverage gap 覆盖缺口** | 相关单位在 frame 之外 | 谁根本无法被接触？ |
| **Unit nonresponse 单位无应答** | 被选中/邀请但无可用回应 | 邀请数与拒访数？ |
| **Item nonresponse 项目无应答** | 答了部分题，漏掉某个项目 | 哪个变量缺失？ |
| **Self-selection 自选择** | 自己决定是否加入/发帖/回应 | 该选择是否与结果相关？ |
| **Analysis filter 分析过滤** | 语言、完整性、活跃度、离群值规则删记录 | 每条规则改变了谁？ |
| **Probability sampling 概率抽样** | 每个 frame 单位有已知且为正的入选机会 | 设计是否支持推断？ |
| **Design weight 设计权重** | 与 1/p 成比例的基础权重 | 权重来自设计还是事后臆造？ |
| **Sampling error 抽样误差** | 重复抽样下的随机变异 | 与偏倚是两件事 |
| **Selection bias 选择偏倚** | 相对目标的系统性偏离，且与结果相关 | 机制是否连到具体结果？ |
| **Benchmark 基准** | 与目标匹配的外部参照 | 同单位、同资格、同地点、同时期、同定义？ |
| **Post-stratification 事后分层** | 用目标组份额加权已观测组均值 | 组内结果是否可比？稀疏组？ |
| **Composition adjustment 构成调整** | 用目标构成替换样本构成 | 变的是各组贡献，不是组内比率 |

### 5.3 三个必须分开的随机

| 操作 | 回答的问题 | 不能解决 |
| --- | --- | --- |
| **Random selection 随机抽取** | 哪些 frame 单位进入样本 | frame 外覆盖 |
| **Random assignment 随机分配** | 哪些已招募单位接受处理 | 招募代表性、测量效度 |
| **Random test split 随机测试集划分** | 哪些已观测记录被留出 | 任何总体代表性问题 |

> **"A random operation inherits the population on which it operates."** 在一个 opt-in panel 内随机分配，只继承这个 panel。

### 5.4 权重能做什么、不能做什么

- 能：改变已观测记录对估计的贡献；使总量与可信目标份额对齐。
- 不能：造出**完全没观测到的组**、没有发帖的时刻、未被拍摄的街道。
- 必需要假设：在调整组内，已观测单位能代表仍缺失者（就该结果而言）。

**缺失组界限**（讲义例）：A 组占目标 40%、均值 0.70；B 组占 60% 但无观测 → 总均值范围 `0.40×0.70 + 0.60×0 = 0.28` 到 `0.40×0.70 + 0.60×1 = 0.88`。这是**在假设下隐含的范围，不是 confidence interval 置信区间**。

### 5.5 判断规则

- 有文档的排除 ≠ 已证实的偏倚方向。
- 低应答率不告诉你偏倚方向；它告诉你「需要比较应答者与未应答者」。
- benchmark 只验证它实际核对过的变量；人口学构成吻合 ≠ 结果无偏。
- 加权后总量吻合，仍可能因组内结果差异而错。

### 5.6 英文句式

> The participants were recruited through … (p.6), which defines a **sampling frame** of …, not the target population of … . Because entry required …, the observed sample is a **self-selected** subset. This is a **plausible concern**, not a demonstrated bias: if … were related to …, the estimate could … . A matched check would compare … with … .

---

## 6. Week 4｜Measurement：分数意味着什么

### 6.1 本周一句话

**Validity 效度** 不是「工具有没有名」，而是「**这个分数在这种用途、这个人群上的解释有没有证据**」。

### 6.2 从构念到分数的链条

`Construct 构念 → Operationalisation 操作化 → Indicator / proxy 指标或代理 → Score 分数 → Interpretation and use 解释与用途`

| 术语 | 含义 | 例子 |
| --- | --- | --- |
| **Construct 构念** | 想研究的抽象属性 | 问题性手机使用、利他、体验到的情绪 |
| **Operationalisation 操作化** | 把构念变成明示的观察与计分程序 | 「过去一周游戏/娱乐视频/社交浏览的分钟数」 |
| **Indicator 指标** | 实际记录下来的东西 | 送出贴纸数、LIWC 词占比、d-prime |
| **Proxy 代理变量** | 用来代表构念的间接测量 | 用成本代表健康需求 |
| **Score 分数** | 按规则合成的数值 | 九题症状指数、SWB 指数 |
| **Level of measurement 测量层级** | 类别 / 有序 / 计数与时长 | 国家代码不能当数量 |

### 6.3 效度：两套词汇，同一件事

**Concept Map 的传统名称**（Rubric 明确要求会用）：

| 类型 | 含义 | 一句话判据 |
| --- | --- | --- |
| **Construct validity 构念效度** | 证据支持预期的构念含义 | 分数高低能否解释为构念高低？ |
| **Face validity 表面效度** | 看起来相关 | 单独很弱，不能当证据 |
| **Content validity 内容效度** | 内容覆盖构念全域 | 有没有漏掉定义中的活动？ |
| **Convergent validity 聚合效度** | 与相关构念的关系符合预期 | 与独立测量是否同向？ |
| **Discriminant validity 区分效度** | 与不同构念保持区别 | 是否主要在测另一个概念？ |
| **Criterion-related validity 效标关联效度** | 与外部标准相关 | 标准本身是否可靠？ |
| **Concurrent validity 同时效度** | 标准在同期测量 | 同一时点 |
| **Predictive validity 预测效度** | 标准在之后测量 | 预测 ≠ 因果 |
| **Construct underrepresentation 构念代表性不足** | 漏掉构念的重要部分 | 只测时长，没测功能受损 |
| **Construct-irrelevant variance 构念无关变异** | 分数被无关因素影响 | 社会赞许、记忆难度、设备差异 |

**讲义的四种证据要求**（更贴近本课案例，写 Gap 时更好用）：

| 证据 | 问什么 |
| --- | --- |
| **Coverage of meaning 意义覆盖** | 题项是否包含定义中的活动、排除无关活动？ |
| **Relevant agreement 相关一致性** | 与同活动、同时期的独立测量（日记、他评）是否一致？ |
| **Distinct meaning 区分性意义** | 分数反映目标构念，还是主要在测别的？ |
| **Bounded support 有界支持** | 支持「时长」，是否就被当成支持「有害使用」？ |

> 映射：content → coverage of meaning；convergent → relevant agreement；discriminant → distinct meaning；criterion → reference measure。**internal structure（内部结构）与 consequences（后果）在讲义中未展开**，不必硬套。

### 6.4 信度与误差

| 术语 | 含义 | 注意 |
| --- | --- | --- |
| **Reliability 信度** | 在「应一致」的条件下的分数一致性 | 不证明含义正确 |
| **Test–retest reliability 重测信度** | 属性稳定时跨时点一致 | 真实变化不是误差 |
| **Interrater reliability 评分者间信度** | 不同评分者判断一致 | 一致可能只是共享规则 |
| **Intrarater reliability 评分者内信度** | 同一评分者重复评分 | 选择性参考 |
| **Alternate-form reliability 复本信度** | 可比版本之间一致 | 选择性参考 |
| **Internal consistency 内部一致性** | 拟合成量表的题项之间相关 | Cronbach's alpha、split-half |
| **Random error 随机误差** | 在真值上下浮动 | 大样本可减少部分 |
| **Systematic error 系统误差** | 一贯偏离定义内容 | 加样本不能修 |
| **Recall bias 回忆偏倚** | 回忆不准确 | 用日记/即时报告检验 |
| **Social desirability bias 社会赞许偏倚** | 给出有利形象的答案 | 私下作答 vs 访员在场 |
| **Measurement invariance 测量不变性** | 在同一潜在水平上，测量跨组表现可比 | 不能靠统计调整「修好」 |
| **Cross-cultural validity 跨文化效度** | 分数在使用它的文化情境中有证据 | 翻译词可能改变含义 |

### 6.5 三条反直觉规则

1. **评分者一致（interrater reliability）不建立效度**。两个评分者可以一致地使用一个漏掉重要含义的规则。
2. **高相关不等于数值准确**。r = .82 可以与系统性高估并存；相关不是百分比正确率。
3. **alpha 高不等于单维、也不等于适用于改编版本**。`α = .90` 只关于那份题项、那批样本、那种计分。

### 6.6 英文句式

> The score is …, computed as … (p.6). The paper reports α = … for …, which supports **internal consistency** for that index. It does not establish that the adapted index supports …, because … . This is a **construct-validity concern**, not a demonstrated failure.

---

## 7. Week 5｜Comparison：在比较谁、在哪个层级

### 7.1 本周一句话

比较错误往往不在数值，而在**对照选错了**：把不该合并的合并、把不同层级当成同一层级。

### 7.2 四种「单位」必须分开

| 单位 | 定义 | 例 |
| --- | --- | --- |
| **Unit of observation 观察单位** | 在其上记录一个值 | 某时点的一名儿童 |
| **Unit of analysis 分析单位** | 其数值被比较的实体 | 儿童分数、学校均值、国家均值 |
| **Unit of allocation 分配单位** | 被指派条件的单位 | 学校（奶型）、幼儿园 |
| **Level of inference 推断层级** | 结论谈论的层级 | 儿童之间 / 学校均值之间 |

> 一条发现停留在某个层级，**不会自动支持**另一层级的结论。

### 7.3 核心概念

| 术语 | 含义 | 机制 |
| --- | --- | --- |
| **Within-group comparison 组内比较** | 同一情境内比较 | 共享情境被部分控制 |
| **Between-group comparison 组间比较** | 比较不同情境的摘要 | 情境差异混入 |
| **Pooled comparison 合并比较** | 混在一起比 | 同时混入组内与组间两种模式 |
| **Composition effect 构成效应** | 两组子群比例不同 | 合并差异反映构成 |
| **Confounding 混杂** | 暴露与结果的其他原因混在一起 | 即使每个值都测准也存在 |
| **Ecological fallacy 生态谬误** | 用群体层关系断言个体层关系 | 聚合掩盖个体变异 |
| **Simpson's paradox 辛普森悖论** | 合并方向与各子群内方向**相反** | 由构成差异产生，不需要交互 |
| **Interaction 交互** | 对比在不同情境下不同 | 需声明结果尺度 |
| **Overlap / common support 重叠/共同支持** | 两组都在相关情境与协变量范围内被观察到 | 无重叠时模型无法凭空造人 |
| **Adjustment 调整** | 在估计对比时计入已测背景差异 | 只处理已测、已指定的差异 |
| **Standardisation 标准化** | 用统一构成重算比率 | 改变权重，不改变组内比率 |

### 7.4 三个不能互相替代的修补

| 修补 | 能解决 | 不能解决 |
| --- | --- | --- |
| **Adjustment / stratification 调整/分层** | 已测的构成与情境混合 | 未测混杂、缺失组、测量含义 |
| **Interaction 交互** | 对比是否随情境变化 | 混杂、测量可比性、依赖 |
| **Overlap check 重叠检查** | 该对比在数据中是否存在 | 不存在时无法生成缺失组 |

> 讲义金句：**"Adding an interaction is not a general solution to confounding."**

### 7.5 必须记住的数字例

**Simpson 反转**（Pine–Oak，虚构）：较大组 70% vs 90%，较小组 30% vs 50%（Oak 每组都高），合并 62% vs 58%（Pine 高）。标准化到 40% 较大 / 60% 较小后：Pine 46%，Oak 66%。
→ **幅度变化不是反转；只有方向相反才是 Simpson's paradox。**

**校奶案例的对照错配**：生奶 0.4 − 合并对照 0.5 = **−0.1 cm**；巴氏 0.8 − 0.5 = **+0.3 cm**；各奶组与**本校**对照比 = **每校 +0.1 cm**。
→ **"A larger control group can be a worse comparator when it mixes different school backgrounds."**

**Shariff 再分析**（贴纸）：无国家控制 −0.50（SE 0.17, p<.01）→ 有国家类别 −0.08（SE 0.21, p=.70）。
→ 归属关联对「国家调整」敏感；**这不等于证明国家导致差异，也不等于证明效应为零**。

### 7.6 英文句式

> The reported contrast compares … with … . Because the comparison pools …, it mixes **within-context** and **between-context** variation. This is a **demonstrated** feature of the analysis (Table 1), and it matters because … . A country-specific contrast, preceded by an **overlap check**, would show whether … .

---

## 8. Week 6｜Dependence：记录之间共享信息

### 8.1 本周一句话

**行数不是独立信息量**；聚类与重复测量会改变不确定性，而伪重复是**分析错误**，不是设计错误。

### 8.2 三个来源

| 术语 | 含义 | 是否错误 |
| --- | --- | --- |
| **Clustering 聚类** | 不同单位共享情境（同校、同班） | 设计事实，不是错误 |
| **Repeated measures 重复测量** | 同一单位多个时点 | 设计事实，不是错误 |
| **Pseudoreplication 伪重复** | 把依赖记录当作独立重复来分析 | **分析错误** |
| **Interference / spillover 干扰/外溢** | 一人的处理影响另一人的结果 | 设计威胁，强于聚类 |

### 8.3 ICC 与设计效应

- **Intraclass correlation (ICC) 组内相关系数**：`ICC = 组间方差 ÷ 总方差`，在指定模型（如 **random intercept 随机截距**）下解释为「同群相似度」。
- 例：ICC = 0.20 → 该模型下 20% 的方差位于学校之间。
- **Design effect 设计效应**：`1 + (m − 1) × ICC`；m = 20、ICC = 0.10 → **2.9 倍方差**。
- ICC 不是评分者间信度，不是效度证据，也不表示「学校造成了那么多差异」。

### 8.4 三类问题 → 三类方法 → 各自限制

| 问题 | 方法 | 限制 |
| --- | --- | --- |
| 比较错了（对照不共享情境） | **Stratification 分层**、**fixed effects 固定效应** | 不能修复未测的个体选择 |
| 观测依赖 | **Multilevel / mixed-effects model 多层/混合模型** | 模型设定需有理由；情境可能与暴露相关 |
| 不确定性忽略聚类 | **Cluster-aware standard errors 聚类感知标准误**、**resampling 重抽样** | 聚类数很少时需特别处理 |

> 讲义金句：**"A method earns its place by answering a named diagnostic question."** 方法名不是答案。

### 8.5 案例锚点

- **Wang et al. (2023)**：5 个条件 / 5 所幼儿园，253 名儿童 → 方案效应与幼儿园效应完全混杂；把 50 名儿童当成 50 次独立方案分配 = 伪重复。
- **MusicLab (Salganik et al. 2006)**：14,341 名参与者、48 首歌、8 个「worlds」→ 个体选择与市场流行是不同层级的结果。
- **共享情境 vs 同质性 vs 社会影响 vs 干扰**：四者能产生同样的相关模式，聚类本身不识别机制。

### 8.6 英文句式

> The analysis uses a 3 × 2 mixed ANOVA with Time as a **within-subjects** factor (p.7). This addresses the **repeated-measures** structure, so I do not allege pseudoreplication. It does not address …, and it cannot create independent replications at the level of … .

---

## 9. Week 7｜Causality：识别与执行

### 9.1 本周一句话

因果主张需要一个**反事实**；随机分配只能「在平均上」估计它，而**执行**（依从、流失、干扰）决定这个估计是否还对得上原始分配。

### 9.2 核心概念

| 术语 | 含义 | 判定问题 |
| --- | --- | --- |
| **Causal estimand 因果估计量** | 干预对比 + 结果 + 人群 + 时间 | 到底要估哪一个效应？ |
| **Potential outcomes 潜在结果** | 同一单位在不同条件下的结果 | 两个中只能观察到一个 |
| **Counterfactual 反事实** | 同一时期未发生的那一个潜在结果 | 谁提供它？ |
| **Causal identification 因果识别** | 用设计与假设把观测对比连到因果估计量 | 需要哪些假设？ |
| **Random assignment 随机分配** | 机会机制决定条件 | 仍可能**chance imbalance 偶然不平衡** |
| **Covariate adjustment 协变量调整** | 调整有理由的已测变量 | 不能调整未测混杂 |
| **Overlap 重叠** | 相关类型的人能出现在两种条件下 | 模型造不出缺失的对比 |
| **Noncompliance 不依从** | 实际接受 ≠ 被分配 | 有人把 block 关掉 |
| **Attrition 流失** | 被分配者缺少随访结果 | 与不依从是两件事 |
| **Intention-to-treat (ITT) 意向治疗** | 按最初分配比较所有人 | 目标是「分配效应」 |
| **TOT / complier average effect 依从者效应** | 只对依从者的效应（需额外假设） | 不能与 ITT 混说 |
| **Complete-case analysis 完成案例析** | 只分析有全部所需测量的人 | 可能排除部分被分配者 |
| **Sensitivity analysis 敏感性分析** | 在不同缺失假设下重做 | 极值边界不是真值 |
| **Interference / spillover 干扰/外溢** | 他人的处理影响我的结果 | 破坏 no-interference 假设 |
| **Internal validity 内部效度** | 研究内因果解释是否成立 | 分配、接收、记录、分析 |
| **External validity 外部效度** | 能否推广到指定人群/情境 | 含 **temporal external validity 时间外部效度** |

### 9.3 执行审计（四步追踪）

`Assignment 分配 → Receipt 实际接受 → Recorded outcomes 记录结果 → Analysed sample 分析样本`

每一步都会改变「你估的是谁的效应」：

- 分配随机 → 支持**分配效应**；
- 只有 25% 依从 → ITT 估的是「被提供干预」的效应，不是「完全阻断」的效应；
- 只分析完成三次问卷者 → 估的是「完成者」的效应，且完成者基线更健康；
- 极值替换后效应跨零 → 结论对缺失假设敏感。

### 9.4 五条反直觉规则

1. **随机分配不等于随机抽样**：前者管因果对比，后者管代表性。
2. **ITT 保留分配标签，但不能补回缺失结果**。
3. **不显著 ≠ 等价**：`p = .214` 只说明「没有强证据反对相等」，没有检验「差异小到可忽略」；等价需要预设可接受差异 + **equivalence procedure 等价检验**。
4. **依从者分析（TOT）会按处理后行为选人**，若动机同时影响依从与结果，比较就变了。
5. **关注点不是「有没有偏倚」，而是「在哪种缺失假设下结论会变」**。

### 9.5 观察性研究的因果主张（Week 7 transfer）

| 主张类型 | 需要的证据 |
| --- | --- |
| 描述性 | 判断描述、测量、总体；**不需要**实验 |
| 因果但无随机分配 | 说明比较组为何代表相关替代；调整需有理由的混杂变量与假设 |
| 有重叠问题 | 检查相关类型的人能否同时出现在两种条件下；模型不能提供缺席的比较 |

> 讲义金句：**"'Controlled for variables' does not by itself establish causal identification."**

### 9.6 英文句式

> The causal estimand is the average difference in … under immediate assignment versus delayed assignment, from baseline to week 2, among trial participants. Random assignment identifies this contrast under … . It does not guarantee adherence, complete outcome records, or valid scores. Attrition is a **plausible concern** rather than a demonstrated bias: if …, the observed contrast could … .

---

## 10. 高频概念辨析（考试与评分最易混）

### 10.1 Validity vs Reliability vs Invariance vs Comparability

| 概念 | 回答的问题 | 反例 |
| --- | --- | --- |
| **Reliability 信度** | 重复测量是否一致？ | 一把总是短 2 cm 的尺子：可靠但无效 |
| **Validity 效度** | 这个分数在**这个用途**上的解释有证据吗？ | 用步数代表「健康」 |
| **Measurement invariance 测量不变性** | 同一潜在水平上，跨组测量关系是否相同？ | 同一利他水平，不同语言得分系统性不同 |
| **Comparability 可比性** | 组间分数差能否读成构念差？ | 同词不同义 |

> 一句话：信度是**一致性**，效度是**含义**，不变性是**跨组同义**。三者互不替代。

### 10.2 Random sampling vs Random assignment vs Random split

见 §5.3。答题时先问：**随机化作用于哪个集合？该集合是否等于 claim 的目标？**

### 10.3 Coverage vs Nonresponse vs Self-selection vs Analysis filter

| 概念 | 缺失发生在 | 例 |
| --- | --- | --- |
| **Coverage gap 覆盖缺口** | frame 之外 | 没有手机的人不在话单里 |
| **Unit nonresponse 单位无应答** | 被邀请但无回应 | 邀请 1000 人，300 人做问卷 |
| **Item nonresponse 项目无应答** | 答了但漏项 | 跳过收入题 |
| **Self-selection 自选择** | 自己决定进入 | 自愿报名「想戒手机」的人 |
| **Analysis filter 分析过滤** | 分析阶段删除 | 剔除 <25 条推文的用户 |

### 10.4 Sampling error vs Selection bias

| | 来源 | 增大样本 | 检查 |
| --- | --- | --- | --- |
| **Sampling error 抽样误差** | 随机变异 | 减少 | 标准误、置信区间 |
| **Selection bias 选择偏倚** | 系统性进入差异 | **不减少** | 与 benchmark 比较、追踪缺失组 |

### 10.5 Confounding vs Composition vs Aggregation bias vs Ecological fallacy vs Simpson

| 概念 | 一句话 | 典型问句 |
| --- | --- | --- |
| **Confounding 混杂** | 暴露与结果的其他原因混在一起 | 分配前已有哪些差异？ |
| **Composition effect 构成效应** | 两组子群比例不同 | 统一构成后差异还剩多少？ |
| **Aggregation bias 聚合偏差** | 合并改变了问题所需的对齐 | 这个对照与它该比的组共享情境吗？ |
| **Ecological fallacy 生态谬误** | 用群体关系断言个体关系 | 每个数据点是什么单位？ |
| **Simpson's paradox 辛普森悖论** | 合并与组内**方向相反** | 是反转还是仅幅度变化？ |

### 10.6 Adjustment vs Interaction vs Overlap

| | 回答 | 不能做 |
| --- | --- | --- |
| **Adjustment 调整** | 允许背景差异后，共同对比是多少 | 造缺失组、证明测量含义、控未测原因 |
| **Interaction 交互** | 对比是否随情境变化 | 解决混杂、决定可比性 |
| **Overlap 重叠** | 该对比在数据中是否存在 | 无重叠时生成缺失单位 |

### 10.7 Clustering vs Repeated measures vs Pseudoreplication vs Interference

| 概念 | 性质 | 处理 |
| --- | --- | --- |
| **Clustering 聚类** | 设计事实 | 多层模型、聚类稳健标准误 |
| **Repeated measures 重复测量** | 设计事实 | 配对/重复测量模型 |
| **Pseudoreplication 伪重复** | 分析错误 | 按真实分配单位计自由度 |
| **Interference 干扰** | 设计威胁 | 重新定义暴露、设计溢出检查 |

### 10.8 ICC vs Interrater reliability vs Cronbach's alpha

| 指标 | 衡量 | 常见误读 |
| --- | --- | --- |
| **ICC 组内相关** | 同群相似度（组间方差/总方差） | 当成评分者一致性；当成效度 |
| **Interrater reliability** | 评分者之间一致 | 当成「测对了」 |
| **Cronbach's alpha** | 题项内部一致性 | 当成单维性、当成跨版本有效 |

### 10.9 ITT vs TOT vs Complete-case vs Per-protocol

| 分析集 | 包含谁 | 估计什么 | 主要风险 |
| --- | --- | --- | --- |
| **ITT** | 所有被分配者（有结果者） | 分配效应 | 不依从稀释效应；仍缺结果 |
| **TOT / CACE** | 依从者（用分配作工具） | 依从者效应 | 需要额外假设 |
| **Complete-case** | 有全部测量者 | 完成者效应 | 选择性缺失 |
| **Per-protocol** | 遵守方案者 | 方案效应 | 按处理后行为选人 |

### 10.10 Attrition vs Noncompliance

| | 缺失的是 | 例 |
| --- | --- | --- |
| **Attrition 流失** | 随访**结果** | 没做 T3 问卷 |
| **Noncompliance 不依从** | **接受的干预** | 把 block 关掉 |

> 一个人可以「完全依从但没有结果」，也可以「有结果但没依从」。两个数字不能互相代替。

### 10.11 Internal vs External validity

| | 问题 | 随机分配能否保证 |
| --- | --- | --- |
| **Internal validity 内部效度** | 研究内的因果解释是否成立 | 部分可以（分配），执行仍需检查 |
| **External validity 外部效度** | 能否推广到别的人群/情境/时间 | 不能 |
| **Temporal external validity 时间外部效度** | 换一个时间/系统后关系是否仍在 | 不能；需未来时间检验 |

### 10.12 Demonstrated problem vs Plausible concern vs Reporting gap

见 §1.3。这是 Gap 段最容易被扣分的一处：**证据状态写错，机制写得再好也降档**。

### 10.13 Prediction vs Causation / Association vs Causation

- 预测只需要「在未参与建模的数据上误差更小」，不需要机制。
- 关联只需要「共同变化」，不需要反事实。
- 因果需要「同一单位在替代条件下的结果」；随机分配、自然实验或可辩护的识别假设。
- **Predictive validity 预测效度 ≠ 因果效度**；**association ≠ causation** 这句要能落到具体数字上。

---

## 11. 课程案例库（可直接用于 Records / Gap 的类比）

| # | 研究 | 主张 | 关键记录与数字 | 课程判定的断点 |
| --- | --- | --- | --- | --- |
| 1 | Ginsberg et al. (2009); Lazer et al. (2014) **Google Flu Trends** | 搜索词频可提前 1–2 周估计地区 ILI | 5,000 万词筛至 **45** 词；CDC **1,152** 个基准点；初证相关 **0.97**；2012–13 为 CDC 的 **>2 倍**；**108 周中 100 周**偏高 | 捕获 + 漂移：**algorithmic confounding 算法混淆**、非平稳、过拟合 |
| 2 | Blumenstock et al. (2015) **Rwanda 贫困地图** | 手机使用特征可预测订户财富并绘贫 | **856** 名受访者（made）+ **约 150 万**订户话单（found）；**2,148** 个 cell；与 **30** 个地区估计比较 | 选择：ownership / provider / activity / response / linkage 五道门；地区一致 ≠ 微地区有效 |
| 3 | Obermeyer et al. (2019) **医疗风险分数** | 预测未来成本可代表健康需求 | 同一风险分数下黑人患者更病重；黑人占比 **17.7% → 46.5%**（回顾性分配模拟） | **Proxy 代理**：cost = need + access + trust + treatment + prices |
| 4 | Kramer et al. (2014) **Facebook 情绪传染** | 减少效价内容会改变用户情绪 | **689,003** 名英语界面用户；2012-01-11–18；省略概率 **10–90%**；词占比变化 −.10/+.04、−.07/+.06；发帖量为对照的 **96.7%/99.7%**；约 **620,589** 名发帖者进入分析（≈9.9% 被排除） | 构念（词 ≠ 情绪）+ 治理（无研究专门同意） |
| 5 | Golder & Macy (2011) **Twitter 情绪节律** | 情绪表达有昼夜与季节节律 | 约 **5.09 亿**条、**240 万**用户；每用户 ≤**400** 条；<**25** 条剔除；早峰工作日 **07:55**、周末 **09:48**，P<.001 | 表达 ≠ 体验；非发帖时刻无观测 |
| 6 | Gebru et al. (2017) **街景与社区** | 车辆模式可估计地区人口构成 | **5,000 万**图像、**200** 城；训练 **35** 城 / 测试 **165** 城；收入相关 **r = .82**；2,657 类车辆精确率 **33.27%** | 单位/时间：地区相关 ≠ 个人；回顾拟合 ≠ 未来预测 |
| 7 | Decety et al. (2015)，2019 **撤稿**；Shariff et al. (2016) | 宗教性与儿童利他负相关 | 六国 5–12 岁；10 张贴纸分享；国家代码被当连续变量；调整后 −0.50 → **−0.08**（p=.70） | 测量层级 + 分析实施；**类别标签不是数量** |
| 8 | Reinhart & Rogoff (2010)；Herndon et al. (2013) | 债务/GDP >90% 后增长更低 | **44** 国；20 个发达经济体 1946–2009；原 **−0.1%**；更正 **+0.3pp**；合并改动后 **2.2%** | **Range error** + 国家权重 vs 国家—年权重；描述性关联 ≠ 政策 |
| 9 | Jung et al. (2014) **女性飓风** | 更女性化名字导致更多死亡 | **94** 个登陆风暴（剔除 Katrina/Audrey 后 **92**）；**9** 名评分者（r=.797–.982）；p **.073 → .004**；加 pressure-by-damage 后不稳健 | 混合证据：意图 ≠ 行动 ≠ 死亡；单位分离 |
| 10 | Bollen et al. (2011) **Twitter 与股市** | 情绪可预测道指方向 | **985 万**推文、约 270 万用户；检验 **15 个交易日**；**86.7%**（=13/15）；同文另写 **87.6%**；基线 **73.3%** | 分母：数百万推文 ≠ 数百万次独立预测 |
| 11 | Leighton & McKinlay (1930) **校奶研究** | 额外牛奶促进生长 | **67** 所学校、约 **20,000** 名儿童；四个月身高体重 | 对照错配：合并对照 → −0.1 / +0.3；本地对照 → 每校 +0.1；聚类 |
| 12 | Wang et al. (2023) **幼儿园体能课程** | 综合课程优于单一课程 | **5** 所幼儿园 / **5** 个条件；**309** 招募 → **253** 分析；16 周；基线三项已显著不平衡 | 一园一方案 → 方案与园所混杂 + 伪重复；调整不能造重复 |
| 13 | Salganik et al. (2006) **MusicLab** | 社会信息影响流行度 | **14,341** 人、**48** 首陌生歌、**8** 个 world | 层级：个体选择 ≠ 市场结果；同质性 vs 影响 vs 干扰 |
| 14 | Castelo et al. (2025) **智能手机** | 阻断移动网络改善心理健康、幸福感与持续注意 | **467** 人；依从 **119**（25.5%）；三次问卷 **313**；dz：SWB **.45**、MH **.56**、注意 **.23** | 比较口径（0.56 vs 0.32）、测量改编、流失/依从、期望效应 |

> 记忆锚：**GFT 漂移、卢旺达选择、医疗代理、Facebook 构念、Twitter 表达、街景单位、Decety 编码、R&R 加权、Jung 混合、Bollen 分母、校奶对照、Wang 重复、MusicLab 层级、Castelo 执行**。

---

<!-- PART3 -->
