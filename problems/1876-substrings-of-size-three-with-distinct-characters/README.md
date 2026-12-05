# 1876. Substrings of Size Three with Distinct Characters

[LeetCode](https://leetcode.com/problems/substrings-of-size-three-with-distinct-characters/)

## 思路

用长度为 3 的滑动窗口遍历字符串。先确认窗口内三个位置都不是结束符，再检查三个
字符两两不同；满足条件就计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
