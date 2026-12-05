# 1945. Sum of Digits of String After Convert

[LeetCode](https://leetcode.com/problems/sum-of-digits-of-string-after-convert/)

## 思路

把每个字母替换成它在字母表中的位置（1..26），得到的数字串的数位和
等于各字母位置数位和之和，因此第一次转换可以边扫描边累加。
之后对结果再做 `k-1` 次数位和即可。

## 复杂度

- 时间：O(n + k log S)，S 为第一次转换的结果
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
