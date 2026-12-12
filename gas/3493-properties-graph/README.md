# 3493. Properties Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/properties-graph/)

## 思路

两个节点的交集按“不同整数”计数。先把每一行的属性复制到缓冲区并排序，然后对每一对行用双指针求不同公共值的个数；若个数大于等于 `k`，就在并查集中合并两个节点。最后统计并查集根的数量。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² * m + n * m log m)
- 空间：O(n * m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
