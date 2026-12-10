# 1071. Greatest Common Divisor of Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/greatest-common-divisor-of-strings/)

## 思路

str1+str2 与 str2+str1 必须相等，答案为 str1 前 gcd(len1,len2) 个字符。

## GAS 要点

- 比较时用环形拼接下标；gcd 用辗转相除 divl。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(n+m)
