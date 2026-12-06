# 1717. Maximum Score From Removing Substrings

[LeetCode](https://leetcode.com/problems/maximum-score-from-removing-substrings/)

## 思路

删除 `"ab"` 和 `"ba"` 的顺序会影响结果，因此采用贪心：

1. 如果 `x >= y`，先尽量删除 `"ab"`，否则先删除 `"ba"`；
2. 用栈扫描字符串，栈顶和当前字符能组成目标子串时弹出并累加收益；
3. 在剩余字符上再删除另一种子串。

先处理收益更高的组合可以避免把字符浪费在低收益的匹配上。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
