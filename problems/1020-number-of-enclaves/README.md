# 1020. Number of Enclaves

[LeetCode](https://leetcode.com/problems/number-of-enclaves/)

## 思路

先把四条边上所有为 1 的格子入队并标记成 2，然后做多源 BFS，把从边界能连通的陆地全部标成 2。扫一遍统计仍为 1 的格子数，就是无法走到边界的飞地数量。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。