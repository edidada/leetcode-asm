# 2306. Naming a Company

[LeetCode](https://leetcode.com/problems/naming-a-company/)

## 思路

交换两个单词的首字母后，新名字必须都不在原数组中。按首字母把单词分组，并统计
每组中不同的后缀。对于两个不同的首字母组 `a`、`b`，设它们共有 `common` 个
相同后缀，则合法交换方案数为 `2 * (uniq[a]-common) * (uniq[b]-common)`，其中
因子 2 是因为两个名字的先后顺序会产生不同的公司名。枚举所有首字母对并累加。

## 复杂度

- 时间：O(n log n + 26² * n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
