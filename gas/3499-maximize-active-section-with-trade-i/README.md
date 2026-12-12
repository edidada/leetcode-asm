# 3499. Maximize Active Section with Trade I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-active-section-with-trade-i/)

## 思路

把字符串首尾各补一个 `1` 后，一次交换相当于选择某个 `1` 段，把它变成 `0`，再把合并后的 `0` 段整体变成 `1`。净效果是把该 `1` 段两侧的两个 `0` 段变成 `1`，增益为两段 `0` 的长度之和。

因此答案为“原本的 1 的总数”加上“相邻两个 0 段长度和的最大值”。用一次线性扫描按连续段统计即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
