# 3016. Minimum Number of Pushes to Type Word II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-pushes-to-type-word-ii/)

## 思路

统计每个字母的出现次数并降序排序。每个按键最多放 8 个字母：前 8 个字母按一次，接下来 8 个按两次，依此类推。把频次乘以对应代价求和即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26^2)
- 空间：O(1)

