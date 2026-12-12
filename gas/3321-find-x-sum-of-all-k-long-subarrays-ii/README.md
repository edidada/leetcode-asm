# 3321. Find X-Sum of All K-Long Subarrays II（GAS 版）

[LeetCode](https://leetcode.com/problems/find-x-sum-of-all-k-long-subarrays-ii/)

## 思路

滑动窗口内需要按 `(出现次数, 数值)` 取前 `x` 个不同的值求和。
把每个不同的值表示成 `key = (freq << 32) | value`，用 Treap 维护这个有序集合；
每个结点额外维护子树结点数和 `sum(value * freq)`。

- 窗口滑动时，删除旧值的 key、插入新 key；
- 查询时从根开始，优先取右子树，再取当前结点，最后进入左子树，
  累加整棵右子树的 sum。

坐标压缩后每个不同的值对应唯一结点，因此不需要动态分配。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
