# 3191. Minimum Operations to Make Binary Array Elements Equal to One I

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-binary-array-elements-equal-to-one-i/)

## 思路

每次操作翻转连续 3 个元素。从左往右扫描，遇到 0 就必须翻转当前位置开始的窗口，否则这个 0 之后再也无法被覆盖。最后检查尾部是否仍为 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
