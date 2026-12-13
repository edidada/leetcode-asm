# 508. Most Frequent Subtree Sum

[LeetCode](https://leetcode.com/problems/most-frequent-subtree-sum/)

## 思路

后序遍历递归求每个节点的子树和并写入数组，然后两重扫描统计每种和的出现次数，取最大频次；再扫一遍把首次出现且频次等于最大值的和收集到结果（先查前面是否出现过以去重）。

## 复杂度

- 时间：O(n²)
- 空间：O(n) 静态数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
