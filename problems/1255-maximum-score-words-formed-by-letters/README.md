# 1255. Maximum Score Words Formed by Letters

[LeetCode](https://leetcode.com/problems/maximum-score-words-formed-by-letters/)

## 思路

先统计可用字母的剩余数量，并把每个单词预处理成「26 个字母的用量 + 该词得分」。

然后 DFS 枚举单词集合：每个单词要么不用，要么在字母够用时扣除用量、累加得分后继续；叶子处更新最大得分。

## 复杂度

- 时间：O(2^n · 26)，n ≤ 14
- 空间：O(n)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
