# 1736. Latest Time by Replacing Hidden Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/latest-time-by-replacing-hidden-digits/)

## 思路

从左到右把问号替换成能得到的最大合法数字，直接原地修改。

## GAS 要点

- 小时十位为问号时先试 2，若个位不小于 4 则改成 1；分钟十位最多 5。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
