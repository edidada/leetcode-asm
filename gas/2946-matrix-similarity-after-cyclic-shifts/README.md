# 2946. Matrix Similarity After Cyclic Shifts（GAS 版）

[LeetCode](https://leetcode.com/problems/matrix-similarity-after-cyclic-shifts/)

## 思路

把每一行看作循环数组，右移 `k` 位后第 `j` 列来自原来的 `(j + k) % m` 列。逐行逐列比较，全部相等则返回 `true`。`k` 先对列数取模。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(matSize × matColSize)
- 空间：O(1)

