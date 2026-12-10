# 2190. Most Frequent Number Following Key In an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/most-frequent-number-following-key-in-an-array/)

## 思路

遍历数组，每当 `nums[i] == key` 时，把后继值 `nums[i + 1]` 的计数加一，同时维护出现次数最多的后继值。由于题目保证答案唯一，最后返回该值即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，`V = 1001`
- 空间：O(V)

