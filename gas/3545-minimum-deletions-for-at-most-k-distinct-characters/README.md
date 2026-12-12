# 3545. Minimum Deletions for At Most K Distinct Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-deletions-for-at-most-k-distinct-characters/)

## 思路

先统计每个字母的出现次数，把频率降序排序。为了让剩余字符种类不超过 `k`，保留频率最高的 `k` 种字符，其余字符全部删除。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
