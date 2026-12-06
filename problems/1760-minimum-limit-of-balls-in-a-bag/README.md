# 1760. Minimum Limit of Balls in a Bag

[LeetCode](https://leetcode.com/problems/minimum-limit-of-balls-in-a-bag/)

## 思路

二分答案 `limit`。对于大小为 `x` 的袋子，把它拆成每份不超过 `limit` 需要
`(x - 1) / limit` 次操作。若所有袋子的总操作数不超过 `maxOperations`，说明答案可行，
继续尝试更小的 `limit`。

## 复杂度

- 时间：O(n log max(nums))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
