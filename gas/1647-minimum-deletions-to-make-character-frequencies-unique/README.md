# 1647. Minimum Deletions to Make Character Frequencies Unique（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-character-frequencies-unique/)

## 思路

统计每个字符出现次数，若某频次已被占用就不断减一并累计删除次数。

## GAS 要点

- 用 100001 字节的占用表；频次减到 0 时不再标记。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26 * maxFreq)
- 空间：O(V)
