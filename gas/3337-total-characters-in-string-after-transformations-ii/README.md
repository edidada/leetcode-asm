# 3337. Total Characters in String After Transformations II（GAS 版）

[LeetCode](https://leetcode.com/problems/total-characters-in-string-after-transformations-ii/)

## 思路

每个字母 `i` 会变成从 `i+1` 开始的连续 `nums[i]` 个字母。构造 26×26 转移矩阵，用矩阵快速幂计算 `M^t`，再把字符串的初始字母计数向量与之相乘，最后求和并对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26³ log t + |s|·26)
- 空间：O(26²)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
