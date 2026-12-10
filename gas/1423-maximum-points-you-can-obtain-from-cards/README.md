# 1423. Maximum Points You Can Obtain from Cards（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-points-you-can-obtain-from-cards/)

## 思路

先取前 k 张，再逐次用右边一张替换左边一张，过程中记录最大值。

## GAS 要点

- 滑动时同步加减一张牌，窗口大小恒为 k。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)
