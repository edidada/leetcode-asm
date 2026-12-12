# 3804. Number of Centered Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-centered-subarrays/)

## 思路

两层循环枚举区间并累加区间和，第三层在区间内查找是否存在与区间和相等的元素，存在即计数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
