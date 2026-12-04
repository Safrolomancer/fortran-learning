program scientific_calculator
    use iso_fortran_env, only: iostat_eor, real64
    use ieee_arithmetic, only: ieee_is_finite, ieee_quiet_nan, ieee_value
    implicit none

    character(len=17) :: operation
    real(real64) :: left, right, answer
    integer :: status

    print '(a)', 'Enter an operation (+, -, *, /, sqrt, log):'
    read (*, '(a)', advance='no', iostat=status) operation
    if (status == 0) error stop 'Use at most 16 characters for the operation.'
    if (status /= iostat_eor) error stop 'Expected an operation.'
    operation = adjustl(operation)

    select case (operation)
    case ('+', '-', '*', '/')
        left = read_operand('Enter the first operand:')
        right = read_operand('Enter the second operand:')
        select case (operation)
        case ('+')
            answer = left + right
        case ('-')
            answer = left - right
        case ('*')
            answer = left * right
        case ('/')
            if (abs(right) <= 0.0_real64) error stop 'Division by zero.'
            answer = left / right
        end select
    case ('sqrt')
        left = read_operand('Enter the operand:')
        if (left < 0.0_real64) error stop 'Square root requires a nonnegative operand.'
        answer = sqrt(left)
    case ('log')
        left = read_operand('Enter the operand:')
        if (left <= 0.0_real64) error stop 'Logarithm requires a positive operand.'
        answer = log(left)
    case default
        error stop 'Unknown operation.'
    end select

    if (.not. ieee_is_finite(answer)) error stop 'Result is outside the finite range.'
    print '(a,es16.8)', 'Result: ', answer

contains

    real(real64) function read_operand(prompt) result(value)
        character(len=*), intent(in) :: prompt
        integer :: read_status

        value = ieee_value(0.0_real64, ieee_quiet_nan)
        print '(a)', prompt
        read (*, *, iostat=read_status) value
        if (read_status /= 0) error stop 'Expected a finite operand.'
        if (.not. ieee_is_finite(value)) error stop 'Expected a finite operand.'
    end function read_operand
end program scientific_calculator
