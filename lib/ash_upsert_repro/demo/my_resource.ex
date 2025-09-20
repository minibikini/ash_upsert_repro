defmodule AshUpsertRepro.Demo.MyResource do
  use Ash.Resource,
    otp_app: :ash_upsert_repro,
    domain: AshUpsertRepro.Demo,
    data_layer: Ash.DataLayer.Ets

  actions do
    defaults create: []

    create :create_new_buggy do
      accept [:id, :name]

      upsert? true
      upsert_condition expr(false)
    end

    create :create_new do
      accept [:id, :name]

      upsert? true
      upsert_condition expr(1 == 2)
    end
  end

  attributes do
    uuid_primary_key :id do
      writable? true
    end

    attribute :name, :string do
      allow_nil? false
    end

    timestamps()
  end
end
