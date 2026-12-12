# 830. Positions of Large Groups（GAS 版）

[LeetCode](https://leetcode.com/problems/positions-of-large-groups/)

## 思路

一次线性扫描切分出连续相同字符的区间，区间长度不小于 3 时把 `[start, end]` 存入结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

