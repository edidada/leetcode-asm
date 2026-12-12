# 38. Count and Say（GAS 版）

[LeetCode](https://leetcode.com/problems/count-and-say/)

## 思路

从 `"1"` 开始做 `n-1` 轮：统计连续相同字符个数（只会是 1~3 的一位数字），把「个数 + 字符」写进另一个缓冲区，然后交换读写指针。

## GAS 要点

- 两个 4608 字节缓冲放 `.bss`，`leaq cs_a(%rip), %r12` 取地址，轮次之间只交换寄存器，不拷贝字符串。
- 读下一个字符用 `movzbl 1(%r12,%r8), %edx`，把「基址 + 索引 + 位移」写在一起。

## 复杂度

- 时间：O(总输出长度)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含 n=30 长度校验，与 NASM 版共用）
