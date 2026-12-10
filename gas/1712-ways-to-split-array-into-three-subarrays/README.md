# 1712. Ways to Split Array Into Three Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/ways-to-split-array-into-three-subarrays/)

## 思路

前缀和加双指针：对每个第一段结尾维护合法的第二段结尾区间，区间长度即方案数。

## GAS 要点

- 下界找第一个前缀和达到两倍左段和的位置，上界找第一个两倍前缀和超过总和加左段和的位置；两个指针都单调右移。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
