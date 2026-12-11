# 2405. Optimal Partition of String（GAS 版）

[LeetCode](https://leetcode.com/problems/optimal-partition-of-string/)

## 思路

贪心扫描字符串，用一个 26 位掩码记录当前子串中出现过的字符。遇到重复字符时立刻结束当前子串并新开一段，同时把该字符放入新段的掩码。

## GAS 要点

- 位掩码用 btl 逐位判断。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

