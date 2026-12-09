# 3779. Minimum Number of Operations to Have Distinct Elements

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-have-distinct-elements/)

## 思路

每次操作固定删掉前 3 个元素，等价于找最短的无重复后缀起点 `s`，需要删掉 `s` 个前缀元素，答案为 `ceil(s / 3)`。后缀从右往左扫，用自增时间戳标记出现过的值。

## 复杂度

- 时间：O(n)
- 空间：O(max(nums))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
