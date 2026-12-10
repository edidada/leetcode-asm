# 1456. Maximum Number of Vowels in a Substring of Given Length（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-vowels-in-a-substring-of-given-length/)

## 思路

滑动窗口维护长度为 k 的子串中元音的数量，取最大值。

## GAS 要点

- 元音集合用位掩码 0x104111 表示，btl 查位判断是否为元音。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
