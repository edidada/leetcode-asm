# 3546. Equal Sum Grid Partition I（GAS 版）

[LeetCode](https://leetcode.com/problems/equal-sum-grid-partition-i/)

## 思路

若网格总和为奇数，直接返回 `false`。

否则分别枚举：

- 水平切线：逐行累加，如果累加和等于总和的一半且当前行不是最后一行，返回 `true`；
- 竖直切线：逐列累加，如果累加和等于总和的一半且当前列不是最后一列，返回 `true`。

只需维护一个运行中的累加和，不需要完整的二维前缀和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
