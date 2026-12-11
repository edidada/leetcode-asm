# 2283. Check if Number Has Equal Digit Count and Digit Value（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-number-has-equal-digit-count-and-digit-value/)

## 思路

先统计字符串中 0-9 每个数字出现的次数，然后逐位检查：下标 `i` 对应的数字值应等于数字 `i` 在串中出现的次数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（10 个计数器）

