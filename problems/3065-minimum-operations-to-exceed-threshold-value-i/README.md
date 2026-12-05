# 3065. Minimum Operations to Exceed Threshold Value I

[LeetCode](https://leetcode.com/problems/minimum-operations-to-exceed-threshold-value-i/)

## 思路

每次操作只能删除一个严格小于 `k` 的元素，因此最少操作次数恰好等于数组中 `< k` 的元素个数。一次遍历计数即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
