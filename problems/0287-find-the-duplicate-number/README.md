# 287. Find the Duplicate Number

[LeetCode](https://leetcode.com/problems/find-the-duplicate-number/)

## 思路

把数组当作链表（i -> nums[i]）用 Floyd 判环，相遇后从头同步前进找到环入口。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
