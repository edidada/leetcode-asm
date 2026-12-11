# 2928. Distribute Candies Among Children I（GAS 版）

[LeetCode](https://leetcode.com/problems/distribute-candies-among-children-i/)

## 思路

枚举第一个和第二个孩子拿到的糖果数，第三个孩子的数量由 `n - a - b` 直接确定。只要三个数量都在 `[0, limit]` 内，就是一种合法分法。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(limit²)
- 空间：O(1)

