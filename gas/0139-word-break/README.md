# 139. Word Break（GAS 版）

[LeetCode](https://leetcode.com/problems/word-break/)

## 思路

dp[i] 表示前缀 s[0..i) 可切分，枚举单词检查 dp[i-len] 且后缀匹配。

## GAS 要点

- dp 用字节数组放在 .bss；movb \, (%r15,%r8) 标记可达。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*m*L)
- 空间：O(n)
