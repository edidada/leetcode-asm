# 1996. The Number of Weak Characters in the Game

[LeetCode](https://leetcode.com/problems/the-number-of-weak-characters-in-the-game/)

## 思路

弱角色的定义是存在攻击和防御都严格更大的角色。按攻击降序排序；攻击相同时按防御升序排序，避免同攻击角色之间互相判定为弱。然后依次扫描并维护已出现的最大防御值，当前防御小于该最大值时计数加一。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
