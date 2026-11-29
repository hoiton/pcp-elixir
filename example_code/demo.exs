pid = Abstimmung.starten()

# Beide Sprachen schicken Stimmen an den Abstimmungsprozess.
send(pid, {:stimme, :elixir})
:stimmzettel.abgeben(pid, :elixir)
:stimmzettel.abgeben(pid, :erlang)

stand = Abstimmung.abschliessen(pid)
IO.inspect(stand, label: "Alle Stimmen")
