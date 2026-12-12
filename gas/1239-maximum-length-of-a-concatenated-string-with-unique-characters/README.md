# 1239. Maximum Length of a Concatenated String with Unique Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-length-of-a-concatenated-string-with-unique-characters/)

## 思路

每个字符串先压成 26 位掩码；如果自身含有重复字母，则该串不可用（掩码记 0）。

随后对 `arr` 做 DFS：每层要么跳过当前串，要么在「掩码无交集」的前提下加入。用无交集的或运算维护已用字母集合，路径长度取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n)，n ≤ 16
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
