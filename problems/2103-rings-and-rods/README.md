# 2103. Rings and Rods

[LeetCode](https://leetcode.com/problems/rings-and-rods/)

## 思路

杆的编号是 0..9，用一个 10 x 3 的标志数组表示每个杆上出现过哪些颜色。
每两个字符是一组（颜色 + 杆号），置对应标志位；最后统计三个标志都为 1
的杆的数量。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
