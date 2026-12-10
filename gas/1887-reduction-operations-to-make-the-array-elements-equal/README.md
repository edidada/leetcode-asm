# 1887. Reduction Operations to Make the Array Elements Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/reduction-operations-to-make-the-array-elements-equal/)

## 思路

排序后每个元素要跨越它下面所有不同取值层级才能变成最小值，按层累加即可。

## GAS 要点

- 每遇到新的不同值层级加一，再把层级数累加到答案。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
