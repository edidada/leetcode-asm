# 1858. Longest Word With All Prefixes

[LeetCode](https://leetcode.com/problems/longest-word-with-all-prefixes/)

## 思路

先把所有单词按长度升序、长度相同时按字典序升序排序。按这个顺序扫描时，
长度更短的前缀一定已经处理过。长度 1 的单词天然合法；对更长的单词，只需检查
去掉最后一个字符得到的前缀是否存在且已被标记为合法。排序后相同长度的单词连续，
因此可用二分找到对应长度的区间并在其中匹配前缀。

最终选择最长的合法单词；长度相同时，排序保证了先遇到的字典序更小。

## 复杂度

- 时间：O(n² · L)（插入排序），后续检查为 O(n · L)
- 空间：O(n + L)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
