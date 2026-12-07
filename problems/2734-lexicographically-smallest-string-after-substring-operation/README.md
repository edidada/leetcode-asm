# 2734. Lexicographically Smallest String After Substring Operation

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-substring-operation/)

## 思路

找到第一个不是 `'a'` 的字符，从该位置开始把连续的非 `'a'` 字符全部减一，遇到 `'a'` 或字符串结束就停止。这样只进行一次操作且字典序最小。如果整个串都是 `'a'`，把最后一个字符改为 `'z'`。

## 复杂度

- 时间：O(n)
- 空间：O(1)（原地修改）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
