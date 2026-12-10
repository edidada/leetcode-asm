# 1711. Count Good Meals（GAS 版）

[LeetCode](https://leetcode.com/problems/count-good-meals/)

## 思路

两数之和必须是 2 的幂，枚举 2 的各个幂并用计数数组查询已出现的配对值个数。

## GAS 要点

- 值域不超过 2^20，配对值超过 2^20 一定不存在；答案用 64 位累加。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 21)
- 空间：O(V)
