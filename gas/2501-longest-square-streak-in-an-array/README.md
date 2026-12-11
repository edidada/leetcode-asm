# 2501. Longest Square Streak in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-square-streak-in-an-array/)

## 思路

用一个布尔数组标记所有出现过的值。枚举每个值作为链的起点，不断平方：

- 若平方结果超过上界或未出现过，则链结束；
- 否则链长加一，继续。

记录最长链长。题目要求链长至少为 2，否则返回 -1。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log log V)，V 为值域
- 空间：O(V)

