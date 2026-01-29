#include <gtest/gtest.h>

extern int market_core_dummy();

TEST(Smoke, BuildsAndLinks) {
  EXPECT_EQ(market_core_dummy(), 42);
}
