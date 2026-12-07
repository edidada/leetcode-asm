# 2952. Minimum Number of Coins to be Added

[LeetCode](https://leetcode.com/problems/minimum-number-of-coins-to-be-added/)

## 思路

把硬币升序排序，维护当前已经能凑出的连续区间 `[1, coverage]`。若下一枚硬币不超过 `coverage + 1`，就把它加入并把区间扩展到 `coverage + coins[i]`；否则必须补一枚面值为 `coverage + 1` 的硬币，区间随之翻倍。直到覆盖 `target`。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
