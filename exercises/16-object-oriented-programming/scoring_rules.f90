module scoring
    implicit none

    type, abstract :: score_rule
    contains
        procedure(evaluate), deferred :: score
    end type score_rule

    abstract interface
        integer function evaluate(self) result(points)
            import :: score_rule
            class(score_rule), intent(in) :: self
        end function evaluate
    end interface

    type, extends(score_rule) :: fixed_rule
        integer :: amount
    contains
        procedure :: score => fixed_score
    end type fixed_rule

    type, extends(score_rule) :: doubled_rule
        integer :: base
    contains
        procedure :: score => doubled_score
    end type doubled_rule
contains
    integer function fixed_score(self) result(points)
        class(fixed_rule), intent(in) :: self
        points = self%amount
    end function fixed_score

    integer function doubled_score(self) result(points)
        class(doubled_rule), intent(in) :: self
        points = 2 * self%base
    end function doubled_score
end module scoring

program scoring_rules
    use scoring, only: score_rule, fixed_rule, doubled_rule
    implicit none

    call show(fixed_rule(3))
    call show(doubled_rule(3))
contains
    subroutine show(item)
        class(score_rule), intent(in) :: item
        print '(a,i0)', 'Score = ', item%score()
    end subroutine show
end program scoring_rules
