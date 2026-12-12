# 789. Escape The Ghosts（GAS 版）

[LeetCode](https://leetcode.com/problems/escape-the-ghosts/)

## 思路

你在原点，到目标的距离是 `|tx|+|ty|`。幽灵若到目标距离不超过这个值，就能抢先到达并拦截。全部比较通过则返回 true。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m)
- 空间：O(1)

