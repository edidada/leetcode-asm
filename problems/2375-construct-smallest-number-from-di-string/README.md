# 2375. Construct Smallest Number From DI String

[LeetCode](https://leetcode.com/problems/construct-smallest-number-from-di-string/)

## 思路

使用单调栈：

1. 依次把数字 `1, 2, 3, ...` 压入栈；
2. 每当遇到 `'I'` 或字符串结束时，把栈中所有数字弹出并写入结果。

这样连续的 `'D'` 会以逆序输出，而 `'I'` 处保持递增，整体既满足约束又是字典序最小的排列。数字 `1..9` 只有一位，直接转成字符写入静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
