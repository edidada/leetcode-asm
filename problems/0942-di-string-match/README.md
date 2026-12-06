# 942. DI String Match

[LeetCode](https://leetcode.com/problems/di-string-match/)

## 思路

维护当前可用的最小值和最大值：遇到 I 取最小值，遇到 D 取最大值，最后一个数字自然落在中间。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
