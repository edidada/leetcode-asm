# 3168. Minimum Number of Chairs in a Waiting Room（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-chairs-in-a-waiting-room/)

## 思路

扫描事件序列：遇到 `E` 当前人数加一，遇到 `L` 减一，过程中出现过的最大人数就是所需的最少椅子数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

