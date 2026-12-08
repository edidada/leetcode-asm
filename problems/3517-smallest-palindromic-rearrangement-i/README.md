# 3517. Smallest Palindromic Rearrangement I

[LeetCode](https://leetcode.com/problems/smallest-palindromic-rearrangement-i/)

## 思路

统计每个字符的出现次数：

1. 若出现奇数次的字符超过 1 个，则不存在回文排列，返回空串；
2. 否则把每个字符的一半按字典序从小到大放入前半部分；
3. 若存在奇数字符，把它放在中心；
4. 把前半部分翻转后拼到后面，得到字典序最小的回文串。

## 复杂度

- 时间：O(n + 26)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
