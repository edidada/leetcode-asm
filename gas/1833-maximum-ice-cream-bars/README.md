# 1833. Maximum Ice Cream Bars（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-ice-cream-bars/)

## 思路

价格范围有限，用计数排序统计每种价格的库存，然后从最小价格开始，按 `coins / price` 与库存取较小值成批购买。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + C)
- 空间：O(C)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
