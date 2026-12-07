# 3163. String Compression III

[LeetCode](https://leetcode.com/problems/string-compression-iii/)

## 思路

顺序扫描字符串，统计当前字符连续出现的次数。每段最多输出 9 个字符，
因此若连续长度超过 9 就拆成多段，每段输出“数字 + 字符”。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
