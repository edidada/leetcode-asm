# 915. Partition Array into Disjoint Intervals（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-into-disjoint-intervals/)

## 思路

先预处理从右往左的后缀最小值，再从左往右维护前缀最大值；第一个满足“前缀最大值 ≤ 右侧后缀最小值”的位置就是最小左区间长度。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
