module progress_types
    implicit none
    private
    public :: progress

    type :: progress
        integer :: completed
        integer :: total
    contains
        procedure :: finished
    end type progress

contains

    pure logical function finished(self)
        class(progress), intent(in) :: self

        finished = self%completed == self%total
    end function finished
end module progress_types

program type_bound
    use progress_types, only: progress
    implicit none

    type(progress) :: reading

    reading = progress(2, 3)
    print '(a,l1)', 'Finished with two sections = ', reading%finished()

    reading%completed = 3
    print '(a,l1)', 'Finished with three sections = ', reading%finished()
end program type_bound
