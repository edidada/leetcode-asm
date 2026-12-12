# 3163. String Compression III（GAS 版）

[LeetCode](https://leetcode.com/problems/string-compression-iii/)

## 思路

顺序扫描字符串，统计当前字符连续出现的次数。每段最多输出 9 个字符，
因此若连续长度超过 9 就拆成多段，每段输出“数字 + 字符”。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果缓冲区）

