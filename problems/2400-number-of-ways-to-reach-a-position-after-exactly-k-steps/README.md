# 2400. Number of Ways to Reach a Position After Exactly k Steps

[LeetCode](https://leetcode.com/problems/number-of-ways-to-reach-a-position-after-exactly-k-steps/)

## 思路

在 `[startPos-k, startPos+k]` 范围内做滚动 DP。下标 `i` 表示位置 `startPos-k+i`，每走一步从左右相邻位置转移，累加时对 `1e9+7` 取模。最后读取 `endPos` 对应的格子。

## 复杂度

- 时间：O(k^2)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
