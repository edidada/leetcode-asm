# 2743. Count Substrings Without Repeating Character

[LeetCode](https://leetcode.com/problems/count-substrings-without-repeating-character/)

## 思路

维护一个不含重复字符的滑动窗口。记录每个字符上一次出现的位置，右端加入新字符时，把左端移动到 `max(left, last[ch] + 1)`，此时以右端结尾的合法子串共有 `right - left + 1` 个，累加即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 128 个字符的位置表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
