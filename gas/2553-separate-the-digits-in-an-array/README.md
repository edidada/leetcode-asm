# 2553. Separate the Digits in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/separate-the-digits-in-an-array/)

## 思路

依次处理每个数：不断对 10 取余得到最低位，暂存到栈上的小数组里，得到的顺序是低位在前；再从后往前写入静态结果数组，就得到按原顺序排列的各位数字。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总位数)
- 空间：O(总位数)（静态结果缓冲区）

