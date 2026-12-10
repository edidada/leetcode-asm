# 1576. Replace All Question Marks to Avoid Consecutive Repeating Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/replace-all-s-to-avoid-consecutive-repeating-characters/)

## 思路

原地替换每个问号：从 a 开始找第一个不等于左右相邻字符的字母。

## GAS 要点

- 只需检查前后两个位置；候选字符每次加一继续尝试。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
