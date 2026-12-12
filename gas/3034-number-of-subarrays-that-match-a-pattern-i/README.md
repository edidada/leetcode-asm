# 3034. Number of Subarrays That Match a Pattern I（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-subarrays-that-match-a-pattern-i/)

## 思路

枚举每个长度为 `patternSize + 1` 的子数组，计算相邻元素差值的符号（`-1`、`0`、`1`），与 `pattern` 逐项比较，全部相同则答案加一。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m)
- 空间：O(1)

