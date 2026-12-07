# 2340. Minimum Adjacent Swaps to Make a Valid Array

[LeetCode](https://leetcode.com/problems/minimum-adjacent-swaps-to-make-a-valid-array/)

## 思路

有效数组要求最小值在位置 0、最大值在位置 `n-1`。相同元素任选其一，因此取最左边的最小值和最右边的最大值。

一次扫描记录这两个下标 `i`、`j`：

- `i < j`：最小值需要 `i` 次交换到最左，最大值需要 `n-1-j` 次交换到最右，互不影响；
- `i > j`：把最小值向左移动时最大值会被顺带右移一位，所以总次数减 1；
- `i == j`：只有一个元素（或全部相等），已经有效。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
