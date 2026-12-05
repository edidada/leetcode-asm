# 1784. Check if Binary String Has at Most One Segment of Ones

[LeetCode](https://leetcode.com/problems/check-if-binary-string-has-at-most-one-segment-of-ones/)

## 思路

扫描字符串，统计 `0 -> 1` 跳变出现的次数，即连续 1 的段数。用一个标志记录
当前是否已经在 1 的段中，遇到 `0` 就清除标志。最终段数不超过 1 时返回真。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
