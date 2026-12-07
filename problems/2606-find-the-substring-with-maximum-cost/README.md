# 2606. Find the Substring With Maximum Cost

[LeetCode](https://leetcode.com/problems/find-the-substring-with-maximum-cost/)

## 思路

先为 `'a'..'z'` 建立价值表，默认价值为字母序号，即 `a=1, b=2, ..., z=26`，
再用 `chars` 和 `vals` 覆盖。随后对字符串做 Kadane 最大子段和，当前和变成负数
时归零，因为允许取空子串。

## 复杂度

- 时间：O(|s| + |chars|)
- 空间：O(26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
