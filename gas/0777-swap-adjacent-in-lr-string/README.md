# 777. Swap Adjacent in LR String（GAS 版）

[LeetCode](https://leetcode.com/problems/swap-adjacent-in-lr-string/)

## 思路

两种操作分别是"L 左移一格"和"R 右移一格"，X 只是空位。于是：

1. 去掉所有 X 后两个串必须逐字符相同（L/R 的相对顺序不会变）；
2. 对应字符为 L 时，起点下标必须 ≥ 终点下标（L 只能往左走）；为 R 时起点 ≤ 终点。

同时扫描两个串的非 X 字符逐条验证即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

