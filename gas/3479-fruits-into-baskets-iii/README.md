# 3479. Fruits Into Baskets III（GAS 版）

[LeetCode](https://leetcode.com/problems/fruits-into-baskets-iii/)

## 思路

按顺序处理每个水果，需要找到编号最小且容量足够的空篮子。

用一棵维护区间最大值的线段树：从根开始，若左子树最大值足够就进入左子树，否则进入右子树。这样能在 O(log n) 内找到最左侧可行篮子。选中后把该叶子置 0，并向上更新最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
