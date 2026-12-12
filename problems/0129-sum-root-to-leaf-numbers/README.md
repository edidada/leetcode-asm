# 129. Sum Root to Leaf Numbers

[LeetCode](https://leetcode.com/problems/sum-root-to-leaf-numbers/)

## 思路

DFS 自上而下累加 val*10+node->val，走到叶子时把当前数累加进总和。

## 复杂度

- 时间 O(n)，空间 O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
