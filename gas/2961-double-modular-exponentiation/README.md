# 2961. Double Modular Exponentiation（GAS 版）

[LeetCode](https://leetcode.com/problems/double-modular-exponentiation/)

## 思路

对每一行 `[a, b, c, m]`，先算 `(a^b) % 10`，再算它的 c 次幂对 m 取模，等于 target 就把下标收进答案。两处都用快速幂（平方求幂），循环 log 次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log b + n log c)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
