# 2644. Maximum Difference by Remapping a Digit（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-difference-by-remapping-a-digit/)

## 思路

最大数：把第一个非 9 的数字全改成 9；最小数：把首位数字全改成 0。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d)
- 空间：O(1)

