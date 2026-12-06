# 2109. Adding Spaces to a String

[LeetCode](https://leetcode.com/problems/adding-spaces-to-a-string/)

## 思路

同时遍历原字符串与 `spaces`。输出下标等于下一个待插入位置时先写入空格，再复制当前字符。最后补 `'\0'`，返回静态缓冲区。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)（返回字符串）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
