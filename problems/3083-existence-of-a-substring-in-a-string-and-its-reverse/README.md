# 3083. Existence of a Substring in a String and Its Reverse

[LeetCode](https://leetcode.com/problems/existence-of-a-substring-in-a-string-and-its-reverse/)

## 思路

建立一个 26 x 26 的布尔表，记录所有长度为 2 的子串。遍历字符串时先记录当前子串，再检查它的反转是否已经出现；若出现则说明条件成立。长度为 1 的字符串没有长度 2 的子串，返回 false。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
