# 3649. Number of Perfect Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-perfect-pairs/)

## 思路

题目给出的两个绝对值条件可以化简为：把两个数按大小记为 `a <= b`，则 `(i, j)` 是 perfect pair 当且仅当

```
b <= 2a
```

本题接口传入的是二维点集，因此先把每个点映射为 `v = max(|x|, |y|)`，再对 `v` 套用上述等价条件。

把所有 `v` 排序后，用双指针统计满足 `v[j] <= 2 * v[i]` 的 `j` 个数：随着 `i` 增大，`2 * v[i]` 单调不减，右指针只需单向前进。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
