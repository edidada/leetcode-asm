# 2946. Matrix Similarity After Cyclic Shifts

[LeetCode](https://leetcode.com/problems/matrix-similarity-after-cyclic-shifts/)

## 思路

把每一行看作循环数组，右移 `k` 位后第 `j` 列来自原来的 `(j + k) % m` 列。逐行逐列比较，全部相等则返回 `true`。`k` 先对列数取模。

## 复杂度

- 时间：O(matSize × matColSize)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
