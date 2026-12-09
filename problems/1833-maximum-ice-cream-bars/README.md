# 1833. Maximum Ice Cream Bars

[LeetCode](https://leetcode.com/problems/maximum-ice-cream-bars/)

## 思路

价格范围有限，用计数排序统计每种价格的库存，然后从最小价格开始，按 `coins / price` 与库存取较小值成批购买。

## 复杂度

- 时间：O(n + C)
- 空间：O(C)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
