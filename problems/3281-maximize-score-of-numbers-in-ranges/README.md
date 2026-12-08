# 3281. Maximize Score of Numbers in Ranges

[LeetCode](https://leetcode.com/problems/maximize-score-of-numbers-in-ranges/)

## 思路

答案是最小相邻差的最大值，具有单调性，可以二分。将 `start` 升序排序后，
对候选间距 g 贪心构造：`x0 = start[0]`，`xi = max(x_{i-1}+g, start[i])`，
若某个 `xi > start[i] + d` 则 g 不可行。

## 复杂度

- 时间：O(n log n + n log V)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
