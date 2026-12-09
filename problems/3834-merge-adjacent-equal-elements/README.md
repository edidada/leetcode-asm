# 3834. Merge Adjacent Equal Elements

[LeetCode](https://leetcode.com/problems/merge-adjacent-equal-elements/)

## 思路

用栈模拟：来一个值就与栈顶反复比较，相等则弹出并把和留在手上继续比，直到不相等再入栈。结果与合并先后顺序无关，且累加值用 64 位。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
