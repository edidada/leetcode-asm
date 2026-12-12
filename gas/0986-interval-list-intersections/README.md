# 986. Interval List Intersections（GAS 版）

[LeetCode](https://leetcode.com/problems/interval-list-intersections/)

## 思路

两个区间列表都按左端点有序，用双指针扫。每轮交集为 `[max(a0,b0), min(a1,b1)]`，若左端不大于右端就记录；随后把右端点更小的那个列表指针前移，因为它的区间不可能再和后面的区间相交。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m+n)
- 空间：O(m+n)（结果数组）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。