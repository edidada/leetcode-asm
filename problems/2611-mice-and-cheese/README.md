# 2611. Mice and Cheese

[LeetCode](https://leetcode.com/problems/mice-and-cheese/)

## 思路

先假设所有老鼠都吃第二块奶酪，答案为 `sum(reward2)`。把每只老鼠换成第一块奶酪的收益差 `reward1[i] - reward2[i]` 排序，选最大的 `k` 个差值加上即可。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
