# 55. Jump Game

[LeetCode](https://leetcode.com/problems/jump-game/)

## 思路

贪心维护当前能到达的最远下标，一旦当前下标超过最远可达即失败。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
