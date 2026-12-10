# 1734. Decode XORed Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/decode-xored-permutation/)

## 思路

先求 1..n 的异或和，再异或所有奇数下标的 encoded 得到 perm[0]，之后依次递推。

## GAS 要点

- 结果缓冲区长度比输入多一；返回长度等于输入长度加一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
