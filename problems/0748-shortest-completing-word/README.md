# 748. Shortest Completing Word

[LeetCode](https://leetcode.com/problems/shortest-completing-word/)

## 思路

先从牌照里统计各字母的需求（大小写统一、跳过数字和空格），再对每个候选单词统计字母频次，逐一比较是否满足全部需求；满足时若长度更短就更新答案，保证同样长度时保留最先出现的单词。

## 复杂度

- 时间：O(total chars * 26)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
