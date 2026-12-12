# 3514. Number of Unique XOR Triplets II（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-unique-xor-triplets-ii/)

## 思路

`nums[i] <= 1500`，所以任意异或结果都小于 2048。先用布尔数组记录所有二元组 `(i, j)`（`i <= j`）的异或值，再用这些值与每个元素异或，记录所有三元组异或值。由于异或可交换，任意三个下标排序后都能用“先二元组再单元素”的方式枚举。

最后统计三元组标记数组中的 1 的个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² + 2048 * n)
- 空间：O(2048)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
