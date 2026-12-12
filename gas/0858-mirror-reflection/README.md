# 858. Mirror Reflection（GAS 版）

[LeetCode](https://leetcode.com/problems/mirror-reflection/)

## 思路

把 `p, q` 用最大公约数约分：约分后 `p` 为偶数时落在 2 号接收器；`p` 为奇数且 `q` 为奇数时落在 1 号；`p` 为奇数且 `q` 为偶数时落在 0 号。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log p)
- 空间：O(1)
