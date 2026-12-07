# 390. Elimination Game

[LeetCode](https://leetcode.com/problems/elimination-game/)

## 思路

递推：`f(1)=1`，`f(n)=2*(1+n/2-f(n/2))`。n=9 时从左删得到 2,4,6,8，第二次反向删除等价于规模减半的子问题。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
