# 1945. Sum of Digits of String After Convert（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-digits-of-string-after-convert/)

## 思路

先把字母映射为 1..26 并累加各位数字，再对结果重复 k-1 次数位和。

## GAS 要点

- 两位数只需一次除法拆成十位与个位；k 减一后为 0 直接返回。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + k log V)
- 空间：O(1)
