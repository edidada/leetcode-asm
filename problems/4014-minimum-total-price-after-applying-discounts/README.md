# 4014. Minimum Total Price After Applying Discounts

[LeetCode](https://leetcode.com/problems/minimum-total-price-after-applying-discounts/)

## 思路

价格与折扣都降序排序后按位配对（贵价配大折扣），这样总和最小；折扣对价格的影响是 `p * d / 100`。

## 复杂度

- 时间：O(n^2 + m^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
