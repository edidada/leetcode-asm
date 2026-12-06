# 2182. Construct String With Repeat Limit

[LeetCode](https://leetcode.com/problems/construct-string-with-repeat-limit/)

## 思路

统计 26 个小写字母的出现次数。为了得到字典序最大的字符串，每一步都尽量选择当前还能使用的最大的字母：

- 如果这个字母与上一个字母不同，或者当前连续长度还没达到 `repeatLimit`，就直接使用它；
- 否则跳过它，选择下一个更大的可用字母，使用后连续长度重置为 1；
- 若找不到任何可用字母则结束。

## 复杂度

- 时间：O(26 * |s|)
- 空间：O(|s|)（结果字符串）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
