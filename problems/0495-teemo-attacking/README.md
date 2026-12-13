# 495. Teemo Attacking

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：每次攻击先加满 `duration`；若与上一次间隔小于 `duration`，重叠部分只计间隔长度。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- `[1,4]`、2 → 4；`[1,2]`、2 → 3；`[1..5]`、5 → 9；1..10 每 1 秒一次、1 → 10。