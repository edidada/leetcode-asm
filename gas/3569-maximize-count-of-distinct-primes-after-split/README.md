# 3569. Maximize Count of Distinct Primes After Split（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-count-of-distinct-primes-after-split/)

## 思路

对每个质数记录最左、最右出现位置 `first`、`last`。切分点为 `k` 时，某个出现过的质数至少贡献 1；若 `first < k <= last`，它同时出现在两侧，再贡献 1。因此答案为「不同质数个数 + 区间 `[first+1, last]` 的最大重叠数」。

用筛法预处理质数并按值建立紧凑编号；分块计数支持删除位置后快速找到新的 `first/last`；线段树维护区间加和全局最大值。查询在线依次处理。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + q) log n + V log log V)
- 空间：O(n + V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
