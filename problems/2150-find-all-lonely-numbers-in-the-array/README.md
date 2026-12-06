# 2150. Find All Lonely Numbers in the Array

[LeetCode](https://leetcode.com/problems/find-all-lonely-numbers-in-the-array/)

## 思路

用计数数组统计每个值出现的次数。一个数 `x` 是孤独数当且仅当：

- `count[x] == 1`
- `count[x - 1] == 0`（`x == 0` 时忽略）
- `count[x + 1] == 0`

按值从小到大扫描计数数组，把满足条件的数依次放入结果。

## 复杂度

- 时间：O(n + V)，`V = 100000`
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
