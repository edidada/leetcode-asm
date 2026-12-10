# 1304. Find N Unique Integers Sum up to Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/find-n-unique-integers-sum-up-to-zero/)

## 思路

依次放入 1, -1, 2, -2, ...，n 为奇数时最后补一个 0。

## GAS 要点

- 每次 addl $2 推进输出下标，奇偶由 testl $1 判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
