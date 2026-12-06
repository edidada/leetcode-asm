# 459. Repeated Substring Pattern

[LeetCode](https://leetcode.com/problems/repeated-substring-pattern/)

## 思路

枚举长度 l 并检查 n 能被 l 整除且对所有 i 满足 s[i] == s[i-l]。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
