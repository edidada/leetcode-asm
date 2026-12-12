# 3138. Minimum Length of Anagram Concatenation（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-length-of-anagram-concatenation/)

## 思路

若 `s` 由若干个 `t` 的变位词拼接而成，则 `t` 的长度一定整除 `s` 的长度。
从小到大枚举所有因子 L，把 `s` 切成若干长度为 L 的块，比较每块的 26 个
字符计数是否与第一块完全相同，第一个满足条件的 L 就是答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·d(n))，d(n) 为 n 的因子个数
- 空间：O(1)（两个长度 26 的计数数组）

