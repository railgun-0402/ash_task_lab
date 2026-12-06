defmodule AshTaskLab.Tasks.Task do
  use Ash.Resource,
    # 所属先
    domain: AshTaskLab.Tasks,
    # データの保存方法（将来的にはPostgreSQL使用）
    data_layer: Ash.DataLayer.Ets

  # actions は実行可能な操作
  actions do
    defaults [:read]

    create :create do
      accept [:title]
    end
  end

  # data_layer: AshPostgres.DataLayer

  # データの属性を定義する
  attributes do
    uuid_primary_key :id

    attribute :title, :string do
      allow_nil? false
      public? true
    end

    attribute :completed, :boolean do
      allow_nil? false
      default false
      public? true
    end
  end
end
