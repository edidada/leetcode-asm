# 124. Binary Tree Maximum Path Sum

[LeetCode](https://leetcode.com/problems/binary-tree-maximum-path-sum/)

## 思路

后序递归返回单边最大增益（负值截断为 0），每层用 val+左增益+右增益更新全局最优。

## 复杂度

- 时间 O(n)，空间 O(h)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
