# 2810. Faulty Keyboard

[LeetCode](https://leetcode.com/problems/faulty-keyboard/)

## 思路

维护一个输出缓冲区及其长度。普通字符直接追加到末尾；遇到 `'i'` 时双指针原地反转当前缓冲区内容。最后补上字符串结束符并返回静态缓冲区。

## 复杂度

- 时间：O(n²)（每次反转扫描当前长度）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
