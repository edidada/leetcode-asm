# 3770. Largest Prime from Consecutive Prime Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-prime-from-consecutive-prime-sum/)

## 思路

先埃氏筛出 `[0, n]` 的素数，再从 2 起累加素数：每次检查「和 <= n 且和本身是素数」，满足就更新答案；一旦超过 `n` 即停止。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
