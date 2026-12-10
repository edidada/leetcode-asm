# 14. Longest Common Prefix（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-common-prefix/)

## 思路

以首串为候选前缀，逐串逐字符比对并截短。

## GAS 要点

- (%rbx,%r15,8) 直接取 char* 数组元素；结果写入 .bss 中的 lcp_buffer。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(S)（S 为字符总数）
- 空间：O(1)
