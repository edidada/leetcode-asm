# 95. Unique Binary Search Trees II

[LeetCode](https://leetcode.com/problems/unique-binary-search-trees-ii/)

## 思路

递归枚举根：`b95(lo, hi)` 返回区间 `[lo, hi]` 内能构成的所有 BST 根的指针数组（`malloc`）。`lo > hi` 时返回长度为 1、元素为 `NULL` 的数组，这样父层对左右子树可以统一取值，不必特判空子树。

计数用记忆化 Catalan 表 `c95(n) = Σ c95(i)·c95(n-1-i)`，先算出数组规模 `Catalan(len)` 再一次性 `malloc`，最后双层循环拼出 `len(left) × len(right)` 棵新树。临时数组用完 `free`。

测试校验：返回树种数等于 `Catalan(n)`、每棵树中序恰为 `1..n`、且序列化后互不重复。

## 复杂度

- 时间 O(Catalan(n)·n)，空间 O(Catalan(n)·n) 输出

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
