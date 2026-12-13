# 477. Total Hamming Distance

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：按位独立统计，第 b 位有 c 个 1、n-c 个 0，则该位对不同数对贡献 `c * (n - c)`，累加 0..30 位。
- 复杂度：时间 O(31n)，空间 O(1)。

## 测试

- `[4,14,2]` → 6；`[4,14,4]` → 4；单元素与全 0 → 0。