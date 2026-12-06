# 1409. Queries on a Permutation With Key

[LeetCode](https://leetcode.com/problems/queries-on-a-permutation-with-key/)

## 思路

用数组保存当前排列 `1..m`。对每个查询值：

1. 从头线性扫描找到它的位置 `p`，把 `p` 写入答案；
2. 把位置 `p` 之前的元素依次右移一位；
3. 把查询值放到数组开头。

结果写入静态缓冲区，并通过 `returnSize` 返回查询数量。

## 复杂度

- 时间：O(q · m)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
