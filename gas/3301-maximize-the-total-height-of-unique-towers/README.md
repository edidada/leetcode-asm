# 3301. Maximize the Total Height of Unique Towers（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-the-total-height-of-unique-towers/)

## 思路

把所有上限按降序排序，然后从高到低贪心：每座塔的高度取 `min(上限, 上一座塔高度 - 1)`。
如果某座塔的高度变成非正数，说明无法构造严格递减的高度序列，返回 -1。
排序使用原地堆排序，因此不需要库函数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（输入副本）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
