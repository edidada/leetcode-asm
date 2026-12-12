# 2500. Delete Greatest Value in Each Row（GAS 版）

[LeetCode](https://leetcode.com/problems/delete-greatest-value-in-each-row/)

## 思路

每轮删除相当于取每行当前最大值；先把每行降序排好，于是第 j 轮的最大值就是各行的第 j 个元素。逐列求各行最大值并累加即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
