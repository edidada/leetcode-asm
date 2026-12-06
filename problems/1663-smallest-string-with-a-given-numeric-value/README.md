# 1663. Smallest String With A Given Numeric Value

[LeetCode](https://leetcode.com/problems/smallest-string-with-a-given-numeric-value/)

## 思路

字典序最小意味着前面的字符尽可能小。先给所有位置填 `'a'`，共消耗
`n`。剩余值 `k - n` 从字符串末尾开始尽量替换成 `'z'`，每个 `'z'`
多消耗 25。最后剩下的不足 25 的部分放在最后一个未替换的位置上。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
