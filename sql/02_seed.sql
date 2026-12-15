-- 健身计划与训练记录系统：基础字典与动作库种子数据
-- 依赖 01_schema.sql

USE fitness_db;
SET NAMES utf8mb4;

-- ---------- 肌肉部位 ----------
INSERT INTO muscle_group (code, name, body_region, sort_no) VALUES
('CHEST',           '胸部',       'UPPER', 10),
('UPPER_BACK',      '上背',       'UPPER', 20),
('LOWER_BACK',      '下背',       'LOWER', 30),
('SHOULDERS',       '肩部',       'UPPER', 40),
('BICEPS',          '肱二头肌',   'UPPER', 50),
('TRICEPS',         '肱三头肌',   'UPPER', 60),
('FOREARMS',        '前臂',       'UPPER', 70),
('RECTUS_ABDOMINIS','腹直肌',     'CORE',  80),
('OBLIQUES',        '腹斜肌',     'CORE',  90),
('GLUTES',          '臀部',       'LOWER', 100),
('QUADS',           '股四头肌',   'LOWER', 110),
('HAMSTRINGS',      '腘绳肌',     'LOWER', 120),
('ADDUCTORS',       '内收肌',     'LOWER', 130),
('HIP_FLEXORS',     '髋屈肌',     'LOWER', 140),
('CALVES',          '小腿',       'LOWER', 150),
('TIBIALIS',        '胫骨前肌',   'LOWER', 160),
('TRAPS',           '斜方肌',     'UPPER', 170),
('SERRATUS',        '前锯肌',     'UPPER', 180)
ON DUPLICATE KEY UPDATE name = VALUES(name), body_region = VALUES(body_region), sort_no = VALUES(sort_no);

-- ---------- 器械 ----------
INSERT INTO equipment (code, name) VALUES
('BARBELL',   '杠铃'),
('DUMBBELL',  '哑铃'),
('MACHINE',   '固定器械'),
('CABLE',     '绳索'),
('BODYWEIGHT','自重'),
('KETTLEBELL','壶铃'),
('BAND',      '弹力带'),
('SMITH',     '史密斯机'),
('EZ_BAR',    '曲杠'),
('OTHER',     '其他')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- ---------- 动作库 ----------
CREATE TEMPORARY TABLE tmp_exercise_seed (
  name         VARCHAR(100) NOT NULL,
  body_part    VARCHAR(30)  NOT NULL,
  equipment    VARCHAR(30)  NULL,
  category     VARCHAR(20)  NOT NULL,
  mode         VARCHAR(10)  NOT NULL,
  description  TEXT         NULL,
  instructions JSON         NULL
);

