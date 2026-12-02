test_that("cranberry_sales has expected structure", {
    expect_named(cranberry_sales, c("year", "state", "state.ANSI", "value", "cv"))
    expect_type(cranberry_sales$year, "integer")
    expect_type(cranberry_sales$value, "double")
    expect_type(cranberry_sales$cv, "double")
    expect_false(anyNA(cranberry_sales$state))
})
