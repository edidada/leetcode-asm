# 3443. Maximum Manhattan Distance After K Changes（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-manhattan-distance-after-k-changes/)

## 思路

枚举四个目标象限，并扫描每个前缀。若当前前缀中已经朝向目标象限的移动数为 `pos`，反方向的为 `neg`，则最多用 `k` 次修改把 `min(k, neg)` 个反方向变为正方向，距离为 `pos - neg + 2 * min(k, neg)`。对所有前缀和目标象限取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
