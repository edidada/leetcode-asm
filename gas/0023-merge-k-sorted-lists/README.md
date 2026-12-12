# 23. Merge k Sorted Lists

[LeetCode](https://leetcode.com/problems/merge-k-sorted-lists/)

## 思路

分治归并：每轮把相邻两条链表两两合并（节点原地复用），奇数条时把最后一条移到一半位置，O(log k) 轮。merge2 用哑尾指针逐个接链。

## 复杂度

- 时间 O(N log k)，空间 O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
