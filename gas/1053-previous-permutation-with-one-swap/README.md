# 1053. Previous Permutation With One Swap（GAS 版）

[LeetCode](https://leetcode.com/problems/previous-permutation-with-one-swap/)

## 思路

求字典序上的「上一个排列」，只需要一次交换：

1. 从右往左找到第一个 `a[i] > a[i+1]` 的位置 `i`；找不到说明已经是最小排列，原样返回。
2. 在 `i` 右边从右往左找第一个 `a[j] < a[i]`；若左侧还有与 `a[j]` 相等的值，取最左边那个（保证交换后字典序最大）。
3. 交换 `a[i]` 与 `a[j]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（返回副本）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。