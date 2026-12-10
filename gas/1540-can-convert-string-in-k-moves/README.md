# 1540. Can Convert String in K Moves（GAS 版）

[LeetCode](https://leetcode.com/problems/can-convert-string-in-k-moves/)

## 思路

每个位置需要右移 d 位（0..25），同一个 d 第 c 次使用需要 d+26*(c-1) 步，全部不超过 k 才可行。

## GAS 要点

- 用 26 项计数表记录每个位移已用次数；长度不等直接判否。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
