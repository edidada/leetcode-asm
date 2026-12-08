# 3216. Lexicographically Smallest String After a Swap

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-a-swap/)

## 思路

要让字典序最小，应尽量让更靠前的位置变小。从左到右找到第一个 `s[i] > s[i+1]` 且两个字符奇偶性相同的位置，交换后返回即可；找不到则不交换。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
