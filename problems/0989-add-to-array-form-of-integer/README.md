# 989. Add to Array-Form of Integer

[LeetCode](https://leetcode.com/problems/add-to-array-form-of-integer/)

## 思路

从最低位开始按十进制逐位相加并维护进位，`k` 也用不断除以 10 的方式逐位取出，最后把结果区间返回。

## 复杂度

- 时间：O(n + log k)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
