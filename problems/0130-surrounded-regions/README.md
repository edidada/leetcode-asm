# 130. Surrounded Regions

[LeetCode](https://leetcode.com/problems/surrounded-regions/)

## 思路

从四条边的 'O' 出发做栈式洪水填充并标成 '#'，最后 '#' 还原为 'O'、其余 'O' 改为 'X'。

## 复杂度

- 时间 O(mn)，空间 O(mn)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
