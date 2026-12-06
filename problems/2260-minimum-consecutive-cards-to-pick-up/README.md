# 2260. Minimum Consecutive Cards to Pick Up

[LeetCode](https://leetcode.com/problems/minimum-consecutive-cards-to-pick-up/)

## 思路

用数组记录每张牌上一次出现的下标。遍历到某张牌时，如果它之前出现过，就用 `i - last + 1` 更新最短区间长度，然后刷新它的最近位置。题目保证牌面值不超过 1000000，因此可以直接用值当下标。

为了避免每次调用都清空 100 万个位置，使用一个自增的「调用代号」：只有代号与当前调用一致时，记录的位置才有效。

## 复杂度

- 时间：O(n)
- 空间：O(V)，其中 V = 1000001

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
