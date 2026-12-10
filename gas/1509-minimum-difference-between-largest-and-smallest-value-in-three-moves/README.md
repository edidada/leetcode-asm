# 1509. Minimum Difference Between Largest and Smallest Value in Three Moves（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-difference-between-largest-and-smallest-value-in-three-moves/)

## 思路

三次操作等价于从两端共删除 3 个元素，只需比较四种删法的极差。

## GAS 要点

- 不整体排序，只用栈上 8 个槽线性维护最小 4 个与最大 4 个元素。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
