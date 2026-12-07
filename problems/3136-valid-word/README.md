# 3136. Valid Word

[LeetCode](https://leetcode.com/problems/valid-word/)

## 思路

遍历单词，同时检查：长度至少为 3；每个字符必须是字母或数字；至少出现一个元音（`a/e/i/o/u`，不区分大小写）和至少一个辅音（字母中除元音外的字符）。任一条件不满足返回 `false`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
