# 4125. Find the Mirror Exception

[LeetCode](https://leetcode.com/problems/find-the-mirror-exception/)

## 思路

把每个数的十进制位反转（前导零自然被去掉），再在数组里查找反转后的值，找不到就返回原数；全部都能找到则返回 -1。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
