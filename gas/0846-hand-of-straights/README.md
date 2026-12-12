# 846. Hand of Straights（GAS 版）

[LeetCode](https://leetcode.com/problems/hand-of-straights/)

## 思路

先判张数能否被组大小整除，再排序。之后反复取最小未使用的牌 `v`，在剩余牌里找 `v+1 … v+g-1` 各一张；任何一张缺失即失败。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（排序 + 贪心扫描）
- 空间：O(n)

