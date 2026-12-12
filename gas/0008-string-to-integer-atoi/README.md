# 8. String to Integer (atoi)（GAS 版）

[LeetCode](https://leetcode.com/problems/string-to-integer-atoi/)

## 思路

跳过前导空格，读一个可选符号，然后逐位累加到 64 位寄存器；遇到非数字停止，没读到数字返回 0。累计值一旦超过 `2^31` 就按符号钳制，收尾时正数再补一次 `INT_MAX` 检查。

## GAS 要点

- 字符判断统一用 ASCII 数值（32 / 43 / 45 / 48），避免 `' '` 这类字符常量在汇编器间的差异。
- `cmpq $2147483647, %rax` 直接比较 32 位上限的立即数；负数分支 `negq` 后取 `%eax` 自然得到 `INT_MIN`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（与 NASM 版共用）