INSERT INTO tmp_exercise_seed VALUES
('杠铃卧推', 'CHEST', 'BARBELL', 'STRENGTH', 'REPS', '胸部基础复合动作，主要发展胸大肌、肱三头肌和三角肌前束。', JSON_ARRAY('仰卧在卧推凳上，双脚踩稳地面，肩胛骨后缩下沉。', '双手略宽于肩握杠，杠铃下放至胸部中下沿。', '保持手腕中立，向上推起至手臂接近伸直。')),
('上斜哑铃卧推', 'CHEST', 'DUMBBELL', 'STRENGTH', 'REPS', '上斜角度更强调胸大肌上束。', JSON_ARRAY('调整凳面至30—45度，双脚踩稳。', '哑铃下放至胸部两侧，肘部约45度。', '向上推起并在顶端保持控制。')),
('哑铃飞鸟', 'CHEST', 'DUMBBELL', 'STRENGTH', 'REPS', '孤立胸大肌，强调拉伸与收缩。', JSON_ARRAY('仰卧持哑铃，手臂微屈。', '以肩关节为轴向外下放，感受胸部拉伸。', '沿弧线合拢哑铃，不要互相碰撞。')),
('引体向上', 'BACK', 'BODYWEIGHT', 'STRENGTH', 'REPS', '垂直拉动作，主要发展背阔肌和肱二头肌。', JSON_ARRAY('正握单杠，握距略宽于肩。', '肩胛骨下沉，拉起身体至下巴过杠。', '控制下放至手臂伸直。')),
('杠铃划船', 'BACK', 'BARBELL', 'STRENGTH', 'REPS', '水平拉复合动作，发展上背厚度。', JSON_ARRAY('屈髋俯身，背部保持中立。', '杠铃拉向下腹部，肘部贴近身体。', '控制下放，不要借助惯性。')),
('高位下拉', 'BACK', 'CABLE', 'STRENGTH', 'REPS', '适合作为引体向上的替代或辅助动作。', JSON_ARRAY('坐稳并固定大腿，正握横杆。', '肩胛骨下沉，将横杆拉至上胸。', '缓慢还原至手臂伸直。')),
('坐姿划船', 'BACK', 'CABLE', 'STRENGTH', 'REPS', '发展背部中部厚度。', JSON_ARRAY('坐直，双脚踩稳踏板。', '拉动手柄至腹部，肩胛骨向后收拢。', '控制还原，保持躯干稳定。')),
('杠铃深蹲', 'LEGS', 'BARBELL', 'STRENGTH', 'REPS', '下肢基础复合动作，主要发展股四头肌和臀部。', JSON_ARRAY('杠铃置于上背，双脚与肩同宽。', '屈髋屈膝下蹲，膝盖与脚尖方向一致。', '蹲至大腿接近平行，向上站起。')),
('腿举', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '固定器械下肢动作，便于控制负荷。', JSON_ARRAY('背部贴紧靠垫，双脚与肩同宽。', '解锁后屈膝下放至舒适深度。', '蹬起至膝盖接近伸直，不要锁死。')),
('罗马尼亚硬拉', 'LEGS', 'BARBELL', 'STRENGTH', 'REPS', '髋主导动作，重点发展腘绳肌和臀部。', JSON_ARRAY('双手握杠，膝盖微屈。', '屈髋下放，杠铃贴近腿部。', '感受大腿后侧拉伸后伸髋站起。')),
('保加利亚分腿蹲', 'LEGS', 'DUMBBELL', 'STRENGTH', 'REPS', '单侧下肢动作，兼顾力量与稳定性。', JSON_ARRAY('后脚放在凳上，前脚站稳。', '垂直下蹲至前腿大腿接近平行。', '前脚发力站起，保持骨盆稳定。')),
('哑铃肩推', 'SHOULDERS', 'DUMBBELL', 'STRENGTH', 'REPS', '主要发展三角肌前束和中束。', JSON_ARRAY('坐姿或站姿持哑铃于肩侧。', '向上推起至手臂接近伸直。', '控制下放至肘部略低于肩。')),
('哑铃侧平举', 'SHOULDERS', 'DUMBBELL', 'STRENGTH', 'REPS', '孤立三角肌中束。', JSON_ARRAY('双手持哑铃自然下垂。', '肘部微屈，向两侧抬起至肩高。', '控制下放，避免耸肩。')),
('杠铃弯举', 'ARMS', 'EZ_BAR', 'STRENGTH', 'REPS', '发展肱二头肌。', JSON_ARRAY('双手握曲杠，肘部贴近身体。', '屈肘将杠铃举起。', '控制下放至手臂接近伸直。')),
('绳索下压', 'ARMS', 'CABLE', 'STRENGTH', 'REPS', '孤立肱三头肌。', JSON_ARRAY('面对绳索站立，肘部固定。', '向下压至手臂伸直。', '控制还原，保持上臂不动。')),
('平板支撑', 'CORE', 'BODYWEIGHT', 'STRENGTH', 'TIME', '等长核心动作，训练躯干稳定性。', JSON_ARRAY('前臂撑地，肘部位于肩下。', '身体从头到脚保持一条直线。', '收紧腹部和臀部，保持自然呼吸。')),
('卷腹', 'CORE', 'BODYWEIGHT', 'STRENGTH', 'REPS', '发展腹直肌。', JSON_ARRAY('仰卧屈膝，双脚踩地。', '收紧腹部抬起肩胛骨。', '缓慢下放，避免用手拉头。')),
('臀桥', 'GLUTES', 'BARBELL', 'STRENGTH', 'REPS', '髋伸动作，重点发展臀部。', JSON_ARRAY('仰卧，杠铃置于髋部。', '脚跟发力将髋部抬起。', '顶端收紧臀部后控制下放。')),
('跑步机慢跑', 'CARDIO', 'MACHINE', 'CARDIO', 'CARDIO', '低强度有氧，用于心肺训练和热身。', JSON_ARRAY('从低速开始，逐渐提高到目标心率区间。', '保持自然步幅和呼吸。', '结束前逐步降速。')),
('划船机', 'CARDIO', 'MACHINE', 'CARDIO', 'CARDIO', '全身有氧动作，兼顾心肺与背部耐力。', JSON_ARRAY('顺序为蹬腿、后仰、拉手。', '还原时顺序相反。', '保持节奏稳定。'));

