# 143. Reorder List

[LeetCode](https://leetcode.com/problems/reorder-list/)

## 思路

快慢指针找中点、断开并反转后半段、两段交替拼接。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
