program fixed_length
    implicit none

    character :: initial
    character(len=6) :: word
    character(len=*), parameter :: longer_word = 'Fortran'

    initial = 'A'
    word = 'Ada'
    print '(a)', 'Initial = ' // initial
    print '(a)', 'Padded = [' // word // ']'
    print '(a,i0)', 'LEN = ', len(word)
    print '(a,i0)', 'LEN_TRIM = ', len_trim(word)

    word = longer_word(:len(word))
    print '(a)', 'Prefix = [' // word // ']'
end program fixed_length
