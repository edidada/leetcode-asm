#ifndef LEETCODE_TEST_UTIL_H
#define LEETCODE_TEST_UTIL_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CHECK(cond)                                                          \
    do {                                                                     \
        if (!(cond)) {                                                       \
            fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, #cond);   \
            exit(EXIT_FAILURE);                                              \
        }                                                                    \
    } while (0)

#define CHECK_EQ_INT(actual, expected)                                       \
    do {                                                                     \
        long long actual_ = (long long)(actual);                              \
        long long expected_ = (long long)(expected);                          \
        if (actual_ != expected_) {                                          \
            fprintf(stderr, "FAIL %s:%d: expected %lld, got %lld\n",          \
                    __FILE__, __LINE__, expected_, actual_);                  \
            exit(EXIT_FAILURE);                                              \
        }                                                                    \
    } while (0)

#define CHECK_EQ_UINT(actual, expected)                                      \
    do {                                                                     \
        unsigned long long actual_ = (unsigned long long)(actual);            \
        unsigned long long expected_ = (unsigned long long)(expected);        \
        if (actual_ != expected_) {                                          \
            fprintf(stderr, "FAIL %s:%d: expected %llu, got %llu\n",          \
                    __FILE__, __LINE__, expected_, actual_);                  \
            exit(EXIT_FAILURE);                                              \
        }                                                                    \
    } while (0)

#define CHECK_STR_EQ(actual, expected)                                       \
    do {                                                                     \
        const char *actual_ = (actual);                                      \
        const char *expected_ = (expected);                                  \
        if (actual_ == NULL || strcmp(actual_, expected_) != 0) {            \
            fprintf(stderr, "FAIL %s:%d: expected \"%s\", got \"%s\"\n",      \
                    __FILE__, __LINE__, expected_,                             \
                    actual_ == NULL ? "(null)" : actual_);                     \
            exit(EXIT_FAILURE);                                              \
        }                                                                    \
    } while (0)

#define CHECK_INT_ARRAY(actual, expected, count)                             \
    do {                                                                     \
        const int *actual_ = (actual);                                       \
        const int *expected_ = (expected);                                   \
        for (int i_ = 0; i_ < (count); ++i_) {                               \
            if (actual_[i_] != expected_[i_]) {                              \
                fprintf(stderr,                                              \
                        "FAIL %s:%d: index %d expected %d, got %d\n",         \
                        __FILE__, __LINE__, i_, expected_[i_], actual_[i_]);  \
                exit(EXIT_FAILURE);                                          \
            }                                                                \
        }                                                                    \
    } while (0)

#endif
