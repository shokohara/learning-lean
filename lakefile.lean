import Lake

open Lake DSL

package «learning-lean» where
  fixedToolchain := true

@[default_target] lean_lib LearningLean
