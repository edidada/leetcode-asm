# 3968. Maximum Manhattan Distance After All Moves（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-manhattan-distance-after-all-moves/)

## 思路

先统计 U/D/L/R 与下划线数量，下划线可以全部补到已经占优的轴上，故答案 = `|U-D| + |L-R| + count(

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：_)`。
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