INSERT INTO exercise (name, body_part, equipment_id, category, mode, description, instructions, is_custom, status)
SELECT s.name, s.body_part, e.id, s.category, s.mode, s.description, s.instructions, 0, 'ACTIVE'
FROM tmp_exercise_seed s
LEFT JOIN equipment e ON e.code = s.equipment
WHERE NOT EXISTS (SELECT 1 FROM exercise x WHERE x.name = s.name);

DROP TEMPORARY TABLE tmp_exercise_seed;

-- ---------- 动作与肌肉权重 ----------
CREATE TEMPORARY TABLE tmp_exercise_muscle (
  exercise_name VARCHAR(100) NOT NULL,
  muscle_code   VARCHAR(30)  NOT NULL,
  role          VARCHAR(10)  NOT NULL,
  weight        DECIMAL(3,2) NOT NULL
);

INSERT INTO tmp_exercise_muscle VALUES
('杠铃卧推', 'CHEST', 'PRIMARY', 1.00),
('杠铃卧推', 'TRICEPS', 'SECONDARY', 0.40),
('杠铃卧推', 'SHOULDERS', 'SECONDARY', 0.40),
('上斜哑铃卧推', 'CHEST', 'PRIMARY', 1.00),
('上斜哑铃卧推', 'SHOULDERS', 'SECONDARY', 0.40),
('上斜哑铃卧推', 'TRICEPS', 'SECONDARY', 0.40),
('哑铃飞鸟', 'CHEST', 'PRIMARY', 1.00),
('哑铃飞鸟', 'SHOULDERS', 'SECONDARY', 0.40),
('引体向上', 'UPPER_BACK', 'PRIMARY', 1.00),
('引体向上', 'BICEPS', 'SECONDARY', 0.40),
('杠铃划船', 'UPPER_BACK', 'PRIMARY', 1.00),
('杠铃划船', 'LOWER_BACK', 'SECONDARY', 0.40),
('杠铃划船', 'BICEPS', 'SECONDARY', 0.40),
('高位下拉', 'UPPER_BACK', 'PRIMARY', 1.00),
('高位下拉', 'BICEPS', 'SECONDARY', 0.40),
('坐姿划船', 'UPPER_BACK', 'PRIMARY', 1.00),
('坐姿划船', 'BICEPS', 'SECONDARY', 0.40),
('杠铃深蹲', 'QUADS', 'PRIMARY', 1.00),
('杠铃深蹲', 'GLUTES', 'SECONDARY', 0.40),
('杠铃深蹲', 'HAMSTRINGS', 'SECONDARY', 0.40),
('腿举', 'QUADS', 'PRIMARY', 1.00),
('腿举', 'GLUTES', 'SECONDARY', 0.40),
('罗马尼亚硬拉', 'HAMSTRINGS', 'PRIMARY', 1.00),
('罗马尼亚硬拉', 'GLUTES', 'SECONDARY', 0.40),
('罗马尼亚硬拉', 'LOWER_BACK', 'SECONDARY', 0.40),
('保加利亚分腿蹲', 'QUADS', 'PRIMARY', 1.00),
('保加利亚分腿蹲', 'GLUTES', 'SECONDARY', 0.40),
('哑铃肩推', 'SHOULDERS', 'PRIMARY', 1.00),
('哑铃肩推', 'TRICEPS', 'SECONDARY', 0.40),
('哑铃侧平举', 'SHOULDERS', 'PRIMARY', 1.00),
('杠铃弯举', 'BICEPS', 'PRIMARY', 1.00),
('杠铃弯举', 'FOREARMS', 'SECONDARY', 0.40),
('绳索下压', 'TRICEPS', 'PRIMARY', 1.00),
('平板支撑', 'RECTUS_ABDOMINIS', 'PRIMARY', 1.00),
('平板支撑', 'OBLIQUES', 'SECONDARY', 0.40),
('卷腹', 'RECTUS_ABDOMINIS', 'PRIMARY', 1.00),
('臀桥', 'GLUTES', 'PRIMARY', 1.00),
('臀桥', 'HAMSTRINGS', 'SECONDARY', 0.40);

