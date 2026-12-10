# 1854. Maximum Population Year（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-population-year/)

## 思路

用差分数组记录出生、死亡带来的人口变化，前缀求和后取人口最多的最早年份。

## GAS 要点

- 年份范围 1950..2050，差分表只需 102 项；死亡年不计入当年。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 101)
- 空间：O(1)
