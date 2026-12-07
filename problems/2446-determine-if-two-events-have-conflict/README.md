# 2446. Determine if Two Events Have Conflict

[LeetCode](https://leetcode.com/problems/determine-if-two-events-have-conflict/)

## 思路

把 `"HH:MM"` 格式的时间转换成分钟数，得到两个闭区间。若 `start1 <= end2` 且 `start2 <= end1`，则两个事件冲突。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
