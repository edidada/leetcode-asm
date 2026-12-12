# 1525. Number of Good Ways to Split a String（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-good-ways-to-split-a-string/)

## 思路

先统计整个字符串每个字符的出现次数，作为"右半部分"的计数，不同字符个数为 `right`。

从左往右移动分割点，把当前字符从右搬到左：

- 左边该字符计数由 0 变 1 → `left++`；
- 右边该字符计数减到 0 → `right--`。

每次搬动后若 `left == right` 就计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
