# 3240. Minimum Number of Flips to Make Binary Grid Palindromic II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-make-binary-grid-palindromic-ii/)

## 思路

需要让所有行、所有列都回文，并且全网格中 `1` 的总数能被 4 整除。

1. 对左上角区域的每个 `(i, j)`，处理四角对称的 4 个格子：
   若有 `c` 个 1，代价为 `min(c, 4-c)`。这样处理后每组贡献的 1
   的个数都是 4 的倍数。
2. 若 `m`、`n` 都是奇数，正中心单格只能通过翻转来满足条件，
   代价为 `grid[m/2][n/2]`。
3. 中间行（`m` 为奇数）和中间列（`n` 为奇数）上的格子成对出现：
   - 两格相同：无需翻转，累加它们中 1 的个数；
   - 两格不同：需要 1 次翻转，记为一个不匹配对。
4. 若存在不匹配对，可以通过选择把该对变成 `00` 或 `11` 来调整
   总数模 4；否则若已匹配部分 1 的个数模 4 余 2，需要额外翻转 2 个 1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
