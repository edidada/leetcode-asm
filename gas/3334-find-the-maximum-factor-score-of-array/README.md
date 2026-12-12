# 3334. Find the Maximum Factor Score of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-factor-score-of-array/)

## 思路

数组的 factor score 为所有元素的最大公约数与最小公倍数之积。枚举删除下标 `0..n`（`n` 表示不删除），对剩余元素分别求 gcd 和 lcm，取最大值即可。lcm 使用 `a / gcd(a, b) * b` 计算，中间结果用 64 位保存。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
