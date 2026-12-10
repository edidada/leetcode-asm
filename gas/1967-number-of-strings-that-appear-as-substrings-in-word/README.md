# 1967. Number of Strings That Appear as Substrings in Word（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-strings-that-appear-as-substrings-in-word/)

## 思路

对每个模式串在 word 中做朴素子串匹配，统计出现过的模式数。

## GAS 要点

- 空模式串视为出现；起始位置每次右移一位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(p*n*m)
- 空间：O(1)
