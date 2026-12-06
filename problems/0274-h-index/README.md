# 274. H-Index

[LeetCode](https://leetcode.com/problems/h-index/)

## 思路

计数排序统计每个引用次数出现频次，从高到低累加论文数，第一个满足累计数不小于当前次数的地方即 h。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
