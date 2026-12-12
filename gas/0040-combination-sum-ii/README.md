# 40. Combination Sum II

[LeetCode](https://leetcode.com/problems/combination-sum-ii/)

## 思路

先把候选数组复制一份并插入排序，然后 DFS：每层从 start 往后选，每个数只能用一次；同一层里若当前值和前一个相同就跳过，避免重复组合；因为数组已排序，值大于剩余目标时可以提前结束本层。

## 复杂度

- 时间 O(2^n)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
