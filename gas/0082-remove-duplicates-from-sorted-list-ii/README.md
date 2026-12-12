# 82. Remove Duplicates from Sorted List II

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-sorted-list-ii/)

## 思路

栈上哑结点 + prev/cur 双指针：发现 cur 与 cur->next 值相同就记住该值，一直跳过整段重复，再让 prev->next 指向段后；否则 prev 前移。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
