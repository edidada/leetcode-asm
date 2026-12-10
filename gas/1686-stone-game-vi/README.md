# 1686. Stone Game VI（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-game-vi/)

## 思路

按两堆价值之和从大到小排序，Alice 取偶数位、Bob 取奇数位，比较各自得分。

## GAS 要点

- 键值打包为 (和<<32)|下标，用大顶堆排序；sift 例程被建堆与取堆顶共用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
