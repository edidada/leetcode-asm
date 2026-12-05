# 744. Find Smallest Letter Greater Than Target

[LeetCode](https://leetcode.com/problems/find-smallest-letter-greater-than-target/)

## 思路

二分查找第一个严格大于 target 的字符，找不到则回绕到 letters[0]。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
