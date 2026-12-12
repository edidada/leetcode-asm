# 3115. Maximum Prime Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-prime-difference/)

## 思路

从左往右找到第一个素数下标，从右往左找到最后一个素数下标，两者之差就是最大距离。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n√M)，M 为数组中的最大值
- 空间：O(1)

