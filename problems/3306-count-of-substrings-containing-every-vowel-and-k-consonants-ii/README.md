# 3306. Count of Substrings Containing Every Vowel and K Consonants II

[LeetCode](https://leetcode.com/problems/count-of-substrings-containing-every-vowel-and-k-consonants-ii/)

## 思路

与 3305 完全相同的 O(n) 滑动窗口：
答案 = `atMost(k) - atMost(k-1)`，其中 `atMost(t)` 统计元音齐全且辅音数不超过 `t`
的子串。窗口内维护辅音数与每个元音最后出现的位置，合法左端点范围为
`[l, min(last)]`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
