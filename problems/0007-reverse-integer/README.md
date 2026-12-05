# 7. Reverse Integer

[LeetCode](https://leetcode.com/problems/reverse-integer/)

## 思路

用 64 位累加器反转十进制数字，再检查结果是否落在 int32 范围内，溢出返回 0。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
