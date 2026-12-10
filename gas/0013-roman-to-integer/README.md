# 13. Roman to Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/roman-to-integer/)

## 思路

当前字符值小于后继字符值则减，否则加；辅助例程按字符查值。

## GAS 要点

- movzbl (%rbx,%r12), %edi 读取单字节；内部例程用 .L 前缀标签避免进入符号表。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
