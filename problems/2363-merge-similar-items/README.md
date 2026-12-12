# 2363. Merge Similar Items

[LeetCode](https://leetcode.com/problems/merge-similar-items/)

## 思路

值域不超过 1000，用按值索引的累加数组和存在标记，把两个数组的权重相加，再按值升序输出 `[value, weightSum]`。

## 复杂度

- 时间：O(V + n)
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
