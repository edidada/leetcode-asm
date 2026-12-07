# 91. Decode Ways

[LeetCode](https://leetcode.com/problems/decode-ways/)

## 思路

滚动 DP：当前前缀的解法数由“单独成码”和“与前一字符组成两位数”两部分累加。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
