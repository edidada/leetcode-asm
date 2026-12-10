# 1360. Number of Days Between Two Dates（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-days-between-two-dates/)

## 思路

解析 YYYY-MM-DD 换算成从公元 1 年 1 月 1 日起的天数，再相减取绝对值。

## GAS 要点

- 闰年用 %4、%100、%400 三级判断；月份前缀表放 .rodata。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
