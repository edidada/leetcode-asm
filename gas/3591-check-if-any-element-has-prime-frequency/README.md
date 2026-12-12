# 3591. Check if Any Element Has Prime Frequency（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-any-element-has-prime-frequency/)

## 思路

统计每个值出现的次数，然后逐一判断频率是否为素数。判断素数时用试除法，只需枚举到 `d × d > frequency` 为止。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V√n)，V 为值的范围
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
