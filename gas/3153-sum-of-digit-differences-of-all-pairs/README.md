# 3153. Sum of Digit Differences of All Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-digit-differences-of-all-pairs/)

## 思路

逐位统计。对于某个十进制位，统计数字 0..9 各自出现的次数，
该位上数字不同的数对数量就是 `sum(cnt[a] * cnt[b])`（a < b），
把所有位的贡献累加即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(10n)
- 空间：O(1)（100 个计数器）

