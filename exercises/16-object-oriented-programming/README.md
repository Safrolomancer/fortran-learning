# Object-oriented programming exercises

Build the solutions with `./scripts/build_examples.sh 16-object-oriented-programming`.

## Keep a counter within its limit

Create a counter type with a private value and public bindings that advance and read it. Call the advance binding three times and cap the result at two. Expect `Count = 2`. [Worked solution](bounded_counter.f90)

## Dispatch a scoring rule

Declare an abstract rule with a deferred scoring function. Implement one extension that returns its stored value and one that doubles its stored value. Pass both to the same polymorphic reporting routine. With stored values of 3, expect `Score = 3` and `Score = 6`. [Worked solution](scoring_rules.f90)

## Observe an allocation's lifetime

Give an allocatable object an allocatable array component. Attach a finalizer that reports the array's size when allocated. Store three elements and deallocate the object. Expect `Releasing elements = 3`, then `Allocated = F`. [Worked solution](buffer_lifetime.f90)
