# 1894. Find the Student that Will Replace the Chalk

[LeetCode](https://leetcode.com/problems/find-the-student-that-will-replace-the-chalk/)

## 思路

每一轮所有学生消耗的粉笔总数固定，记为 `total`。因此可以先把 `k` 对 `total`
取模，去掉完整的轮次。剩下的粉笔量再按学生顺序依次扣减，第一个粉笔需求量大于
剩余量的学生就是需要补充粉笔的人。

总消耗可能超过 32 位整数范围，使用 64 位累加和取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
