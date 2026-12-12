# 79. Word Search

[LeetCode](https://leetcode.com/problems/word-search/)

## 思路

从每个格子出发 DFS：字符对上就原地改成 0 表示已访问，四个方向继续搜，返回时恢复原字符（原字符存在 rbx 里，跨递归保留）。

## 复杂度

- 时间 O(m·n·4^L)，空间 O(L)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
