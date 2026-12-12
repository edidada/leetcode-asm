# 3668. Restore Finishing Order

[LeetCode](https://leetcode.com/problems/restore-finishing-order/)

## 思路

按 `order` 的顺序扫描，对每个 ID 在 `friends` 中做一次线性查找（`friends` 长度不超过 8），命中就追加到结果数组。

## 复杂度

- 时间：O(n · |friends|)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
