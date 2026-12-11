# 2815. Max Pair Sum in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/max-pair-sum-in-an-array/)

## 思路

两个数能配对当且仅当它们的十进制表示中最大数字相同。枚举所有下标对 `i < j`，分别求最大数字，若相同则更新两数之和的最大值。若不存在配对返回 -1。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log V)
- 空间：O(1)

