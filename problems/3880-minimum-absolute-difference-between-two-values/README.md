# 3880. Minimum Absolute Difference Between Two Values

[LeetCode](https://leetcode.com/problems/minimum-absolute-difference-between-two-values/)

## 思路

顺序扫描，只保留最近一次出现的 1 与 2 的下标；每遇到新位置就用它与对侧最近下标算距离并更新最小值，最终没有合法对时返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
