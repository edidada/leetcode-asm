# 4014. Minimum Total Price After Applying Discounts（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-total-price-after-applying-discounts/)

## 思路

价格与折扣都降序排序后按位配对（贵价配大折扣），这样总和最小；折扣对价格的影响是 `p * d / 100`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 + m^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
