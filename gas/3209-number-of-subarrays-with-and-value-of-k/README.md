# 3209. Number of Subarrays With AND Value of K（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-and-value-of-k/)

## 思路

枚举右端点，维护以当前右端点结尾的所有子数组的不同 AND 值及对应数量。加入新元素 x 时，把所有旧 AND 值与 x 相与，并合并相邻相同值。不同 AND 值最多约 30 个，因此总复杂度为 O(30n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(30n)
- 空间：O(1)

