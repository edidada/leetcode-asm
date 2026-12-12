# 881. Boats to Save People（GAS 版）

[LeetCode](https://leetcode.com/problems/boats-to-save-people/)

## 思路

排序后双指针：最重的人优先安排，若最轻的人能和他同船就一起走，否则最重的人独自一条船。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