INSERT INTO exercise_muscle (exercise_id, muscle_group_id, role, weight)
SELECT e.id, m.id, t.role, t.weight
FROM tmp_exercise_muscle t
JOIN exercise e ON e.name = t.exercise_name
JOIN muscle_group m ON m.code = t.muscle_code
ON DUPLICATE KEY UPDATE role = VALUES(role), weight = VALUES(weight);

DROP TEMPORARY TABLE tmp_exercise_muscle;

-- ---------- 通用器械动作扩展 ----------
-- 不区分品牌，只保留常见器械轨迹与动作模式。
CREATE TEMPORARY TABLE tmp_machine_exercise_seed (
  name         VARCHAR(100) NOT NULL,
  body_part    VARCHAR(30)  NOT NULL,
  equipment    VARCHAR(30)  NULL,
  category     VARCHAR(20)  NOT NULL,
  mode         VARCHAR(10)  NOT NULL,
  description  TEXT         NULL,
  instructions JSON         NULL
);

INSERT INTO tmp_machine_exercise_seed VALUES
('平板器械推胸', 'CHEST', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的水平推胸动作，适合稳定输出胸大肌力量。', JSON_ARRAY('调整座椅使握把与胸部中段齐平。', '保持肩胛后缩，推起后控制还原。')),
('上斜器械推胸', 'CHEST', 'MACHINE', 'STRENGTH', 'REPS', '沿上斜轨迹推起，重点刺激胸大肌上束。', JSON_ARRAY('调整座椅，使握把略高于肩部。', '肩胛稳定，向上推起并缓慢还原。')),
('下斜器械推胸', 'CHEST', 'MACHINE', 'STRENGTH', 'REPS', '下斜轨迹推胸，强调胸大肌下束。', JSON_ARRAY('固定双脚和肩背。', '向下前方推起握把，保持肘部受控。')),
('蝴蝶机夹胸', 'CHEST', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的胸部孤立动作，强调胸肌收缩。', JSON_ARRAY('调整座椅使手柄与胸线齐平。', '双臂沿弧线合拢，短暂停顿后还原。')),
('绳索夹胸', 'CHEST', 'CABLE', 'STRENGTH', 'REPS', '利用绳索提供持续张力的胸部孤立动作。', JSON_ARRAY('站在龙门架中央，双手握住高位或中位把手。', '双臂沿弧线合拢，控制回放。')),
('上斜绳索夹胸', 'CHEST', 'CABLE', 'STRENGTH', 'REPS', '绳索由下向上合拢，侧重胸大肌上束。', JSON_ARRAY('采用低位滑轮，身体略前倾。', '双臂向上合拢，保持肩部稳定。')),
('史密斯平板卧推', 'CHEST', 'SMITH', 'STRENGTH', 'REPS', '史密斯机固定轨迹的平板卧推，适合稳定增加负荷。', JSON_ARRAY('调整凳位，使杠铃落在胸部中下沿。', '推起杠铃，保持手腕中立和肩胛稳定。')),
('史密斯上斜卧推', 'CHEST', 'SMITH', 'STRENGTH', 'REPS', '固定轨迹的上斜推胸，侧重胸大肌上束。', JSON_ARRAY('调整上斜凳和杠铃位置。', '沿固定轨迹推起，控制下放。')),
('器械划船', 'BACK', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的水平拉动作，发展上背厚度。', JSON_ARRAY('胸部贴紧靠垫，握住把手。', '肘部向后拉，肩胛收拢后缓慢还原。')),
('胸支撑器械划船', 'BACK', 'MACHINE', 'STRENGTH', 'REPS', '胸部有支撑，减少下背代偿的划船动作。', JSON_ARRAY('胸部贴垫，双脚踩稳。', '拉动手柄至躯干两侧，控制还原。')),
('T杠划船', 'BACK', 'MACHINE', 'STRENGTH', 'REPS', '使用T杠进行的水平拉动作，强调背部厚度。', JSON_ARRAY('站稳并保持背部中立。', '将T杠拉向下腹部，控制下放。')),
('器械高位下拉', 'BACK', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的垂直拉动作，适合建立背阔肌发力感。', JSON_ARRAY('固定大腿，握住上方把手。', '肩胛下沉，将把手拉向上胸。')),
('辅助引体向上', 'BACK', 'MACHINE', 'STRENGTH', 'REPS', '使用辅助重量完成引体向上，适合初学者或高次数训练。', JSON_ARRAY('选择辅助重量并踩稳踏板。', '肩胛下沉，拉起身体后控制下放。')),
('器械直臂下压', 'BACK', 'CABLE', 'STRENGTH', 'REPS', '保持手臂接近伸直，用背阔肌完成下压。', JSON_ARRAY('面对高位滑轮，双手握杆。', '肩部固定，将杆压向大腿，控制还原。')),
('史密斯划船', 'BACK', 'SMITH', 'STRENGTH', 'REPS', '史密斯机固定路径的俯身划船。', JSON_ARRAY('屈髋俯身，杠铃位于膝盖下方。', '拉向下腹部，保持背部中立。')),
('单臂器械划船', 'BACK', 'MACHINE', 'STRENGTH', 'REPS', '单侧水平拉动作，改善左右侧力量差异。', JSON_ARRAY('单侧胸部贴垫，握住把手。', '向后拉至躯干侧方，控制还原。')),
('器械肩推', 'SHOULDERS', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的垂直推举，重点刺激三角肌。', JSON_ARRAY('调整座椅，使握把与肩同高。', '向上推起，控制下放。')),
('史密斯肩推', 'SHOULDERS', 'SMITH', 'STRENGTH', 'REPS', '史密斯机固定路径的站姿或坐姿肩推。', JSON_ARRAY('调整凳位和杠铃高度。', '沿固定轨迹推起，保持核心稳定。')),
('反向蝴蝶机', 'SHOULDERS', 'MACHINE', 'STRENGTH', 'REPS', '反向飞鸟轨迹，重点刺激三角肌后束。', JSON_ARRAY('面向靠垫坐下，双手握住把手。', '向两侧打开手臂，控制回位。')),
('绳索侧平举', 'SHOULDERS', 'CABLE', 'STRENGTH', 'REPS', '绳索提供持续张力，孤立三角肌中束。', JSON_ARRAY('站在低位滑轮侧方，握住把手。', '肘部微屈，向侧上方抬起。')),
('器械侧平举', 'SHOULDERS', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的侧平举，适合稳定训练中束。', JSON_ARRAY('调整座椅和手臂垫。', '向外抬起手臂至肩高，控制下放。')),
('绳索面拉', 'SHOULDERS', 'CABLE', 'STRENGTH', 'REPS', '面向绳索拉向面部，训练后肩和上背。', JSON_ARRAY('使用绳索把手，双手对握。', '拉向眉毛高度，肘部向两侧打开。')),
('器械弯举', 'ARMS', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的肱二头肌弯举。', JSON_ARRAY('调整座椅和手臂垫。', '屈肘拉起把手，控制下放。')),
('牧师凳器械弯举', 'ARMS', 'MACHINE', 'STRENGTH', 'REPS', '上臂有支撑的弯举，减少借力。', JSON_ARRAY('上臂贴紧牧师凳垫面。', '屈肘举起把手，缓慢还原。')),
('绳索弯举', 'ARMS', 'CABLE', 'STRENGTH', 'REPS', '绳索提供持续张力的肱二头肌动作。', JSON_ARRAY('双手握住低位绳索把手。', '屈肘举起，保持上臂稳定。')),
('器械臂屈伸', 'ARMS', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的肱三头肌伸展动作。', JSON_ARRAY('调整座椅和握把位置。', '伸肘下压或前推，控制回位。')),
('绳索过顶臂屈伸', 'ARMS', 'CABLE', 'STRENGTH', 'REPS', '上臂位于头上方，重点拉伸肱三头肌长头。', JSON_ARRAY('背对滑轮，双手握住绳索。', '伸肘向前上方，保持上臂固定。')),
('双杠臂屈伸', 'ARMS', 'BODYWEIGHT', 'STRENGTH', 'REPS', '自重推动作，训练肱三头肌和胸部。', JSON_ARRAY('双手撑住双杠，身体略微前倾。', '屈肘下放后撑起，保持肩部稳定。')),
('哈克深蹲', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的下肢蹲起动作，强调股四头肌。', JSON_ARRAY('肩背贴紧靠垫，双脚踩稳踏板。', '屈膝下蹲后蹬起，保持膝盖方向。')),
('史密斯深蹲', 'LEGS', 'SMITH', 'STRENGTH', 'REPS', '史密斯机固定路径的深蹲，适合稳定增加下肢负荷。', JSON_ARRAY('杠铃置于上背，双脚站距稳定。', '下蹲至可控深度后站起。')),
('腿屈伸', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '孤立股四头肌的固定器械动作。', JSON_ARRAY('调整靠背和滚垫位置。', '伸膝抬起滚垫，控制下放。')),
('坐姿腿弯举', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '坐姿孤立腘绳肌的固定器械动作。', JSON_ARRAY('调整座椅和腿部固定垫。', '屈膝拉下滚垫，控制还原。')),
('俯卧腿弯举', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '俯卧孤立腘绳肌，减少髋部代偿。', JSON_ARRAY('俯卧并固定大腿。', '屈膝抬起滚垫，缓慢下放。')),
('站姿提踵', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '站姿提踵，重点训练腓肠肌。', JSON_ARRAY('前脚掌踩稳踏板，脚跟悬空。', '向上提起脚跟，控制下放。')),
('坐姿提踵', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '坐姿提踵，屈膝状态下训练小腿。', JSON_ARRAY('坐稳并将前脚掌放在踏板上。', '抬起脚跟后缓慢还原。')),
('髋内收机', 'LEGS', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的髋内收动作，训练大腿内侧。', JSON_ARRAY('坐稳并固定双腿。', '双腿向内夹拢，控制打开。')),
('髋外展机', 'GLUTES', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的髋外展动作，训练臀中肌。', JSON_ARRAY('坐稳，双腿置于外侧垫。', '双腿向外打开，控制回位。')),
('器械臀推', 'GLUTES', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的髋伸动作，重点刺激臀部。', JSON_ARRAY('肩背贴靠垫，髋部置于负重垫下。', '伸髋抬起负重，顶端收紧臀部。')),
('绳索后踢腿', 'GLUTES', 'CABLE', 'STRENGTH', 'REPS', '绳索提供阻力，单侧训练臀部。', JSON_ARRAY('脚踝连接低位滑轮，身体略前倾。', '向后伸髋踢腿，控制还原。')),
('器械后踢腿', 'GLUTES', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的单侧髋伸动作。', JSON_ARRAY('调整身体位置并固定支撑腿。', '向后蹬腿，保持骨盆稳定。')),
('绳索卷腹', 'CORE', 'CABLE', 'STRENGTH', 'REPS', '跪姿绳索卷腹，增加腹直肌负重。', JSON_ARRAY('跪在高位滑轮前，绳索置于头部两侧。', '收紧腹部向下卷曲，控制还原。')),
('器械卷腹', 'CORE', 'MACHINE', 'STRENGTH', 'REPS', '固定轨迹的腹部卷曲动作。', JSON_ARRAY('调整座椅和胸部垫。', '收紧腹部完成卷曲，缓慢回位。')),
('绳索伐木', 'CORE', 'CABLE', 'STRENGTH', 'REPS', '斜向绳索拉动，训练腹斜肌和旋转稳定。', JSON_ARRAY('侧对滑轮，双手握住把手。', '沿斜线拉过身体，控制回位。')),
('椭圆机', 'CARDIO', 'MACHINE', 'CARDIO', 'CARDIO', '低冲击有氧器械，适合心肺训练和热身。', JSON_ARRAY('双脚踩稳踏板，握住把手。', '保持稳定节奏，逐步调整阻力。')),
('动感单车', 'CARDIO', 'MACHINE', 'CARDIO', 'CARDIO', '固定式自行车有氧训练。', JSON_ARRAY('调整座椅和把手高度。', '保持稳定踏频，根据需要调整阻力。')),
('登山机', 'CARDIO', 'MACHINE', 'CARDIO', 'CARDIO', '模拟持续登阶的有氧器械。', JSON_ARRAY('双脚踩稳踏板，保持身体直立。', '维持稳定步频，逐步调整强度。'));

INSERT INTO exercise (name, body_part, equipment_id, category, mode, description, instructions, is_custom, status)
SELECT s.name, s.body_part, e.id, s.category, s.mode, s.description, s.instructions, 0, 'ACTIVE'
FROM tmp_machine_exercise_seed s
LEFT JOIN equipment e ON e.code = s.equipment
WHERE NOT EXISTS (SELECT 1 FROM exercise x WHERE x.name = s.name);

DROP TEMPORARY TABLE tmp_machine_exercise_seed;

CREATE TEMPORARY TABLE tmp_machine_muscle (
  exercise_name VARCHAR(100) NOT NULL,
  muscle_code   VARCHAR(30)  NOT NULL,
  role          VARCHAR(10)  NOT NULL,
  weight        DECIMAL(3,2) NOT NULL
);

INSERT INTO tmp_machine_muscle VALUES
('平板器械推胸', 'CHEST', 'PRIMARY', 1.00), ('平板器械推胸', 'TRICEPS', 'SECONDARY', 0.40), ('平板器械推胸', 'SHOULDERS', 'SECONDARY', 0.40),
('上斜器械推胸', 'CHEST', 'PRIMARY', 1.00), ('上斜器械推胸', 'SHOULDERS', 'SECONDARY', 0.40), ('上斜器械推胸', 'TRICEPS', 'SECONDARY', 0.40),
('下斜器械推胸', 'CHEST', 'PRIMARY', 1.00), ('下斜器械推胸', 'TRICEPS', 'SECONDARY', 0.40),
('蝴蝶机夹胸', 'CHEST', 'PRIMARY', 1.00), ('蝴蝶机夹胸', 'SHOULDERS', 'SECONDARY', 0.40),
('绳索夹胸', 'CHEST', 'PRIMARY', 1.00), ('绳索夹胸', 'SHOULDERS', 'SECONDARY', 0.40),
('上斜绳索夹胸', 'CHEST', 'PRIMARY', 1.00), ('上斜绳索夹胸', 'SHOULDERS', 'SECONDARY', 0.40),
('史密斯平板卧推', 'CHEST', 'PRIMARY', 1.00), ('史密斯平板卧推', 'TRICEPS', 'SECONDARY', 0.40), ('史密斯平板卧推', 'SHOULDERS', 'SECONDARY', 0.40),
('史密斯上斜卧推', 'CHEST', 'PRIMARY', 1.00), ('史密斯上斜卧推', 'SHOULDERS', 'SECONDARY', 0.40), ('史密斯上斜卧推', 'TRICEPS', 'SECONDARY', 0.40),
('器械划船', 'UPPER_BACK', 'PRIMARY', 1.00), ('器械划船', 'BICEPS', 'SECONDARY', 0.40), ('器械划船', 'LOWER_BACK', 'SECONDARY', 0.40),
('胸支撑器械划船', 'UPPER_BACK', 'PRIMARY', 1.00), ('胸支撑器械划船', 'BICEPS', 'SECONDARY', 0.40), ('胸支撑器械划船', 'LOWER_BACK', 'SECONDARY', 0.20),
('T杠划船', 'UPPER_BACK', 'PRIMARY', 1.00), ('T杠划船', 'LOWER_BACK', 'SECONDARY', 0.40), ('T杠划船', 'BICEPS', 'SECONDARY', 0.40),
('器械高位下拉', 'UPPER_BACK', 'PRIMARY', 1.00), ('器械高位下拉', 'BICEPS', 'SECONDARY', 0.40),
('辅助引体向上', 'UPPER_BACK', 'PRIMARY', 1.00), ('辅助引体向上', 'BICEPS', 'SECONDARY', 0.40),
('器械直臂下压', 'UPPER_BACK', 'PRIMARY', 1.00), ('器械直臂下压', 'TRICEPS', 'SECONDARY', 0.40),
('史密斯划船', 'UPPER_BACK', 'PRIMARY', 1.00), ('史密斯划船', 'LOWER_BACK', 'SECONDARY', 0.40), ('史密斯划船', 'BICEPS', 'SECONDARY', 0.40),
('单臂器械划船', 'UPPER_BACK', 'PRIMARY', 1.00), ('单臂器械划船', 'BICEPS', 'SECONDARY', 0.40),
('器械肩推', 'SHOULDERS', 'PRIMARY', 1.00), ('器械肩推', 'TRICEPS', 'SECONDARY', 0.40),
('史密斯肩推', 'SHOULDERS', 'PRIMARY', 1.00), ('史密斯肩推', 'TRICEPS', 'SECONDARY', 0.40),
('反向蝴蝶机', 'SHOULDERS', 'PRIMARY', 1.00), ('反向蝴蝶机', 'UPPER_BACK', 'SECONDARY', 0.40),
('绳索侧平举', 'SHOULDERS', 'PRIMARY', 1.00),
('器械侧平举', 'SHOULDERS', 'PRIMARY', 1.00),
('绳索面拉', 'SHOULDERS', 'PRIMARY', 1.00), ('绳索面拉', 'UPPER_BACK', 'SECONDARY', 0.40), ('绳索面拉', 'TRAPS', 'SECONDARY', 0.40),
('器械弯举', 'BICEPS', 'PRIMARY', 1.00), ('器械弯举', 'FOREARMS', 'SECONDARY', 0.40),
('牧师凳器械弯举', 'BICEPS', 'PRIMARY', 1.00),
('绳索弯举', 'BICEPS', 'PRIMARY', 1.00), ('绳索弯举', 'FOREARMS', 'SECONDARY', 0.40),
('器械臂屈伸', 'TRICEPS', 'PRIMARY', 1.00),
('绳索过顶臂屈伸', 'TRICEPS', 'PRIMARY', 1.00),
('双杠臂屈伸', 'TRICEPS', 'PRIMARY', 1.00), ('双杠臂屈伸', 'CHEST', 'SECONDARY', 0.40), ('双杠臂屈伸', 'SHOULDERS', 'SECONDARY', 0.40),
('哈克深蹲', 'QUADS', 'PRIMARY', 1.00), ('哈克深蹲', 'GLUTES', 'SECONDARY', 0.40), ('哈克深蹲', 'HAMSTRINGS', 'SECONDARY', 0.20),
('史密斯深蹲', 'QUADS', 'PRIMARY', 1.00), ('史密斯深蹲', 'GLUTES', 'SECONDARY', 0.40), ('史密斯深蹲', 'HAMSTRINGS', 'SECONDARY', 0.40),
('腿屈伸', 'QUADS', 'PRIMARY', 1.00),
('坐姿腿弯举', 'HAMSTRINGS', 'PRIMARY', 1.00),
('俯卧腿弯举', 'HAMSTRINGS', 'PRIMARY', 1.00),
('站姿提踵', 'CALVES', 'PRIMARY', 1.00),
('坐姿提踵', 'CALVES', 'PRIMARY', 1.00),
('髋内收机', 'ADDUCTORS', 'PRIMARY', 1.00),
('髋外展机', 'GLUTES', 'PRIMARY', 1.00),
('器械臀推', 'GLUTES', 'PRIMARY', 1.00), ('器械臀推', 'HAMSTRINGS', 'SECONDARY', 0.40),
('绳索后踢腿', 'GLUTES', 'PRIMARY', 1.00), ('绳索后踢腿', 'HAMSTRINGS', 'SECONDARY', 0.40),
('器械后踢腿', 'GLUTES', 'PRIMARY', 1.00),
('绳索卷腹', 'RECTUS_ABDOMINIS', 'PRIMARY', 1.00),
('器械卷腹', 'RECTUS_ABDOMINIS', 'PRIMARY', 1.00),
('绳索伐木', 'OBLIQUES', 'PRIMARY', 1.00), ('绳索伐木', 'RECTUS_ABDOMINIS', 'SECONDARY', 0.40);

INSERT INTO exercise_muscle (exercise_id, muscle_group_id, role, weight)
SELECT e.id, m.id, t.role, t.weight
FROM tmp_machine_muscle t
JOIN exercise e ON e.name = t.exercise_name
JOIN muscle_group m ON m.code = t.muscle_code
ON DUPLICATE KEY UPDATE role = VALUES(role), weight = VALUES(weight);

DROP TEMPORARY TABLE tmp_machine_muscle;
