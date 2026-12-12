# 3483. Unique 3-Digit Even Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-3-digit-even-numbers/)

## 思路

枚举三个不同下标组成的三位数：百位不能为 0，个位必须是偶数。用 `seen[1000]` 标记出现过的数字，避免重复计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d³)，d 为 digits 长度
- 空间：O(1)（固定 1000 字节标记数组）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
