# 457. Circular Array Loop

[LeetCode](https://leetcode.com/problems/circular-array-loop/)

## 思路

对每个起点按 `next = (i + nums[i]) mod n` 前进，且只允许与起点同号的元素（正负混合不构成环）；途中出现自环（`next == i`）即失败，回到起点且步数大于 1 则存在合法环。下标用带符号取模处理负数。

## 复杂度

- 时间：O(n²) 最坏
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
