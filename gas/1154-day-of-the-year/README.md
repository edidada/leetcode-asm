# 1154. Day of the Year（GAS 版）

[LeetCode](https://leetcode.com/problems/day-of-the-year/)

## 思路

解析 YYYY-MM-DD，累加当月之前天数再加日期，闰年 2 月后补一天。

## GAS 要点

- 月前缀表放在 .rodata（.long），闰年用 %4/%100/%400 三级判断。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
