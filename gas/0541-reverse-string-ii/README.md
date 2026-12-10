# 541. Reverse String II（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-string-ii/)

## 思路

以 2k 为块，原地反转每块前 min(k, 剩余长度) 个字符。

## GAS 要点

- 块末位置取 min(start + k, n)，再双指针交换。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
