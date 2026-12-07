# 3039. Apply Operations to Make String Empty

[LeetCode](https://leetcode.com/problems/apply-operations-to-make-string-empty/)

## 思路

每轮删除每种字符当前最靠前的一次出现。最后一轮之前，出现次数小于最大频次的字符已经全部消失；出现次数等于最大频次的字符各剩下最后一次出现。按原字符串顺序收集这些位置即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
