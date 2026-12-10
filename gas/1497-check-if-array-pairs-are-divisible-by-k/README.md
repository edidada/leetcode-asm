# 1497. Check If Array Pairs Are Divisible by k（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-array-pairs-are-divisible-by-k/)

## 思路

统计各余数次数：余数 0 必须成对，r 与 k-r 的次数必须相等，k 为偶数时 k/2 也要成对。

## GAS 要点

- C 语言取余可能为负，用 idivl 后对负数补加 k；只需检查到 k/2。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)
