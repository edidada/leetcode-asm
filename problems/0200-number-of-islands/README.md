# 200. Number of Islands

[LeetCode](https://leetcode.com/problems/number-of-islands/)

## 思路

扫描网格，遇到陆地就以显式栈做四向洪水填充并置为水域，每次触发即一座岛。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
