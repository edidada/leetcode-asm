# 2001. Number of Pairs of Interchangeable Rectangles（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-pairs-of-interchangeable-rectangles/)

## 思路

用 gcd 把宽高约分成最简比例，排序后统计相同比例的连续段，累加 C(k,2)。

## GAS 要点

- 比例比较用交叉相乘避免浮点；每段长度用 64 位计算组合数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
