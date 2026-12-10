# 767. Reorganize String

[LeetCode](https://leetcode.com/problems/reorganize-string/)

## 思路

先统计 26 个字母的频次，最大频次超过 `(n+1)/2` 直接返回空串。否则按频次降序排列字母，依次填到偶数下标 0、2、4…，越界后从奇数下标 1 继续隔位填，这样相同字母永远不相邻。

## 复杂度

- 时间：O(n + 26²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。