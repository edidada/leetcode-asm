# 1170. Compare Strings by Frequency of the Smallest Character

[LeetCode](https://leetcode.com/problems/compare-strings-by-frequency-of-the-smallest-character/)

## 思路

`f(s)` 定义为 `s` 中最小字符出现的次数：先扫一遍找最小字符，再扫一遍计数。

对每个 `query` 求 `f(query)`，然后统计 `words` 里 `f(word) > f(query)` 的个数。

把 `words` 的 `f` 值排序后二分，即可 O(log n) 得到答案，避免每个查询都重扫全部单词。

## 复杂度

- 时间：O((n+m) · L + m log m + n log m)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。