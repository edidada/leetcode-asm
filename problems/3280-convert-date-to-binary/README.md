# 3280. Convert Date to Binary

[LeetCode](https://leetcode.com/problems/convert-date-to-binary/)

## 思路

按固定位置解析出年、月、日三个整数，分别转换为不带前导零的二进制字符串，
中间用 `-` 连接，写入静态缓冲区。

## 复杂度

- 时间：O(log year)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
