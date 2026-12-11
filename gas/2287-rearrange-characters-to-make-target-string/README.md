# 2287. Rearrange Characters to Make Target String（GAS 版）

[LeetCode](https://leetcode.com/problems/rearrange-characters-to-make-target-string/)

## 思路

分别统计 `s` 与 `target` 中每个字母的出现次数。对 `target` 需要的每个字母，计算 `s` 中可用次数与所需次数的商，所有商的最小值就是能拼出的完整 `target` 个数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + |target|)
- 空间：O(1)（26 个计数器）

