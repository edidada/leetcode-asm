# 3495. Minimum Operations to Make Array Elements Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-elements-zero/)

## 思路

一次操作将两个数变为 `floor(x/4)`。数字 `x` 变为 0 需要 `ceil(log4(x))` 次操作。

对区间 `[l, r]`，设所有元素所需次数之和为 `S`，最大单元素需求为 `mx`。每次操作可以同时处理两个元素，因此最少操作数为 `max(ceil(S/2), mx)`。由于按 4 的幂分段，`mx` 就是 `r` 的需求次数。

用 4 的幂分段计算前缀和 `f(n) = sum_{x=1..n} ceil(log4(x))`，每次查询答案为
`max((f(r) - f(l-1) + 1) / 2, need(r))`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(queriesSize * log(maxR))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
