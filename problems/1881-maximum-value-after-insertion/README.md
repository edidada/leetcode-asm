# 1881. Maximum Value after Insertion

[LeetCode](https://leetcode.com/problems/maximum-value-after-insertion/)

## 思路

分正负两种情况：

- 正数：为了让数值最大，应把 `x` 插到第一个比它小的数字之前；如果都不比它小，
  就追加到末尾。
- 负数：数值大小与绝对值相反，应让绝对值尽量小，因此把 `x` 插到第一个比它大的
  数字之前；如果都不比它大，就追加到末尾。

扫描得到插入位置后，把原字符串拆成两段复制到静态缓冲区中。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
