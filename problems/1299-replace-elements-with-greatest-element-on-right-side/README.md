# 1299. Replace Elements with Greatest Element on Right Side

[LeetCode](https://leetcode.com/problems/replace-elements-with-greatest-element-on-right-side/)

## 思路

从右向左遍历，维护当前位置右侧的最大值 `max_right`（初始为 -1）。先把当前元素替换成 `max_right`，再用原值更新 `max_right`。原地修改并返回原数组。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
