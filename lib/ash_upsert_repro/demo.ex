defmodule AshUpsertRepro.Demo do
  use Ash.Domain,
    otp_app: :ash_upsert_repro

  resources do
    resource AshUpsertRepro.Demo.MyResource
  end
end
