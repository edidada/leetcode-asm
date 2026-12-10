# 1652. Defuse the Bomb（GAS 版）

[LeetCode](https://leetcode.com/problems/defuse-the-bomb/)

## 思路

k 大于 0 累加后 k 个元素，k 小于 0 累加前 k 个元素，k 等于 0 时结果全为 0。

## GAS 要点

- 环形下标用一次比较加减法回绕；k 为负时先取绝对值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*|k|)
- 空间：O(n)
