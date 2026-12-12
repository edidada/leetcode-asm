# 944. Delete Columns to Make Sorted

[LeetCode](https://leetcode.com/problems/delete-columns-to-make-sorted/)

## 思路

逐列扫描相邻两行：只要出现 `strs[r][c] < strs[r-1][c]`，该列即为逆序，必须删除，计数加一后跳到下一列。

## 复杂度

- 时间：O(n·m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
