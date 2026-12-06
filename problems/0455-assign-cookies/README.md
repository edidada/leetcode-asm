# 455. Assign Cookies

[LeetCode](https://leetcode.com/problems/assign-cookies/)

## 思路

两个数组升序排序后双指针贪心匹配，能满足就同时前进。

## 复杂度

- 时间：O(n log n + m log m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
