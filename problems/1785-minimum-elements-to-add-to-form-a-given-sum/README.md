# 1785. Minimum Elements to Add to Form a Given Sum

[LeetCode](https://leetcode.com/problems/minimum-elements-to-add-to-form-a-given-sum/)

## 思路

先求数组当前和 `sum`，目标是补上差值 `|goal - sum|`。每个新增元素的绝对值不超过
`limit`，所以至少需要 `ceil(|goal - sum| / limit)` 个元素；这个下界总能达到。
使用 64 位整数避免求和与差值溢出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
