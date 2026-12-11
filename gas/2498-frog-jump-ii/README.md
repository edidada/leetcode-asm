# 2498. Frog Jump II（GAS 版）

[LeetCode](https://leetcode.com/problems/frog-jump-ii/)

## 思路

去程和回程可以共用同一组落点。最优做法是隔一个石头跳一次：去程踩
`0, 2, 4, ...`，回程踩 `..., 5, 3, 1`。这样每段长度要么是
`stones[i] - stones[i-2]`，要么是第一段 `stones[1] - stones[0]`。

答案就是这些长度中的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

