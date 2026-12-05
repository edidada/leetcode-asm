# 2119. A Number After a Double Reversal

[LeetCode](https://leetcode.com/problems/a-number-after-a-double-reversal/)

## 思路

反转两次能还原当且仅当数字不以 0 结尾，或者数字本身就是 0。因为第一次反转会去掉末尾的 0，第二次反转无法恢复。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
