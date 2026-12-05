# 3432. Count Partitions with Even Sum Difference

[LeetCode](https://leetcode.com/problems/count-partitions-with-even-sum-difference/)

## 思路

任意切分的左右和之差等于 `total - 2 * 左半和`，其奇偶性与数组总和相同。
因此总和为偶数时有 `n - 1` 个合法切分，否则为 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
