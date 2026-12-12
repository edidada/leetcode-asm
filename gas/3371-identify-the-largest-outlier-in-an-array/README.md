# 3371. Identify the Largest Outlier in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/identify-the-largest-outlier-in-an-array/)

## 思路

设数组总和为 `total`。若元素 `x` 是 outlier，则其余元素之和为 `total - x`，其中一个是“和元素” `y`，其余是特殊数字，因此：

`total - x = 2y`

所以 `total - x` 必须为偶数，且 `y = (total - x) / 2` 必须出现在剩余元素中。排序后用二分统计 `y` 的出现次数；当 `y == x` 时，需要至少两个 `x`（一个作 outlier，一个作和元素）。在所有合法候选中取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
