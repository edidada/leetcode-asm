# 3218. Minimum Cost for Cutting Cake I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-for-cutting-cake-i/)

## 思路

横向切割会把每一列分成更多块，纵向切割会把每一行分成更多块。把横、纵切割代价都按降序处理：每次选择当前较大的代价，乘上另一方向当前的块数，然后增加该方向的块数。大代价越早切，被重复计算的次数越少。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((m+n) log(m+n))
- 空间：O(m+n)

