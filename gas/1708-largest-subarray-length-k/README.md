# 1708. Largest Subarray Length K（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-subarray-length-k/)

## 思路

所有长度为 k 的子数组中，首元素最大者字典序也最大，因此只比较首元素。

## GAS 要点

- 严格大于才更新起点，保证相同时取最左；返回指向该起点的指针。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
