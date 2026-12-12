# 1284. Minimum Number of Flips to Convert Binary Matrix to Zero Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-convert-binary-matrix-to-zero-matrix/)

## 思路

矩阵最多 3×3，把整个矩阵压成一个不超过 9 位的整数状态。翻转某个格子等价于状态与「该格 + 上下左右」的位掩码异或。

预计算每个格子的翻转掩码，然后从初始状态做 BFS，第一次到达状态 0 时的步数即答案；BFS 结束未到达则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^(mn) * mn)
- 空间：O(2^(mn))
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
