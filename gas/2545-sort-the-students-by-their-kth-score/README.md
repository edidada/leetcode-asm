# 2545. Sort the Students by Their Kth Score（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-the-students-by-their-kth-score/)

## 思路

把每行的指针收集起来，按第 k 列分数做降序插入排序，返回重排后的行指针数组与列大小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m^2)
- 空间：O(m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
