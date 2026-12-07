# 3090. Maximum Length Substring With Two Occurrences

[LeetCode](https://leetcode.com/problems/maximum-length-substring-with-two-occurrences/)

## 思路

维护一个滑动窗口和每个字符的出现次数。右端点不断右移，若某个字符出现次数超过 2，就移动左端点直到窗口合法。过程中记录窗口的最大长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个计数器）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
