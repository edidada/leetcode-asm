# 453. Minimum Moves to Equal Array Elements

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：整体加 n−1 个数等价于把剩下的那一个数减 1，因此所有数最终都会降到最小值，答案为 sum − n·min。
- 复杂度：时间 O(n)，空间 O(1)。用 64 位累加以防中间结果溢出。

## 测试

- `[1,2,3]` → 3；`[1,1,1]` → 0；`[-1e9, 1e9]` → 2e9。