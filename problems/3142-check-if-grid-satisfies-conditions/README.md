# 3142. Check if Grid Satisfies Conditions

[LeetCode](https://leetcode.com/problems/check-if-grid-satisfies-conditions/)

## 思路

按题意直接检查每个格子：若存在下方格子则必须相等；若存在右方格子则必须不等。
任意一处不满足就返回 false。

## 复杂度

- 时间：O(mn)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
