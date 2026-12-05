# 66. Plus One

[LeetCode](https://leetcode.com/problems/plus-one/)

## 思路

复制数字到静态缓冲区，从末位加一并处理连续进位；全 9 时长度加一。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
