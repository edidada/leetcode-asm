# 1309. Decrypt String from Alphabet to Integer Mapping

[LeetCode](https://leetcode.com/problems/decrypt-string-from-alphabet-to-integer-mapping/)

## 思路

顺序扫描字符串：若后面第三个字符是 `#`，则当前两位数字组成 `10..26` 的编码，否则当前一位数字组成 `1..9` 的编码。把编码加上 `'a' - 1` 得到字母，写入静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态输出缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
