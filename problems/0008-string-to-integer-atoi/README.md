# 8. String to Integer (atoi)

[LeetCode](https://leetcode.com/problems/string-to-integer-atoi/)

## 思路

先跳过前导空格，读一个可选符号，然后逐位累加到 64 位寄存器（`imul` + `add`），遇到非数字立即停止；没有读到数字返回 0。

一旦累计值超过 2^31 就按符号钳制：正数到 `INT_MAX`，负数到 `INT_MIN`（这样 `-2147483648` 恰好能取到，`-2147483649` 也被钳到 `INT_MIN`），收尾时正数再补一次 `INT_MAX` 检查。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
