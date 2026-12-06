# 2325. Decode the Message

[LeetCode](https://leetcode.com/problems/decode-the-message/)

## 思路

遍历 `key`，按字母第一次出现的顺序建立替换表：第 1 个新字母映射为 `a`，第 2 个映射为 `b`，以此类推。然后逐字符解码 `message`，空格保持不变，结果写入静态缓冲区。

## 复杂度

- 时间：O(|key| + |message|)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
