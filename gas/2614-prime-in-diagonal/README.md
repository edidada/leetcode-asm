# 2614. Prime In Diagonal（GAS 版）

[LeetCode](https://leetcode.com/problems/prime-in-diagonal/)

## 思路

遍历两条对角线：主对角线取 `nums[i][i]`，副对角线取 `nums[i][n - 1 - i]`。对每个元素用 2 到 √x 的试除法判断是否为素数，并维护最大值。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n√V)，V 为矩阵元素最大值
- 空间：O(1)

