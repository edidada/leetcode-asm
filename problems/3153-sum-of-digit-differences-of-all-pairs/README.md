# 3153. Sum of Digit Differences of All Pairs

[LeetCode](https://leetcode.com/problems/sum-of-digit-differences-of-all-pairs/)

## 思路

逐位统计。对于某个十进制位，统计数字 0..9 各自出现的次数，
该位上数字不同的数对数量就是 `sum(cnt[a] * cnt[b])`（a < b），
把所有位的贡献累加即可。

## 复杂度

- 时间：O(10n)
- 空间：O(1)（100 个计数器）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
