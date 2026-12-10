# 1903. Largest Odd Number in String（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-odd-number-in-string/)

## 思路

找到最靠右的奇数数字，截断它后面的所有字符。

## GAS 要点

- 数字字符的 ASCII 码奇偶与数值奇偶一致，可直接用 testb 判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
