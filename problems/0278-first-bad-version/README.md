# 278. First Bad Version

[LeetCode](https://leetcode.com/problems/first-bad-version/)

## 思路

标准二分查找：靠 `isBadVersion(mid)` 折半收缩区间，坏版本不晚于 mid 时移动右界。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。