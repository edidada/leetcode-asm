# 2414. Length of the Longest Alphabetical Continuous Substring

[LeetCode](https://leetcode.com/problems/length-of-the-longest-alphabetical-continuous-substring/)

## 思路

顺序扫描字符串：若当前字符恰好等于前一个字符加一，则当前连续长度加一；否则重置为 1。全程维护最大长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
