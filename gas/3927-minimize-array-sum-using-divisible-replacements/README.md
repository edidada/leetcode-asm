# 3927. Minimize Array Sum Using Divisible Replacements（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-array-sum-using-divisible-replacements/)

## 思路

元素只能被替换成数组中能整除它的值，因此每个位置的答案就是「数组中能整除它的最小值」；双重循环求出后累加为 64 位和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
