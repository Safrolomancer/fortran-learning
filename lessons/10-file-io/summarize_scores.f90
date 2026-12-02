program summarize_scores
    use iso_fortran_env, only: real64, iostat_end, iostat_eor, error_unit
    use ieee_arithmetic, only: ieee_is_finite
    implicit none

    character(len=*), parameter :: number_characters = '0123456789+-.eEdD'
    character(len=4096) :: input_path, output_path
    character(len=129) :: line
    character(len=256) :: io_message
    character(len=:), allocatable :: id_text, score_text
    real(real64) :: score, total, minimum, maximum
    integer :: input_unit, output_unit, status, separator, count, line_number, id

    if (command_argument_count() /= 2) error stop 'Usage: summarize_scores INPUT.csv OUTPUT.csv'
    call get_command_argument(1, input_path, status=status)
    if (status /= 0 .or. len_trim(input_path) == 0) error stop 'Invalid input path.'
    call get_command_argument(2, output_path, status=status)
    if (status /= 0 .or. len_trim(output_path) == 0) error stop 'Invalid output path.'

    open (newunit=input_unit, file=input_path, status='old', action='read', iostat=status, iomsg=io_message)
    if (status /= 0) error stop 'Could not open input CSV: ' // trim(io_message)
    read (input_unit, '(a)', advance='no', iostat=status) line
    if (status /= iostat_eor) error stop 'Expected header id,score.'
    if (line /= 'id,score') error stop 'Expected header id,score.'

    count = 0
    line_number = 1
    total = 0.0_real64
    minimum = huge(0.0_real64)
    maximum = -huge(0.0_real64)
    do
        read (input_unit, '(a)', advance='no', iostat=status) line
        if (status == iostat_end) exit
        line_number = line_number + 1
        if (status /= iostat_eor) call invalid_row()

        separator = index(line, ',')
        if (separator <= 1) call invalid_row()
        id_text = trim(adjustl(line(:separator - 1)))
        score_text = trim(adjustl(line(separator + 1:)))
        if (len(id_text) == 0 .or. len(score_text) == 0) call invalid_row()
        if (verify(id_text, '0123456789') /= 0 .or. verify(score_text, number_characters) /= 0) call invalid_row()
        read (id_text, *, iostat=status) id
        if (status /= 0) call invalid_row()
        if (id < 1) call invalid_row()
        read (score_text, *, iostat=status) score
        if (status /= 0) call invalid_row()
        if (.not. ieee_is_finite(score)) call invalid_row()
        if (score < 0.0_real64 .or. score > 100.0_real64) call invalid_row()

        count = count + 1
        total = total + score
        minimum = min(minimum, score)
        maximum = max(maximum, score)
    end do
    close (input_unit, iostat=status, iomsg=io_message)
    if (status /= 0) error stop 'Could not close input CSV: ' // trim(io_message)
    if (count == 0) error stop 'Input CSV contains no scores.'

    open (newunit=output_unit, file=output_path, status='new', action='write', iostat=status, iomsg=io_message)
    if (status /= 0) error stop 'Could not create output CSV: ' // trim(io_message)
    write (output_unit, '(a,/,a,i0,3(/,a,f0.3))', iostat=status, iomsg=io_message) &
        'metric,value', 'count,', count, 'minimum,', minimum, 'maximum,', maximum, &
        'mean,', total / real(count, real64)
    if (status /= 0) error stop 'Could not write output CSV: ' // trim(io_message)
    close (output_unit, iostat=status, iomsg=io_message)
    if (status /= 0) error stop 'Could not close output CSV: ' // trim(io_message)

    print '(a,i0)', 'Scores read: ', count

contains

    subroutine invalid_row()
        write (error_unit, '(a,i0,a)') 'Invalid CSV record at line ', line_number, &
            '. Expected a positive integer ID and a score from 0 to 100.'
        stop 1, quiet=.true.
    end subroutine invalid_row
end program summarize_scores
