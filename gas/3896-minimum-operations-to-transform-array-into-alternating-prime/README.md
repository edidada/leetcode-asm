# 3896. Minimum Operations to Transform Array into Alternating Prime（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-transform-array-into-alternating-prime/)

## 思路

偶数下标要求质数：不满足就向上找最近的质数并计入差值；奇数下标要求非质数：若当前是质数，`2` 需要 +2 跳到 `4`，其他质数 +1 即到偶数。质数判定用试除法到平方根。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n sqrt V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
