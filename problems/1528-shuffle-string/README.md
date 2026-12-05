# 1528. Shuffle String

[LeetCode](https://leetcode.com/problems/shuffle-string/)

## 思路

创建结果缓冲区，把 s[i] 写到 indices[i] 指定的位置，最后补上字符串结束符。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
