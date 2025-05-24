require "test_helper"
require "bigdecimal"

class InssDiscountTest < ActiveSupport::TestCase
  test "returns zero for zero salary" do
    assert_equal BigDecimal("0"), InssDiscount.calculate(0)
  end

  test "returns zero for negative salary" do
    assert_equal BigDecimal("0"), InssDiscount.calculate(-100)
  end

  test "calculates correctly for salary in first range" do
    # Salary: R$ 1,000.00 (first range)
    # Expected: 1000.00 * 0.075 = 75.00
    expected = BigDecimal("75.00")
    actual = InssDiscount.calculate(BigDecimal("1000.00"))
    assert_equal expected, actual
  end

  test "calculates correctly for salary at first range boundary" do
    # Salary: R$ 1,412.00 (first range boundary)
    # Expected: 1412.00 * 0.075 = 105.90
    expected = BigDecimal("105.90")
    actual = InssDiscount.calculate(BigDecimal("1412.00"))
    assert_equal expected, actual
  end

  test "calculates correctly for salary in second range" do
    # Salary: R$ 2,000.00 (second range)
    # First range: 1412.00 * 0.075 = 105.90
    # Second range: (2000.00 - 1412.00) * 0.09 = 52.92
    # Total: 105.90 + 52.92 = 158.82
    expected = BigDecimal("158.82")
    actual = InssDiscount.calculate(BigDecimal("2000.00"))
    assert_equal expected, actual
  end

  test "calculates correctly for salary in third range" do
    # Salary: R$ 3,500.00 (third range)
    # First range: 1412.00 * 0.075 = 105.90
    # Second range: (2666.68 - 1412.00) * 0.09 = 112.92
    # Third range: (3500.00 - 2666.68) * 0.12 = 100.00
    # Total: 105.90 + 112.92 + 100.00 = 318.82
    expected = BigDecimal("318.82")
    actual = InssDiscount.calculate(BigDecimal("3500.00"))
    assert_equal expected, actual
  end

  test "calculates correctly for salary in fourth range" do
    # Salary: R$ 5,000.00 (fourth range)
    # First range: 1412.00 * 0.075 = 105.90
    # Second range: (2666.68 - 1412.00) * 0.09 = 112.92
    # Third range: (4000.03 - 2666.68) * 0.12 = 160.00
    # Fourth range: (5000.00 - 4000.03) * 0.14 = 140.00
    # Total: 105.90 + 112.92 + 160.00 + 140.00 = 518.82
    expected = BigDecimal("518.82")
    actual = InssDiscount.calculate(BigDecimal("5000.00"))
    assert_equal expected, actual
  end

  test "applies ceiling for salary above maximum limit" do
    # Salary: R$ 10,000.00 (above maximum)
    # Should return the maximum contribution
    expected = BigDecimal("908.85")
    actual = InssDiscount.calculate(BigDecimal("10000.00"))
    assert_equal expected, actual
  end

  test "handles string inputs correctly" do
    # Salary as string: "1000.00"
    expected = BigDecimal("75.00")
    actual = InssDiscount.calculate("1000.00")
    assert_equal expected, actual
  end

  test "handles integer inputs correctly" do
    # Salary as integer: 1000
    expected = BigDecimal("75.00")
    actual = InssDiscount.calculate(1000)
    assert_equal expected, actual
  end
end
