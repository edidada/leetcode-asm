# 2661. First Completely Painted Row or Column

[LeetCode](https://leetcode.com/problems/first-completely-painted-row-or-column/)

## 思路

先建立「值 -> 位置」映射，位置编码为 `r * cols + c`。再维护每行、每列的已涂色计数，按 `arr` 顺序涂色；某行计数达到列数或某列计数达到行数时，当前下标即为答案。

## 复杂度

- 时间：O(m * n + arrSize)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
