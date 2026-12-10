# 948. Bag of Tokens

[LeetCode](https://leetcode.com/problems/bag-of-tokens/)

## 思路

先按能量值排序，双指针贪心：能量足够时用最小面值换 1 分（消耗能量），否则若已有分就翻面用最大面值换回能量（扣 1 分），过程中记录最大分数。

## 复杂度

- 时间：O(n²)（含插入排序，n ≤ 1000）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
