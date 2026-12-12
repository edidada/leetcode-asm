# 767. Reorganize String（GAS 版）

[LeetCode](https://leetcode.com/problems/reorganize-string/)

## 思路

先统计 26 个字母的频次，最大频次超过 `(n+1)/2` 直接返回空串。否则按频次降序排列字母，依次填到偶数下标 0、2、4…，越界后从奇数下标 1 继续隔位填，这样相同字母永远不相邻。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(n)

