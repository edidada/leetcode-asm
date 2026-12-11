# 2278. Percentage of Letter in String（GAS 版）

[LeetCode](https://leetcode.com/problems/percentage-of-letter-in-string/)

## 思路

先统计目标字母出现的次数和字符串总长度，再计算 `count * 100 / len`，整数除法自动向下取整。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

