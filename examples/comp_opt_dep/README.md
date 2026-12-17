# comp\_opt\_dep

A package with one component (`a`) that depends on `FakeDep`, a package that
is only available while building `comp_opt_dep` itself. It is used to check the
messages printed when a consumer asks for optional components.
