# 3732. Maximum Product of Three Elements After One Replacement

[LeetCode](https://leetcode.com/problems/maximum-product-of-three-elements-after-one-replacement/)

## 思路

替换值可以取 `-100000` 或 `100000`，符号能自由选择，所以只要让另外两个元素的乘积绝对值最大即可：取 `|nums|` 最大的两个数相乘，再乘 `100000`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
