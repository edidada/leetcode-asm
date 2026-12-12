# 3084. Count Substrings Starting and Ending with Given Character（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-starting-and-ending-with-given-character/)

## 思路

子串的起点和终点都必须是字符 `c`。若 `c` 一共出现 `k` 次，任选两个位置（可以相同）作为起点和终点，因此答案为 `k * (k + 1) / 2`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

