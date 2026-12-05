# 3545. Minimum Deletions for At Most K Distinct Characters

[LeetCode](https://leetcode.com/problems/minimum-deletions-for-at-most-k-distinct-characters/)

## 思路

先统计每个字母的出现次数，把频率降序排序。为了让剩余字符种类不超过 `k`，保留频率最高的 `k` 种字符，其余字符全部删除。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
