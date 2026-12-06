# 3798. Largest Even Number

[LeetCode](https://leetcode.com/problems/largest-even-number/)

## 思路

偶数必须以 2 结尾，保留到最后一个字符 '2' 的前缀即为最大偶数；没有 '2' 时返回空串。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
