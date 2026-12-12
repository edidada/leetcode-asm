# 39. Combination Sum

[LeetCode](https://leetcode.com/problems/combination-sum/)

## 思路

回溯 DFS(start, rem, depth)：从 start 起枚举候选数（可重复选同一个），候选数比剩余值大就跳过（候选未排序，不能提前 break），rem 归零时把路径拷进静态缓冲 cs_buf 并记列宽。

## 复杂度

- 时间 O(答案数 · 深度)，空间 O(深度)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
