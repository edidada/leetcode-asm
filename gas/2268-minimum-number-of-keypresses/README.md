# 2268. Minimum Number of Keypresses（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-keypresses/)

## 思路

统计每个字母出现次数，并按次数从大到小排序。每个按键可以安排最多 9 个字母的
第一层、9 个字母的第二层，依此类推。出现次数最多的 9 个字母放在第一层，每个
只需按一次；接下来的 9 个需要按两次，等等。把频率乘以对应按键次数后求和。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + 26²)
- 空间：O(26)

