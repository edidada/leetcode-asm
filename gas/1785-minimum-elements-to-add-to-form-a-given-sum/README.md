# 1785. Minimum Elements to Add to Form a Given Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-elements-to-add-to-form-a-given-sum/)

## 思路

需要补上 |goal - sum|，每个新元素绝对值不超过 limit，答案是上取整的商。

## GAS 要点

- 上取整写成 (diff + limit - 1) / limit；差值用 64 位避免溢出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
