# 2597. The Number of Beautiful Subsets

[LeetCode](https://leetcode.com/problems/the-number-of-beautiful-subsets/)

## 思路

回溯枚举所有子集。用计数数组保存当前子集中每个数字出现次数，在决定加入 `x`
之前，检查 `x-k` 和 `x+k` 是否已经出现。若都没有出现，则可以加入并继续递归。
最后减去空集。

## 复杂度

- 时间：O(2ⁿ)
- 空间：O(max(nums))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
