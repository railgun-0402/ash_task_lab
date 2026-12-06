defmodule AshTaskLab.Tasks do
  use Ash.Domain

  resources do
    resource AshTaskLab.Tasks.Task
  end
end
