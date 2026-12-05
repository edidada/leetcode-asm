# 3019. Number of Changing Keys

[LeetCode](https://leetcode.com/problems/number-of-changing-keys/)

## 思路

遍历相邻字符，先把字母统一转成小写再比较；若不同则计数加一。大小写差异不算更换按键。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
