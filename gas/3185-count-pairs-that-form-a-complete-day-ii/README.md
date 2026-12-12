# 3185. Count Pairs That Form a Complete Day II（GAS 版）

[LeetCode](https://leetcode.com/problems/count-pairs-that-form-a-complete-day-ii/)

## 思路

将每个小时数对 24 取余并计数。能和余数 r 凑成 24 的只有 0/0、12/12 以及 r/(24-r) 这些组合，分别统计后再用 64 位整数累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

