# 575. Distribute Candies（GAS 版）

[LeetCode](https://leetcode.com/problems/distribute-candies/)

## 思路

答案为 min(不同种类数, n / 2)。

## GAS 要点

- 标记数组按值平移 100000 后直接下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)
