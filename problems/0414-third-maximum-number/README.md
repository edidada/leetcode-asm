# 414. Third Maximum Number

[LeetCode](https://leetcode.com/problems/third-maximum-number/)

## 思路

维护前三大且互不相同的值，不足三个时返回最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
