# 744. Find Smallest Letter Greater Than Target（GAS 版）

[LeetCode](https://leetcode.com/problems/find-smallest-letter-greater-than-target/)

## 思路

二分查找第一个严格大于 target 的字符，越界则回绕到首字符。

## GAS 要点

- 开区间二分：lo=0、hi=n，命中位置等于 n 时回绕。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
