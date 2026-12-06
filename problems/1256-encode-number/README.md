# 1256. Encode Number

[LeetCode](https://leetcode.com/problems/encode-number/)

## 思路

观察编码规律：`num` 的编码等于 `num + 1` 的二进制表示去掉最高位的 `1`。
先找到 `num + 1` 的最高位，再从下一位开始逐位写入静态字符串缓冲区。
`num = 0` 时 `num + 1` 只有最高位，结果为空字符串。

## 复杂度

- 时间：O(log num)
- 空间：O(log num)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
