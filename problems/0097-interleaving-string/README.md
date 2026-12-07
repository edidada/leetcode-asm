# 97. Interleaving String

[LeetCode](https://leetcode.com/problems/interleaving-string/)

## 思路

先校验长度，再用一维滚动布尔 DP：当前格只能来自 s1 的上方或 s2 的左方。

## 复杂度

- 时间：O(n*m)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
