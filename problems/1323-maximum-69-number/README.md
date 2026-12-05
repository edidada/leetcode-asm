# 1323. Maximum 69 Number

[LeetCode](https://leetcode.com/problems/maximum-69-number/)

## 思路

要使结果最大，应把最高位的 `6` 变成 `9`。先逐位分解数字，再从低位到高位扫描，记录每个 `6` 对应的 `3 * 10^i`，最后记录的值就是最高位 `6` 需要增加的量，加到原数上即可。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)（栈上暂存各位数字）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
