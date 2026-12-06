# 2038. Remove Colored Pieces if Both Neighbors are the Same Color

[LeetCode](https://leetcode.com/problems/remove-colored-pieces-if-both-neighbors-are-the-same-color/)

## 思路

玩家只能删除左右邻居都与自己同色的棋子。对每一段连续同色棋子，长度为 `len` 时最多可删除 `max(0, len - 2)` 次。分别统计 Alice 的 `AAA` 次数与 Bob 的 `BBB` 次数，Alice 严格更多时获胜。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
