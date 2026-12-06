# 2091. Removing Minimum and Maximum From Array

[LeetCode](https://leetcode.com/problems/removing-minimum-and-maximum-from-array/)

## 思路

定位最小值与最大值所在下标，设较左者为 `lo`、较右者为 `hi`。三种删法：

- 全部从左删：`hi + 1`
- 全部从右删：`n - lo`
- 两边各删一部分：`lo + 1 + n - hi`

取三者最小值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
