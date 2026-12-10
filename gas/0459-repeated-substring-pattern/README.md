# 459. Repeated Substring Pattern（GAS 版）

[LeetCode](https://leetcode.com/problems/repeated-substring-pattern/)

## 思路

枚举周期长度 l：n 能被 l 整除且所有 i 满足 s[i] == s[i-l]。

## GAS 要点

- divl 判整除，比较用负位移 (%rdi,%r10) 回溯周期起点。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
