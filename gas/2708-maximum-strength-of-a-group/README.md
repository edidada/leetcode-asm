# 2708. Maximum Strength of a Group（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-strength-of-a-group/)

## 思路

非零元素全部相乘：

- 负数个数为偶数时，乘积即为最大强度；
- 负数个数为奇数时，去掉绝对值最小的负数；
- 没有非零元素，或只剩一个负的「非零元素」且存在 0 时，答案为 0；
- 单个元素直接返回该元素。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

