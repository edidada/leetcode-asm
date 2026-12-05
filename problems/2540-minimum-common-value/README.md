# 2540. Minimum Common Value

[LeetCode](https://leetcode.com/problems/minimum-common-value/)

## 思路

两个数组都已升序排列，使用双指针：较小的一侧向前移动；相等时即得到最小公共值。任一指针越界说明没有公共元素，返回 `-1`。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
