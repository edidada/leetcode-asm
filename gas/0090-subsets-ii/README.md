# 90. Subsets II

[LeetCode](https://leetcode.com/problems/subsets-ii/)

## 思路

排序 + 回溯去重。先把输入复制到静态数组并做插入排序，然后 DFS：每进入一层就把当前路径写进静态结果缓冲，扩展时若 `i > start` 且 `a[i] == a[i-1]` 则跳过，保证同一层不重复取相同值。结果按字典序递增输出，无需额外排序。

## 复杂度

- 时间 O(n·2^n) 级别或按题目规模（见实现），空间 O(输出规模)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
