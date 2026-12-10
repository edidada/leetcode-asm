# 1935. Maximum Number of Words You Can Type（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-words-you-can-type/)

## 思路

用 256 字节表标记坏键，逐词检查是否含有坏键并累加干净单词数。

## GAS 要点

- 先清空整张表；单词遇到空格时结算，末尾再结算一次。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
