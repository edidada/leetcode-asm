# 930. Binary Subarrays With Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-subarrays-with-sum/)

## 思路

前缀和落在 `0..n` 范围内：统计每个前缀和值出现次数，则 `sum = goal` 的子数组数为 `Σ cnt[s] * cnt[s+goal]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
