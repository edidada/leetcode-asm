# 4074. Maximum Product Pair With Target Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-pair-with-target-sum/)

## 思路

枚举所有下标对，筛掉不满足和等于 target 或顺序不满足 `nums[i] > nums[j]` 的组合，用 64 位乘积比较保留最大的一对。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
