# 1957. Delete Characters to Make Fancy String

[LeetCode](https://leetcode.com/problems/delete-characters-to-make-fancy-string/)

## 思路

顺序扫描并写入结果缓冲区。若当前字符与结果末尾两个字符都相同，
说明会出现连续三个相同字符，跳过它；否则正常写入。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态输出缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
