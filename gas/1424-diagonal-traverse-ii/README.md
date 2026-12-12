# 1424. Diagonal Traverse II（GAS 版）

[LeetCode](https://leetcode.com/problems/diagonal-traverse-ii/)

## 思路

同一条对角线上的元素满足 `i + j` 相同。题目要求按 `i + j` 递增、同一条对角线内按 `i` 递减的顺序输出。

先统计最长行长度 `maxcol`，然后对 `d = 0 .. numsSize + maxcol - 2` 依次枚举，`i` 从 `min(d, numsSize - 1)` 递减到 `max(0, d - (maxcol - 1))`，`j = d - i`，若 `j < numsColSize[i]` 就写入结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(行数 × 最长行长度)
- 空间：O(元素总数)（静态输出缓冲）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
