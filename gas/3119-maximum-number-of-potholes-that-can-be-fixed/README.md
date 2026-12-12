# 3119. Maximum Number of Potholes That Can Be Fixed（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-potholes-that-can-be-fixed/)

## 思路

修复一段长度为 t 的连续坑洞需要 t+1 的预算，越长的段平摊固定开销后越划算。
先统计每种长度的连续 `x` 段数量，再从最长段开始贪心修复；预算不足以整段修复时，
把剩下的段看成少一个坑洞的段继续处理。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + L)，L 为最长连续坑洞段长度
- 空间：O(L)

