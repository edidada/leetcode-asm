# 3300. Minimum Element After Replacement With Digit Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-element-after-replacement-with-digit-sum/)

## 思路

对数组中的每个元素循环取模求出各位数字之和，过程中记录最小的那个和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · log M)，M 为元素最大值
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
