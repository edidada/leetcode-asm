# 2000. Reverse Prefix of Word（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-prefix-of-word/)

## 思路

找到目标字符首次出现的位置，原地反转从开头到该位置的片段。

## GAS 要点

- 未找到时原样返回；双指针向中间收缩交换。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
