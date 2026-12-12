# 3290. Maximum Multiplication Score（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-multiplication-score/)

## 思路

在 b 中选 4 个严格递增下标与 a 的 4 个元素依次相乘，使总和最大。
设 `dp[t]` 为已经选了 t 个下标时的最大得分，遍历 b 时倒序更新
`dp[t] = max(dp[t], dp[t-1] + a[t-1] * b[i])`，边界 `dp[0] = 0`，
其余为负无穷。答案即 `dp[4]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(4 * |b|)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
