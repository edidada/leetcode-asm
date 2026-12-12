# 3551. Minimum Swaps to Sort by Digit Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-sort-by-digit-sum/)

## 思路

先计算每个元素的数位和，再按下标数组按 `(数位和, 数值)` 排序。

排序后的下标数组定义了一个置换：位置 `i` 期望放入原下标 `idx[i]`。把这个置换分解为若干个循环，长度为 `L` 的循环需要 `L - 1` 次交换，因此答案是所有循环的 `(长度 - 1)` 之和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
