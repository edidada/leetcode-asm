# 1668. Maximum Repeating Substring（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-repeating-substring/)

## 思路

对每个起点反复匹配 word，统计能连续重复的次数并取最大。

## GAS 要点

- 单次匹配逐字符比较，成功一次后把游标前移一个单词长度。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m*重复次数)
- 空间：O(1)
