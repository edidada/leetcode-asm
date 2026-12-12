# 1390. Four Divisors

[LeetCode](https://leetcode.com/problems/four-divisors/)

## 思路

`nums[i] <= 1e5`，直接对每个数从 1 枚举到 `sqrt(v)`：

- 若 `i` 整除 `v`，则 `i` 与 `v/i` 都是因子（`i == v/i` 时只算一个）；
- 因子个数超过 4 立刻剪枝；
- 收尾时因子数正好是 4，就把因子和累加进答案。

## 复杂度

- 时间：O(n·sqrt(max))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
