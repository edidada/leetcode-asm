# 1700. Number of Students Unable to Eat Lunch

[LeetCode](https://leetcode.com/problems/number-of-students-unable-to-eat-lunch/)

## 思路

学生按环形队列轮转，等价于：只要队列中仍有人喜欢当前三明治，就一定能把它消耗掉。因此先统计喜欢 0 和喜欢 1 的学生人数，再按三明治栈顶顺序依次消耗对应人数；当栈顶三明治对应的学生人数为 0 时，剩余学生都无法吃到午餐。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
