# 1897. Redistribute Characters to Make All Strings Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/redistribute-characters-to-make-all-strings-equal/)

## 思路

统计所有字符的总出现次数，每个字母的次数必须能被字符串个数整除。

## GAS 要点

- 26 项计数表；整除检查用 divl 取余。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(total chars)
- 空间：O(1)
